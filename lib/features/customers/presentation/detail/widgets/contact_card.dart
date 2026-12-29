import 'package:flutter/material.dart';

import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/widgets/app_card.dart';
import '../../../domain/entities/customer.dart';
import '../../../domain/entities/customer_detail.dart';

/// Phone, address, company and job title: a list on phones, two columns when
/// there is room.
class ContactCard extends StatelessWidget {
  const ContactCard({required this.detail, required this.isWide, super.key});

  /// Stand-in for the loading skeleton.
  static const placeholder = CustomerDetail(
    customer: Customer(id: 0, companyName: 'Loading Company', jobTitle: 'Loading title'),
    phone: '+00 000-000-0000',
    addressLines: ['000 Loading Street', 'Loading, Loading 00000', 'Loading'],
  );

  final CustomerDetail detail;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final phone = _Info(Icons.call_outlined, 'Phone', detail.phone);
    final address = _Info(Icons.place_outlined, 'Address', detail.addressLines.join('\n'));
    final company = _Info(Icons.apartment_outlined, 'Company', detail.customer.companyName);
    final jobTitle = _Info(Icons.work_outline, 'Job title', detail.customer.jobTitle);

    if (!isWide) {
      return AppCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
        child: Column(
          children: [
            phone,
            const Divider(height: 1),
            address,
            const Divider(height: 1),
            company,
            const Divider(height: 1),
            jobTitle,
          ],
        ),
      );
    }
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 32,
        children: [
          Expanded(child: Column(spacing: 8, children: [phone, address])),
          Expanded(child: Column(spacing: 8, children: [company, jobTitle])),
        ],
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info(this.icon, this.label, this.value);

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final muted = context.colors.onSurfaceVariant;
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 13),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: context.colors.primaryContainer,
              child: Icon(icon, size: 20, color: context.colors.primary),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: context.text.bodyMedium!.copyWith(color: muted)),
                  Text(
                    value.isEmpty ? 'Not provided' : value,
                    style: context.text.bodyLarge!.copyWith(color: value.isEmpty ? muted : null),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
