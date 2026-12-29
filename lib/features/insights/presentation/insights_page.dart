import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_skeleton.dart';
import '../../../core/widgets/failure_messages.dart';
import '../../../core/widgets/hero_background.dart';
import '../../../core/widgets/hero_icon_button.dart';
import '../../../core/widgets/message_view.dart';
import '../../customers/domain/entities/customer.dart';
import '../../customers/domain/entities/customer_filter.dart';
import '../domain/customer_insights.dart';
import 'cubit/insights_cubit.dart';
import 'widgets/insight_cards.dart';
import 'widgets/tally_bars.dart';

/// Every chart. A screen of its own on phones; on wide windows it fills the
/// right pane until a customer is picked.
class InsightsPage extends StatelessWidget {
  const InsightsPage({required this.onBack, required this.onFilterSelected, super.key});

  final VoidCallback onBack;
  final ValueChanged<CustomerFilter> onFilterSelected;

  /// Gives the skeleton realistic shapes.
  static final _placeholder = CustomerInsights.from([
    for (var i = 0; i < 24; i++)
      Customer(
        id: i,
        companyName: 'Company ${i % 6}',
        department: 'Department ${i % 6}',
        city: 'City ${i % 6}',
        jobTitle: const ['Chief', 'Manager', 'Staff'][i % 3],
      ),
  ]);

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Column(
      children: [
        _Header(onBack: onBack),
        Expanded(
          child: BlocBuilder<InsightsCubit, InsightsState>(
            builder: (context, state) => switch (state) {
              InsightsLoading() => AppSkeleton(
                label: 'Loading insights',
                child: _Charts(insights: _placeholder, onSelected: (_) {}),
              ),
              InsightsLoaded(:final insights) => _Charts(
                insights: insights,
                onSelected: onFilterSelected,
              ),
              InsightsFailed(:final failure) => SingleChildScrollView(
                child: MessageView(
                  illustration: failure.illustration,
                  title: failure.isConnectionProblem ? failure.listTitle : 'Insights didn’t load',
                  message: failure.detailMessage,
                  actionLabel: 'Retry',
                  onAction: context.read<InsightsCubit>().load,
                ),
              ),
            },
          ),
        ),
      ],
    ),
  );
}

class _Header extends StatelessWidget {
  const _Header({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final title = Semantics(
      header: true,
      child: Text(
        'Insights',
        style: (context.isTwoPane ? context.text.displaySmall : context.text.titleLarge)!.copyWith(
          color: Colors.white,
        ),
      ),
    );

    if (context.isTwoPane) {
      return SizedBox(
        width: double.infinity,
        child: HeroBackground(
          child: Padding(
            padding: EdgeInsets.fromLTRB(40, top + 36, 40, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                title,
                Text(
                  'Tap a bar to filter the list.',
                  style: context.text.labelMedium!.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return HeroBackground(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, top + 8, 16, 18),
        child: Row(
          spacing: 14,
          children: [
            HeroIconButton(icon: Icons.arrow_back, tooltip: 'Back to customers', onPressed: onBack),
            Expanded(child: title),
          ],
        ),
      ),
    );
  }
}

class _Charts extends StatelessWidget {
  const _Charts({required this.insights, required this.onSelected});

  /// Below this the wide pane has no room for two columns.
  static const _twoColumnWidth = 720.0;

  final CustomerInsights insights;
  final ValueChanged<CustomerFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final seniority = SeniorityCard(
      tallies: insights.of(CustomerDimension.seniority),
      onSelected: onSelected,
    );
    final side = context.isTwoPane ? 40.0 : 16.0;

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          side,
          context.isTwoPane ? 24 : 14,
          side,
          24 + MediaQuery.paddingOf(context).bottom,
        ),
        child: constraints.maxWidth < _twoColumnWidth
            ? Column(
                spacing: 12,
                children: [
                  TotalsRow(insights: insights),
                  seniority,
                  BreakdownCard(insights: insights, onSelected: onSelected),
                ],
              )
            : Column(
                spacing: 16,
                children: [
                  TotalsRow(insights: insights),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 16,
                    children: [
                      Expanded(child: _bars(CustomerDimension.department, showsAll: true)),
                      Expanded(
                        child: Column(
                          spacing: 16,
                          children: [
                            seniority,
                            _bars(CustomerDimension.city),
                            _bars(CustomerDimension.company),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }

  Widget _bars(CustomerDimension dimension, {bool showsAll = false}) => InsightCard(
    title: dimension.label,
    child: TallyBars(
      dimension: dimension,
      tallies: insights.of(dimension),
      startsExpanded: showsAll,
      onSelected: onSelected,
    ),
  );
}
