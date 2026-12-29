import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// A bordered surface. With [onTap] the whole card is a button.
class AppCard extends StatelessWidget {
  const AppCard({
    required this.child,
    this.padding = EdgeInsets.zero,
    this.radius = 20,
    this.isSelected = false,
    this.onTap,
    super.key,
  });

  final Widget child;
  final EdgeInsets padding;
  final double radius;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: context.colors.surfaceContainer,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: isSelected
          ? BorderSide(color: context.colors.primary, width: 2)
          : BorderSide(color: context.colors.outlineVariant),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Padding(padding: padding, child: child),
    ),
  );
}
