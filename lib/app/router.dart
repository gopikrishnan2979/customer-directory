import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../core/theme/app_theme.dart';
import '../features/customers/domain/entities/customer.dart';
import '../features/customers/domain/entities/customer_filter.dart';
import '../features/customers/domain/repositories/customer_repository.dart';
import '../features/customers/presentation/detail/cubit/customer_detail_cubit.dart';
import '../features/customers/presentation/detail/customer_detail_page.dart';
import '../features/customers/presentation/list/bloc/customer_list_bloc.dart';
import '../features/insights/presentation/insights_page.dart';
import 'customers_pane.dart';
import 'two_pane_shell.dart';

abstract final class Routes {
  static const home = '/';
  static const insights = '/insights';
  static String customer(int id) => '/customers/$id';
}

/// The URL says what is open, so links and the browser's back button work. The
/// window's width decides only how it is laid out:
///
/// | URL            | Phone          | Wide window                 |
/// |----------------|----------------|-----------------------------|
/// | /              | list           | list + insights             |
/// | /customers/:id | detail         | list + detail               |
/// | /insights      | insights       | list + insights             |
GoRouter createRouter({String initialLocation = Routes.home}) => GoRouter(
  initialLocation: initialLocation,
  onException: (_, _, router) => router.go(Routes.home),
  routes: [
    ShellRoute(
      builder: (context, state, child) =>
          TwoPaneShell(selectedId: _customerId(state.uri), child: child),
      routes: [
        GoRoute(
          path: Routes.home,
          builder: (context, _) =>
              context.isTwoPane ? const _InsightsRoute() : const Scaffold(body: CustomersPane()),
          routes: [
            GoRoute(
              path: 'customers/:id',
              redirect: (_, state) => _customerId(state.uri) == null ? Routes.home : null,
              pageBuilder: (context, state) =>
                  _page(context, state, _CustomerDetailRoute(_customerId(state.uri)!)),
            ),
            GoRoute(
              path: 'insights',
              pageBuilder: (context, state) => _page(context, state, const _InsightsRoute()),
            ),
          ],
        ),
      ],
    ),
  ],
);

int? _customerId(Uri uri) => switch (uri.pathSegments) {
  ['customers', final id] => int.tryParse(id),
  _ => null,
};

/// Slides in on phones; swaps in place inside the right pane.
Page<void> _page(BuildContext context, GoRouterState state, Widget child) => context.isTwoPane
    ? NoTransitionPage(key: state.pageKey, child: child)
    : MaterialPage(key: state.pageKey, child: child);

class _CustomerDetailRoute extends StatelessWidget {
  const _CustomerDetailRoute(this.id);

  final int id;

  @override
  Widget build(BuildContext context) => BlocProvider(
    // A new customer gets a new cubit; the old one is closed.
    key: ValueKey(id),
    create: (context) =>
        CustomerDetailCubit(repository: context.read<CustomerRepository>(), customerId: id)..load(),
    child: CustomerDetailPage(
      preview: _findInList(context.read<CustomerListBloc>().state),
      onBack: () => context.go(Routes.home),
    ),
  );

  Customer? _findInList(CustomerListState list) =>
      [...list.visible, ...list.customers].where((customer) => customer.id == id).firstOrNull;
}

class _InsightsRoute extends StatelessWidget {
  const _InsightsRoute();

  @override
  Widget build(BuildContext context) => InsightsPage(
    onBack: () => context.go(Routes.home),
    onFilterSelected: (CustomerFilter filter) {
      context.read<CustomerListBloc>().add(CustomerListEvent.filterChanged(filter));
      context.go(Routes.home);
    },
  );
}
