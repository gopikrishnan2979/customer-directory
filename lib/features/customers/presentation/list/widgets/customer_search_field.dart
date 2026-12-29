import 'package:flutter/material.dart';

import '../../../../../core/theme/app_theme.dart';

class CustomerSearchField extends StatefulWidget {
  const CustomerSearchField({
    required this.controller,
    required this.isSearching,
    required this.onChanged,
    super.key,
  });

  final TextEditingController controller;
  final bool isSearching;
  final ValueChanged<String> onChanged;

  @override
  State<CustomerSearchField> createState() => _CustomerSearchFieldState();
}

class _CustomerSearchFieldState extends State<CustomerSearchField> {
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _clear() {
    widget.controller.clear();
    widget.onChanged('');
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ListenableBuilder(
      listenable: Listenable.merge([_focusNode, widget.controller]),
      builder: (context, _) => Container(
        clipBehavior: Clip.antiAlias,
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          border: _focusNode.hasFocus
              ? Border.all(color: context.appColors.focusRing, width: 3)
              : null,
        ),
        decoration: BoxDecoration(
          color: colors.surfaceContainer,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            TextField(
              controller: widget.controller,
              focusNode: _focusNode,
              onChanged: widget.onChanged,
              textInputAction: TextInputAction.search,
              autocorrect: false,
              style: context.text.labelMedium,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Search by name',
                hintStyle: context.text.labelMedium!.copyWith(color: colors.onSurfaceVariant),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                prefixIcon: Icon(Icons.search, size: 22, color: colors.onSurfaceVariant),
                suffixIcon: widget.controller.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: _clear,
                        tooltip: 'Clear search',
                        icon: Icon(Icons.close, size: 22, color: colors.onSurface),
                      ),
              ),
            ),
            if (widget.isSearching)
              Positioned(
                left: 22,
                right: 22,
                // Just above the focus ring, which would cover it.
                bottom: 3,
                child: LinearProgressIndicator(
                  minHeight: 3,
                  color: colors.primary,
                  backgroundColor: colors.primaryContainer,
                  semanticsLabel: 'Searching',
                ),
              ),
          ],
        ),
      ),
    );
  }
}
