import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// A round button that sits on a [HeroBackground].
class HeroIconButton extends StatelessWidget {
  const HeroIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    super.key,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: onPressed,
    tooltip: tooltip,
    icon: Icon(icon, size: 22),
    style: IconButton.styleFrom(
      fixedSize: const Size.square(44),
      backgroundColor: context.appColors.heroButton,
      foregroundColor: Colors.white,
    ),
  );
}
