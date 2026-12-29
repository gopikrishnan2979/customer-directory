import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/widgets/app_card.dart';
import '../../../domain/entities/customer_detail.dart';

/// Call, Email and Map. A button is off when its detail is missing.
class ContactActions extends StatelessWidget {
  const ContactActions({required this.detail, super.key});

  final CustomerDetail detail;

  @override
  Widget build(BuildContext context) {
    final CustomerDetail(:phone, :addressLines, :customer) = detail;
    return Row(
      spacing: 10,
      children: [
        _ActionButton(
          icon: Icons.call_outlined,
          label: 'Call',
          uri: phone.isEmpty ? null : Uri(scheme: 'tel', path: phone.replaceAll(' ', '')),
        ),
        _ActionButton(
          icon: Icons.mail_outline,
          label: 'Email',
          uri: customer.email.isEmpty ? null : Uri(scheme: 'mailto', path: customer.email),
        ),
        _ActionButton(
          icon: Icons.place_outlined,
          label: 'Map',
          // The API's coordinates are random, so look up the address instead.
          uri: addressLines.isEmpty
              ? null
              : Uri.https('www.google.com', '/maps/search/', {
                  'api': '1',
                  'query': addressLines.join(', '),
                }),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.icon, required this.label, required this.uri});

  final IconData icon;
  final String label;
  final Uri? uri;

  Future<void> _open(BuildContext context, Uri uri) async {
    final messenger = ScaffoldMessenger.of(context);
    var opened = false;
    try {
      opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } on Exception {
      // Some platforms throw instead of returning false, e.g. a tablet without
      // a phone app.
    }
    if (!opened) {
      messenger.showSnackBar(SnackBar(content: Text('No app on this device can open “$label”.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final uri = this.uri;
    final isEnabled = uri != null;
    final muted = context.colors.onSurfaceVariant;
    return Expanded(
      child: Semantics(
        button: true,
        enabled: isEnabled,
        child: Opacity(
          opacity: isEnabled ? 1 : 0.6,
          child: AppCard(
            radius: 18,
            padding: const EdgeInsets.symmetric(vertical: 9),
            onTap: isEnabled ? () => _open(context, uri) : null,
            child: Column(
              spacing: 4,
              children: [
                Icon(icon, size: 22, color: isEnabled ? context.colors.primary : muted),
                Text(
                  label,
                  style: context.text.labelLarge!.copyWith(color: isEnabled ? null : muted),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
