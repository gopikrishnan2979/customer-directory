import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../customers/domain/entities/customer_filter.dart';
import '../../domain/customer_insights.dart';

/// Bars for one dimension, longest first. Tapping one filters the list.
class TallyBars extends StatefulWidget {
  const TallyBars({
    required this.dimension,
    required this.tallies,
    required this.onSelected,
    this.startsExpanded = false,
    super.key,
  });

  final CustomerDimension dimension;
  final List<Tally> tallies;
  final ValueChanged<CustomerFilter> onSelected;

  /// Show every bar from the start, with no button.
  final bool startsExpanded;

  @override
  State<TallyBars> createState() => _TallyBarsState();
}

class _TallyBarsState extends State<TallyBars> {
  late bool _showsAll = widget.startsExpanded;

  bool get _isCompany => widget.dimension == CustomerDimension.company;

  @override
  Widget build(BuildContext context) {
    final tallies = widget.tallies;
    if (tallies.isEmpty) return const Text('Nothing to show yet.');

    final top = _isCompany ? 4 : 5;
    final shown = _showsAll ? tallies : tallies.take(top).toList();
    final hidden = tallies.skip(shown.length);
    final canToggle = !_isCompany && !widget.startsExpanded && tallies.length > top;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final tally in shown)
          _Bar(
            tally: tally,
            fraction: tally.count / tallies.first.count,
            onTap: () =>
                widget.onSelected(CustomerFilter(dimension: widget.dimension, value: tally.label)),
          ),
        if (canToggle)
          Transform.translate(
            offset: const Offset(-12, 0),
            child: TextButton(
              onPressed: () => setState(() => _showsAll = !_showsAll),
              child: Text(_showsAll ? 'Show top $top' : 'Show all ${tallies.length}'),
            ),
          ),
        // Over a hundred companies have only a few customers each, so they are
        // summed up instead of listed.
        if (_isCompany && hidden.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              describeRest(hidden),
              style: context.text.bodyMedium!.copyWith(color: context.colors.onSurfaceVariant),
            ),
          ),
      ],
    );
  }
}

/// "The other 131 companies have 1 to 3 customers each."
@visibleForTesting
String describeRest(Iterable<Tally> rest) {
  final most = rest.first.count;
  final least = rest.last.count;
  final range = most == least ? '$most' : '$least to $most';
  final customers = most == 1 ? 'customer' : 'customers';
  return rest.length == 1
      ? 'One other company has $range $customers.'
      : 'The other ${rest.length} companies have $range $customers each.';
}

class _Bar extends StatelessWidget {
  const _Bar({required this.tally, required this.fraction, required this.onTap});

  final Tally tally;
  final double fraction;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 7),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 5,
            children: [
              Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: Text(
                      tally.label,
                      style: context.text.bodyMedium,
                      maxLines: context.hasLargeText ? null : 1,
                      overflow: context.hasLargeText ? null : TextOverflow.ellipsis,
                    ),
                  ),
                  Text('${tally.count}', style: context.text.labelLarge),
                ],
              ),
              FractionallySizedBox(
                widthFactor: fraction,
                child: Skeleton.leaf(
                  child: Container(
                    height: 8,
                    decoration: BoxDecoration(
                      color: context.appColors.chart2,
                      borderRadius: const BorderRadius.horizontal(right: Radius.circular(4)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
