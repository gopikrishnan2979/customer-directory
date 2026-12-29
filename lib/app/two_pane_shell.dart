import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/theme/app_theme.dart';
import 'customers_pane.dart';

/// From 840 px, shows the list beside the current page. Below that, just the
/// page.
class TwoPaneShell extends StatelessWidget {
  const TwoPaneShell({required this.selectedId, required this.child, super.key});

  final int? selectedId;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isTwoPane = context.isTwoPane;
    final width = MediaQuery.sizeOf(context).width;
    return AnnotatedRegion(
      // Every page has the blue header behind the status bar.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Row(
          children: [
            if (isTwoPane) ...[
              SizedBox(
                width: (width * 0.32).clamp(340.0, 420.0),
                child: CustomersPane(selectedId: selectedId),
              ),
              const VerticalDivider(width: 1),
            ],
            // The key keeps the page's state when the window crosses 840 px.
            Expanded(key: const ValueKey('page'), child: child),
          ],
        ),
      ),
    );
  }
}
