import 'package:customer_directory/app/app.dart';
import 'package:customer_directory/core/error/failure.dart';
import 'package:customer_directory/core/error/result.dart';
import 'package:customer_directory/features/customers/domain/entities/customer_detail.dart';
import 'package:customer_directory/features/customers/domain/entities/customer_page.dart';
import 'package:customer_directory/features/customers/domain/entities/saved_customers.dart';
import 'package:customer_directory/features/settings/theme_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import '../helpers/fakes.dart';

const phone = Size(390, 844);
const tablet = Size(1024, 768);

void main() {
  late MockCustomerRepository repository;

  final emily = customer(1, firstName: 'Emily', lastName: 'Johnson', department: 'Legal');
  final john = customer(2, firstName: 'John', lastName: 'Doe', companyName: 'Aufderhar');
  final everyone = [emily, john, ...customers(3, 46)];

  void answerPages(Future<Result<CustomerPage>> Function(int skip) answer) =>
      when(() => repository.getPage(skip: any(named: 'skip')))
          .thenAnswer((call) => answer(call.namedArguments[#skip] as int));

  setUp(() {
    SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
    repository = MockCustomerRepository();
    answerPages((skip) async => page(everyone.skip(skip).take(20).toList()));
    when(() => repository.getSavedList()).thenAnswer((_) async => null);
    when(() => repository.getAll(refresh: any(named: 'refresh')))
        .thenAnswer((_) async => Result.success(everyone));
    when(() => repository.getDetail(any())).thenAnswer((call) async {
      final id = call.positionalArguments.single as int;
      return Result.success(
        CustomerDetail(
          customer: everyone.firstWhere((customer) => customer.id == id),
          phone: '+81 $id',
          addressLines: ['626 Main Street', 'Phoenix'],
        ),
      );
    });
  });

  Future<void> openApp(
    WidgetTester tester, {
    Size size = phone,
    String location = '/',
    double textScale = 1,
  }) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(
      CustomerDirectoryApp(
        repository: repository,
        themeStore: ThemeStore(SharedPreferencesAsync()),
        initialLocation: location,
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> search(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField), text);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
  }

  group('list', () {
    testWidgets('shows name, email, company and the total', (tester) async {
      await openApp(tester);

      expect(find.text('Emily Johnson'), findsOneWidget);
      expect(find.text('someone@x.dummyjson.com'), findsWidgets);
      expect(find.text('Aufderhar'), findsOneWidget);
      expect(find.text('45'), findsOneWidget);
    });

    testWidgets('loads more while scrolling, down to the last customer', (tester) async {
      await openApp(tester);

      await tester.scrollUntilVisible(
        find.text('All 45 customers loaded'),
        600,
        scrollable: find.byType(Scrollable).first,
        maxScrolls: 60,
      );

      for (final skip in [0, 20, 40]) {
        verify(() => repository.getPage(skip: skip)).called(1);
      }
    });

    testWidgets('reloads when pulled down', (tester) async {
      await openApp(tester);

      await tester.fling(find.text('Emily Johnson'), const Offset(0, 400), 1000);
      await tester.pumpAndSettle();

      verify(() => repository.getPage(skip: 0)).called(2);
      expect(find.text('Emily Johnson'), findsOneWidget);
    });

    testWidgets('offers Retry when offline, and recovers', (tester) async {
      answerPages((_) async => const Result.failure(Failure.offline()));
      await openApp(tester);
      expect(find.text('You’re offline'), findsOneWidget);

      answerPages((_) async => page(everyone.take(20).toList()));
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      expect(find.text('Emily Johnson'), findsOneWidget);
    });

    testWidgets('shows the saved list with a banner when offline', (tester) async {
      answerPages((_) async => const Result.failure(Failure.offline()));
      when(() => repository.getSavedList()).thenAnswer(
        (_) async => SavedCustomers(customers: [emily], total: 1, savedAt: DateTime(2020, 1, 2, 9)),
      );
      await openApp(tester);

      expect(find.textContaining('Offline. Showing the list saved on Jan 2'), findsOneWidget);
      expect(find.text('Emily Johnson'), findsOneWidget);
    });

    testWidgets('still works when the insights fail', (tester) async {
      when(() => repository.getAll(refresh: any(named: 'refresh')))
          .thenAnswer((_) async => const Result.failure(Failure.server()));
      await openApp(tester);

      expect(find.text('Insights didn’t load.'), findsOneWidget);
      expect(find.text('Emily Johnson'), findsOneWidget);
    });
  });

  group('search', () {
    testWidgets('shows matches and brings the list back when cleared', (tester) async {
      when(() => repository.search('john')).thenAnswer((_) async => Result.success([emily, john]));
      await openApp(tester);

      await search(tester, 'john');
      expect(find.text('2 of 45'), findsOneWidget);

      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();
      expect(find.text('45'), findsOneWidget);
      expect(find.text('Seniority'), findsOneWidget);
    });

    testWidgets('says so when nobody matches', (tester) async {
      when(() => repository.search('zoltan')).thenAnswer((_) async => const Result.success([]));
      await openApp(tester);

      await search(tester, 'zoltan');
      expect(find.text('No customers named “zoltan”'), findsOneWidget);

      await tester.tap(find.text('Clear search'));
      await tester.pumpAndSettle();
      expect(find.text('Emily Johnson'), findsOneWidget);
    });
  });

  group('detail', () {
    testWidgets('opens from the list and goes back', (tester) async {
      await openApp(tester);
      await tester.tap(find.text('John Doe'));
      await tester.pumpAndSettle();

      expect(find.text('+81 2'), findsOneWidget);
      expect(find.text('626 Main Street\nPhoenix'), findsOneWidget);
      expect(find.text('Accountant'), findsOneWidget);

      await tester.tap(find.byTooltip('Back to customers'));
      await tester.pumpAndSettle();
      expect(find.text('Emily Johnson'), findsOneWidget);
    });

    testWidgets('keeps the name and offers Retry when it fails', (tester) async {
      when(() => repository.getDetail(2))
          .thenAnswer((_) async => const Result.failure(Failure.offline()));
      await openApp(tester);
      await tester.tap(find.text('John Doe'));
      await tester.pumpAndSettle();

      expect(find.text('John Doe'), findsOneWidget);
      expect(find.text('Contact details didn’t load'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);
    });

    testWidgets('has no Retry for a customer that does not exist', (tester) async {
      when(() => repository.getDetail(999))
          .thenAnswer((_) async => const Result.failure(Failure.notFound()));
      await openApp(tester, location: '/customers/999');

      expect(find.text('Customer not found'), findsOneWidget);
      expect(find.text('Retry'), findsNothing);
    });
  });

  testWidgets('the keyboard stays closed after coming back to the list', (tester) async {
    await openApp(tester);
    await tester.showKeyboard(find.byType(TextField));
    expect(tester.testTextInput.isVisible, isTrue);

    await tester.tap(find.text('Insights'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Legal'));
    await tester.pumpAndSettle();

    expect(find.text('Department: Legal'), findsOneWidget);
    expect(tester.testTextInput.isVisible, isFalse);
  });

  testWidgets('tapping a bar in the insights filters the list', (tester) async {
    await openApp(tester);
    await tester.tap(find.text('Insights'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Legal'));
    await tester.pumpAndSettle();

    expect(find.text('Department: Legal'), findsOneWidget);
    expect(find.text('1 of 45'), findsOneWidget);
    expect(find.text('John Doe'), findsNothing);
  });

  testWidgets('a wide window shows the list and the customer side by side', (tester) async {
    await openApp(tester, size: tablet);
    expect(find.text('Tap a bar to filter the list.'), findsOneWidget);

    await tester.tap(find.text('John Doe'));
    await tester.pumpAndSettle();
    expect(find.text('+81 2'), findsOneWidget);
    expect(find.text('Emily Johnson'), findsOneWidget);
    expect(find.byTooltip('Back to customers'), findsNothing);
  });

  testWidgets('the theme can be switched', (tester) async {
    await openApp(tester);
    await tester.tap(find.byTooltip('Use dark theme'));
    await tester.pumpAndSettle();

    expect(Theme.of(tester.element(find.text('Emily Johnson'))).brightness, Brightness.dark);
  });

  // An overflow fails a widget test, so opening each page is the check.
  for (final location in ['/', '/customers/1', '/insights']) {
    testWidgets('$location fits a small phone with large text', (tester) async {
      await openApp(tester, size: const Size(320, 568), location: location, textScale: 1.6);
    });
  }
}
