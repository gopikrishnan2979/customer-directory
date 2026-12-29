import 'dart:convert';

import 'package:customer_directory/core/error/failure.dart';
import 'package:customer_directory/core/error/result.dart';
import 'package:customer_directory/features/customers/data/repositories/customer_repository_impl.dart';
import 'package:customer_directory/features/customers/data/sources/customer_local_source.dart';
import 'package:customer_directory/features/customers/data/sources/customer_remote_source.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// Answers requests without a network, so the real Dio setup, JSON parsing and
/// error mapping are all under test.
class FakeServer implements HttpClientAdapter {
  final requests = <Uri>[];
  late ResponseBody Function(Uri uri) reply;

  @override
  Future<ResponseBody> fetch(RequestOptions options, _, _) async {
    requests.add(options.uri);
    return reply(options.uri);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody json(Object body, {int status = 200}) => ResponseBody.fromString(
  jsonEncode(body),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

Map<String, Object?> user(int id) => {
  'id': id,
  'firstName': 'Emily',
  'lastName': 'Johnson',
  'email': 'emily@x.dummyjson.com',
  'phone': '+81 965-431-3024',
  'address': {
    'address': '626 Main Street',
    'city': 'Phoenix',
    'state': 'Mississippi',
    'postalCode': '29112',
    'country': 'United States',
  },
  'company': {'name': 'Dooley', 'department': 'Engineering', 'title': 'Sales Manager'},
};

Map<String, Object?> listReply(int from, int to, {int total = 208}) => {
  'users': [for (var id = from; id < to; id++) user(id)],
  'total': total,
};

void main() {
  late FakeServer server;
  late CustomerRepositoryImpl repository;
  final now = DateTime(2026, 12, 28, 9, 42);

  CustomerRepositoryImpl createRepository() => CustomerRepositoryImpl(
    remote: CustomerRemoteSource(
      Dio(BaseOptions(baseUrl: 'https://api.test'))..httpClientAdapter = server,
    ),
    local: CustomerLocalSource(SharedPreferencesAsync()),
    now: () => now,
  );

  Never goOffline(Uri uri) =>
      throw DioException.connectionError(requestOptions: RequestOptions(), reason: 'No internet');

  setUp(() {
    SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
    server = FakeServer();
    repository = createRepository();
  });

  test('asks for 20 customers and only the fields it needs', () async {
    server.reply = (_) => json(listReply(21, 41));

    final result = await repository.getPage(skip: 20) as Success;

    expect(result.data.customers, hasLength(20));
    expect(result.data.total, 208);
    final query = server.requests.single.queryParameters;
    expect(query['limit'], '20');
    expect(query['skip'], '20');
    expect(query['select'], isNot(contains('password')));
  });

  test('maps a customer with every detail', () async {
    server.reply = (_) => json(user(1));

    final result = await repository.getDetail(1) as Success;

    expect(result.data.customer.fullName, 'Emily Johnson');
    expect(result.data.customer.jobTitle, 'Sales Manager');
    expect(result.data.phone, '+81 965-431-3024');
    expect(result.data.addressLines, [
      '626 Main Street',
      'Phoenix, Mississippi 29112',
      'United States',
    ]);
  });

  test('accepts a customer with nothing but an id', () async {
    server.reply = (_) => json({'id': 7, 'company': null});

    final result = await repository.getDetail(7) as Success;

    expect(result.data.phone, isEmpty);
    expect(result.data.addressLines, isEmpty);
    expect(result.data.customer.companyName, isEmpty);
  });

  group('failures', () {
    Future<Failure> failureFor(ResponseBody Function(Uri) reply) async {
      server.reply = reply;
      return (await repository.getDetail(1) as Failed).failure;
    }

    test('are mapped to what went wrong', () async {
      expect(await failureFor(goOffline), const Failure.offline());
      expect(await failureFor((_) => json({}, status: 503)), const Failure.server(statusCode: 503));
      expect(await failureFor((_) => json({}, status: 404)), const Failure.notFound());
      expect(
        await failureFor(
          (_) => throw DioException.receiveTimeout(
            timeout: Duration.zero,
            requestOptions: RequestOptions(),
          ),
        ),
        const Failure.timeout(),
      );
    });

    test('include a reply in the wrong shape', () async {
      expect(await failureFor((_) => json({'id': 'one'})), const Failure.unexpected());
    });
  });

  group('offline', () {
    test('returns every page loaded so far', () async {
      server.reply = (uri) =>
          json(uri.queryParameters['skip'] == '0' ? listReply(1, 21) : listReply(21, 41));
      await repository.getPage(skip: 0);
      await repository.getPage(skip: 20);

      final saved = await createRepository().getSavedList();

      expect(saved!.customers.map((customer) => customer.id), [for (var i = 1; i < 41; i++) i]);
      expect(saved.total, 208);
      expect(saved.savedAt, now);
    });

    test('starts the saved list over when the first page reloads', () async {
      server.reply = (_) => json(listReply(1, 21));
      await repository.getPage(skip: 0);
      await repository.getPage(skip: 20);
      await repository.getPage(skip: 0);

      expect((await repository.getSavedList())!.customers, hasLength(20));
    });

    test('has nothing saved on a first run or after damage', () async {
      expect(await repository.getSavedList(), isNull);

      await SharedPreferencesAsync().setString('customers.list', '{broken');
      expect(await repository.getSavedList(), isNull);
    });

    test('getAll falls back to the saved copy', () async {
      server.reply = (_) => json(listReply(1, 4));
      await repository.getAll();
      server.reply = goOffline;

      final result = await createRepository().getAll() as Success;

      expect(result.data, hasLength(3));
    });
  });

  test('getAll loads once, shares a running request, and reloads on refresh', () async {
    server.reply = (_) => json(listReply(1, 4));

    await Future.wait([repository.getAll(), repository.getAll()]);
    await repository.getAll();
    expect(server.requests, hasLength(1));

    await repository.getAll(refresh: true);
    expect(server.requests, hasLength(2));
  });
}
