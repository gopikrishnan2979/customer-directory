import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/customer_insights.dart';

/// One bar split by seniority. With [showsPercent] it is tall enough for text.
class SeniorityBar extends StatelessWidget {
  const SeniorityBar({required this.tallies, this.showsPercent = false, super.key});

  final List<Tally> tallies;
  final bool showsPercent;

  @override
  Widget build(BuildContext context) {
    final total = tallies.fold(0, (sum, tally) => sum + tally.count);
    final summary = tallies.map((tally) => '${tally.label} ${tally.count}').join(', ');

    return Semantics(
      label: 'Seniority of $total customers: $summary',
      excludeSemantics: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: SizedBox(
          height: showsPercent ? 28 : 8,
          child: Row(
            spacing: 2,
            children: [
              for (final (index, tally) in tallies.indexed)
                if (tally.count > 0)
                  Expanded(
                    flex: tally.count,
                    child: _Segment(
                      color: context.appColors.chart[index],
                      label: showsPercent ? '${(tally.count / total * 100).round()}%' : null,
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({required this.color, required this.label});

  final Color color;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeData.estimateBrightnessForColor(color) == Brightness.dark;
    return Skeleton.leaf(
      child: Container(
        color: color,
        alignment: AlignmentDirectional.centerStart,
        padding: const EdgeInsetsDirectional.only(start: 8),
        child: label == null
            ? null
            : Text(
                label!,
                maxLines: 1,
                overflow: TextOverflow.clip,
                softWrap: false,
                textScaler: TextScaler.noScaling,
                style: context.text.labelLarge!.copyWith(
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
      ),
    );
  }
}

/// A colored square and its label.
class LegendLabel extends StatelessWidget {
  const LegendLabel({required this.color, required this.label, super.key});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Skeleton.leaf(
        child: Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
        ),
      ),
      const SizedBox(width: 6),
      Flexible(
        child: Text(
          label,
          style: context.text.bodyMedium!.copyWith(color: context.colors.onSurfaceVariant),
        ),
      ),
    ],
  );
}
