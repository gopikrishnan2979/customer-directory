import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../core/theme/app_theme.dart';
import '../features/customers/presentation/list/customer_list_view.dart';
import '../features/insights/presentation/cubit/insights_cubit.dart';
import '../features/insights/presentation/widgets/seniority_glance.dart';
import '../features/settings/theme_button.dart';
import 'router.dart';

/// Puts the customer list together with the insights card and theme button, so
/// those features don't need to know about each other.
class CustomersPane extends StatelessWidget {
  const CustomersPane({this.selectedId, super.key});

  final int? selectedId;

  @override
  Widget build(BuildContext context) => CustomerListView(
    selectedId: selectedId,
    onCustomerTap: (id) => _open(context, Routes.customer(id)),
    onReload: context.read<InsightsCubit>().refresh,
    headerAction: const ThemeButton(),
    banner: SeniorityGlance(
      isSelected: context.isTwoPane && selectedId == null,
      onOpen: () => _open(context, Routes.insights),
    ),
  );

  void _open(BuildContext context, String location) {
    // Otherwise the keyboard comes back with the list.
    FocusManager.instance.primaryFocus?.unfocus();
    context.go(location);
  }
}
