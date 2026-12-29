import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../theme/app_theme.dart';

/// Draws [child] as pulsing placeholder shapes, or still ones when the device
/// asks for less motion.
class AppSkeleton extends StatelessWidget {
  const AppSkeleton({required this.label, required this.child, super.key});

  /// Read out by screen readers in place of the placeholder text.
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final color = context.appColors.skeleton;
    return Semantics(
      label: label,
      child: ExcludeSemantics(
        child: Skeletonizer(
          effect: MediaQuery.disableAnimationsOf(context)
              ? SolidColorEffect(color: color)
              : PulseEffect(from: color, to: color.withValues(alpha: 0.55)),
          child: child,
        ),
      ),
    );
  }
}
