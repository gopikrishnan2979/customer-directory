import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_skeleton.dart';
import '../../../customers/domain/entities/customer_filter.dart';
import '../../domain/customer_insights.dart';
import '../cubit/insights_cubit.dart';
import 'seniority_bar.dart';

/// The small seniority card above the customer list. It opens the insights.
class SeniorityGlance extends StatelessWidget {
  const SeniorityGlance({required this.onOpen, this.isSelected = false, super.key});

  static const _placeholder = <Tally>[
    (label: 'C-level', count: 10),
    (label: 'Managers', count: 10),
    (label: 'Staff', count: 30),
  ];

  final VoidCallback onOpen;
  final bool isSelected;

  @override
  Widget build(BuildContext context) => BlocBuilder<InsightsCubit, InsightsState>(
    builder: (context, state) => switch (state) {
      InsightsLoading() => const AppSkeleton(
        label: 'Loading insights',
        child: _GlanceCard(tallies: _placeholder),
      ),
      InsightsLoaded(:final insights) => _GlanceCard(
        tallies: insights.of(CustomerDimension.seniority),
        isSelected: isSelected,
        onTap: onOpen,
      ),
      InsightsFailed() => _GlanceFailure(onRetry: context.read<InsightsCubit>().load),
    },
  );
}

class _GlanceCard extends StatelessWidget {
  const _GlanceCard({required this.tallies, this.isSelected = false, this.onTap});

  final List<Tally> tallies;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final primary = context.colors.primary;
    return AppCard(
      radius: 18,
      isSelected: isSelected,
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Row(
            children: [
              Expanded(child: Text('Seniority', style: context.text.titleMedium)),
              Text('Insights', style: context.text.labelLarge!.copyWith(color: primary)),
              Icon(Icons.chevron_right, size: 20, color: primary),
            ],
          ),
          SeniorityBar(tallies: tallies),
          Wrap(
            spacing: 14,
            runSpacing: 2,
            children: [
              for (final (index, tally) in tallies.indexed)
                LegendLabel(
                  color: context.appColors.chart[index],
                  label: '${tally.label} ${tally.count}',
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GlanceFailure extends StatelessWidget {
  const _GlanceFailure({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => AppCard(
    radius: 18,
    padding: const EdgeInsets.fromLTRB(14, 4, 6, 4),
    child: Row(
      children: [
        Icon(Icons.bar_chart, size: 20, color: context.colors.onSurfaceVariant),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            'Insights didn’t load.',
            style: context.text.bodyMedium!.copyWith(color: context.colors.onSurfaceVariant),
          ),
        ),
        TextButton(onPressed: onRetry, child: const Text('Retry')),
      ],
    ),
  );
}
