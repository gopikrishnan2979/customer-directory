import 'package:flutter/material.dart';

import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/widgets/app_card.dart';
import '../../../domain/entities/customer.dart';
import '../../widgets/customer_avatar.dart';

class CustomerCard extends StatelessWidget {
  const CustomerCard({
    required this.customer,
    this.highlight = '',
    this.isSelected = false,
    this.onTap,
    super.key,
  });

  /// Stand-in for the loading skeleton.
  static const placeholder = Customer(
    id: 0,
    firstName: 'Loading',
    lastName: 'Customer',
    email: 'loading.customer@example.com',
    companyName: 'Loading Company',
  );

  final Customer customer;

  /// The part of the name to mark, from a search.
  final String highlight;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final lines = context.hasLargeText ? null : 1;
    final overflow = context.hasLargeText ? null : TextOverflow.ellipsis;
    final muted = context.colors.onSurfaceVariant;

    return Semantics(
      selected: isSelected,
      child: AppCard(
        radius: 18,
        isSelected: isSelected,
        onTap: onTap,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            CustomerAvatar(customer: customer),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    _name(context),
                    style: context.text.titleMedium,
                    maxLines: context.hasLargeText ? null : 2,
                    overflow: overflow,
                  ),
                  const SizedBox(height: 1),
                  Text(
                    customer.email.isEmpty ? 'No email' : customer.email,
                    style: context.text.bodyMedium!.copyWith(color: muted),
                    maxLines: lines,
                    overflow: overflow,
                  ),
                  const SizedBox(height: 1),
                  Row(
                    children: [
                      Icon(Icons.apartment_outlined, size: 16, color: muted),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          customer.companyName.isEmpty ? 'No company' : customer.companyName,
                          style: context.text.bodyMedium,
                          maxLines: lines,
                          overflow: overflow,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  TextSpan _name(BuildContext context) {
    final name = customer.fullName;
    if (name.isEmpty) return const TextSpan(text: 'Unnamed customer');

    final text = highlight.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
    final start = text.isEmpty ? -1 : name.toLowerCase().indexOf(text);
    if (start < 0) return TextSpan(text: name);

    final end = start + text.length;
    return TextSpan(
      children: [
        TextSpan(text: name.substring(0, start)),
        TextSpan(
          text: name.substring(start, end),
          style: TextStyle(
            color: context.colors.onPrimaryContainer,
            backgroundColor: context.colors.primaryContainer,
          ),
        ),
        TextSpan(text: name.substring(end)),
      ],
    );
  }
}
