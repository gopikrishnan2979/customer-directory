import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'state_illustration.dart';

/// Fills the space of a list that has nothing to show, and says what to do next.
class MessageView extends StatelessWidget {
  const MessageView({
    required this.illustration,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
    super.key,
  });

  final StateIllustrationKind illustration;
  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(32, 24, 32, 48),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          StateIllustration(illustration),
          const SizedBox(height: 20),
          Semantics(
            header: true,
            child: Text(title, style: context.text.titleLarge, textAlign: TextAlign.center),
          ),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 290),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: context.text.labelMedium!.copyWith(color: context.colors.onSurfaceVariant),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(onPressed: onAction, child: Text(actionLabel)),
        ],
      ),
    ),
  );
}
