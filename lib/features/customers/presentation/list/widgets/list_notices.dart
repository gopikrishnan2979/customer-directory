import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../core/theme/app_theme.dart';

/// Says that the list on screen is the one saved on the device.
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({required this.savedAt, required this.onRetry, super.key});

  final DateTime savedAt;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final color = context.appColors.onWarningContainer;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 4, 6, 4),
        decoration: BoxDecoration(
          color: context.appColors.warningContainer,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Icon(Icons.wifi_off, size: 20, color: color),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  'Offline. Showing the list saved ${describeSavedAt(savedAt, DateTime.now())}.',
                  style: context.text.bodyMedium!.copyWith(color: color),
                ),
              ),
            ),
            TextButton(
              onPressed: onRetry,
              style: TextButton.styleFrom(foregroundColor: color),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

/// "today at 9:42 AM" or "on Dec 24 at 9:42 AM".
@visibleForTesting
String describeSavedAt(DateTime savedAt, DateTime now) {
  final day = DateUtils.isSameDay(savedAt, now)
      ? 'today'
      : 'on ${DateFormat.MMMd().format(savedAt)}';
  return '$day at ${DateFormat.jm().format(savedAt)}';
}

/// The chosen filter. Tapping it removes the filter.
class FilterChipButton extends StatelessWidget {
  const FilterChipButton({required this.label, required this.onRemove, super.key});

  final String label;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) => Align(
    alignment: AlignmentDirectional.centerStart,
    child: Semantics(
      label: 'Remove filter: $label',
      button: true,
      excludeSemantics: true,
      onTap: onRemove,
      child: FilledButton(
        onPressed: onRemove,
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 44),
          padding: const EdgeInsets.only(left: 18, right: 12),
          backgroundColor: context.colors.primaryContainer,
          foregroundColor: context.colors.onPrimaryContainer,
          textStyle: context.text.labelLarge,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis)),
            const SizedBox(width: 8),
            const Icon(Icons.close, size: 18),
          ],
        ),
      ),
    ),
  );
}

/// One line at the end of the list, with an optional Retry.
class ListFooter extends StatelessWidget {
  const ListFooter({required this.message, this.onRetry, super.key});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 60),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            message,
            style: context.text.bodyMedium!.copyWith(color: context.colors.onSurfaceVariant),
          ),
        ),
        if (onRetry != null) TextButton(onPressed: onRetry, child: const Text('Retry')),
      ],
    ),
  );
}
