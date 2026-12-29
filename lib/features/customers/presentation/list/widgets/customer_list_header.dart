import 'package:flutter/material.dart';

import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/widgets/hero_background.dart';

/// The header of the list. The title scrolls away; the search field stays.
class CustomerListHeader extends SliverPersistentHeaderDelegate {
  CustomerListHeader({
    required this.topPadding,
    required this.textScaler,
    required this.isRounded,
    required this.countLabel,
    required this.action,
    required this.searchField,
  });

  static const _gap = 16.0;
  static const _bottomPadding = 20.0;

  final double topPadding;
  final TextScaler textScaler;
  final bool isRounded;

  /// Such as "208" or "23 of 208". Null until the list has loaded.
  final String? countLabel;
  final Widget action;
  final Widget searchField;

  double get _titleHeight => textScaler.scale(36).clamp(44, double.infinity);
  double get _searchHeight => (textScaler.scale(24) + 28).clamp(52, double.infinity);

  @override
  double get minExtent => topPadding + _searchHeight + _bottomPadding;

  @override
  double get maxExtent => minExtent + _titleHeight + _gap;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final hidden = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0);
    return HeroBackground(
      borderRadius: isRounded
          ? const BorderRadius.vertical(bottom: Radius.circular(28))
          : BorderRadius.zero,
      child: Stack(
        children: [
          Positioned(
            left: 20,
            right: 20,
            top: topPadding - shrinkOffset,
            height: _titleHeight,
            child: Opacity(
              opacity: 1 - hidden,
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Flexible(
                          child: Semantics(
                            header: true,
                            child: Text(
                              'Customers',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.text.headlineMedium!.copyWith(color: Colors.white),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        if (countLabel case final label?)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: context.appColors.heroButton,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              label,
                              style: context.text.labelLarge!.copyWith(color: Colors.white),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  action,
                ],
              ),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: _bottomPadding,
            height: _searchHeight,
            child: searchField,
          ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(CustomerListHeader oldDelegate) =>
      topPadding != oldDelegate.topPadding ||
      textScaler != oldDelegate.textScaler ||
      isRounded != oldDelegate.isRounded ||
      countLabel != oldDelegate.countLabel ||
      action != oldDelegate.action ||
      searchField != oldDelegate.searchField;
}
