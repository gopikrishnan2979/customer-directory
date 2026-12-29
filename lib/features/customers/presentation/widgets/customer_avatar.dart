import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/customer.dart';

/// The customer's photo, or their initials if it is missing or doesn't load.
class CustomerAvatar extends StatelessWidget {
  const CustomerAvatar({required this.customer, this.size = 52, super.key});

  final Customer customer;
  final double size;

  @override
  Widget build(BuildContext context) {
    final initials = Text(
      customer.initials,
      textScaler: TextScaler.noScaling,
      style: context.text.titleSmall!.copyWith(
        fontSize: size * 0.365,
        height: 1,
        color: AppColors.onPhotoBackground,
      ),
    );
    final photoSize = size * 0.68;
    const backgrounds = AppColors.photoBackgrounds;

    return Skeleton.leaf(
      child: ExcludeSemantics(
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: backgrounds[customer.id % backgrounds.length],
          ),
          child: customer.imageUrl.isEmpty
              ? initials
              : CachedNetworkImage(
                  imageUrl: customer.imageUrl,
                  width: photoSize,
                  height: photoSize,
                  errorWidget: (_, _, _) => Center(child: initials),
                ),
        ),
      ),
    );
  }
}
