import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../core/theme/app_theme.dart';
import '../features/customers/domain/repositories/customer_repository.dart';
import '../features/customers/domain/usecases/filter_customers.dart';
import '../features/customers/domain/usecases/search_customers.dart';
import '../features/customers/presentation/list/bloc/customer_list_bloc.dart';
import '../features/insights/domain/get_customer_insights.dart';
import '../features/insights/presentation/cubit/insights_cubit.dart';
import '../features/settings/theme_cubit.dart';
import '../features/settings/theme_store.dart';
import 'router.dart';

class CustomerDirectoryApp extends StatefulWidget {
  const CustomerDirectoryApp({
    required this.repository,
    required this.themeStore,
    this.initialTheme = ThemeMode.system,
    this.initialLocation = Routes.home,
    this.font,
    super.key,
  });

  final CustomerRepository repository;
  final ThemeStore themeStore;
  final ThemeMode initialTheme;
  final String initialLocation;
  final FontBuilder? font;

  @override
  State<CustomerDirectoryApp> createState() => _CustomerDirectoryAppState();
}

class _CustomerDirectoryAppState extends State<CustomerDirectoryApp> {
  late final GoRouter _router = createRouter(initialLocation: widget.initialLocation);

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repository = widget.repository;
    return RepositoryProvider.value(
      value: repository,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => ThemeCubit(store: widget.themeStore, initial: widget.initialTheme),
          ),
          BlocProvider(
            create: (_) => CustomerListBloc(
              repository: repository,
              searchCustomers: SearchCustomers(repository),
              filterCustomers: FilterCustomers(repository),
            )..add(const CustomerListEvent.loadRequested()),
          ),
          BlocProvider(create: (_) => InsightsCubit(GetCustomerInsights(repository))..load()),
        ],
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) => MaterialApp.router(
            title: 'Customer Directory',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(font: widget.font),
            darkTheme: AppTheme.dark(font: widget.font),
            themeMode: themeMode,
            routerConfig: _router,
          ),
        ),
      ),
    );
  }
}
