import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../customers/domain/entities/customer_filter.dart';
import '../../domain/customer_insights.dart';
import 'seniority_bar.dart';
import 'tally_bars.dart';

/// Customers, companies and cities.
class TotalsRow extends StatelessWidget {
  const TotalsRow({required this.insights, super.key});

  final CustomerInsights insights;

  @override
  Widget build(BuildContext context) {
    final totals = [
      ('Customers', insights.customerCount),
      ('Companies', insights.of(CustomerDimension.company).length),
      ('Cities', insights.of(CustomerDimension.city).length),
    ];
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          for (final (label, count) in totals)
            Expanded(
              child: AppCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$count', style: context.text.headlineSmall),
                    Text(
                      label,
                      style: context.text.bodyMedium!.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// A card with a heading, used for every chart.
class InsightCard extends StatelessWidget {
  const InsightCard({required this.title, required this.child, this.subtitle, super.key});

  final String title;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(header: true, child: Text(title, style: context.text.titleSmall)),
        if (subtitle case final subtitle?)
          Text(
            subtitle,
            style: context.text.bodyMedium!.copyWith(color: context.colors.onSurfaceVariant),
          ),
        const SizedBox(height: 8),
        child,
      ],
    ),
  );
}

class SeniorityCard extends StatelessWidget {
  const SeniorityCard({required this.tallies, required this.onSelected, super.key});

  final List<Tally> tallies;
  final ValueChanged<CustomerFilter> onSelected;

  @override
  Widget build(BuildContext context) => InsightCard(
    title: 'Seniority',
    child: Column(
      spacing: 8,
      children: [
        SeniorityBar(tallies: tallies, showsPercent: true),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (index, tally) in tallies.indexed)
              Expanded(
                child: MergeSemantics(
                  child: Semantics(
                    button: true,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () => onSelected(
                        CustomerFilter(dimension: CustomerDimension.seniority, value: tally.label),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LegendLabel(color: context.appColors.chart[index], label: tally.label),
                            Text('${tally.count}', style: context.text.titleMedium),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    ),
  );
}

/// Department, company and city behind tabs, for narrow screens.
class BreakdownCard extends StatefulWidget {
  const BreakdownCard({required this.insights, required this.onSelected, super.key});

  final CustomerInsights insights;
  final ValueChanged<CustomerFilter> onSelected;

  @override
  State<BreakdownCard> createState() => _BreakdownCardState();
}

class _BreakdownCardState extends State<BreakdownCard> {
  var _dimension = CustomerDimension.department;

  @override
  Widget build(BuildContext context) => InsightCard(
    title: 'Where customers are concentrated',
    subtitle: 'Tap a bar to see those customers.',
    child: Column(
      spacing: 8,
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            spacing: 4,
            children: [
              for (final dimension in const [
                CustomerDimension.department,
                CustomerDimension.company,
                CustomerDimension.city,
              ])
                Expanded(child: _tab(context, dimension)),
            ],
          ),
        ),
        TallyBars(
          key: ValueKey(_dimension),
          dimension: _dimension,
          tallies: widget.insights.of(_dimension),
          onSelected: widget.onSelected,
        ),
      ],
    ),
  );

  Widget _tab(BuildContext context, CustomerDimension dimension) {
    final isSelected = dimension == _dimension;
    return Semantics(
      selected: isSelected,
      child: TextButton(
        onPressed: () => setState(() => _dimension = dimension),
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          backgroundColor: isSelected ? context.colors.primary : null,
          foregroundColor: isSelected ? context.colors.onPrimary : context.colors.onSurface,
        ),
        child: Text(dimension.label, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    );
  }
}
