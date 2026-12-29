import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_skeleton.dart';
import '../../../../core/widgets/failure_messages.dart';
import '../../../../core/widgets/hero_background.dart';
import '../../../../core/widgets/hero_icon_button.dart';
import '../../domain/entities/customer.dart';
import '../../domain/entities/customer_detail.dart';
import '../list/widgets/customer_card.dart';
import '../widgets/customer_avatar.dart';
import 'cubit/customer_detail_cubit.dart';
import 'widgets/contact_actions.dart';
import 'widgets/contact_card.dart';

class CustomerDetailPage extends StatelessWidget {
  const CustomerDetailPage({required this.onBack, this.preview, super.key});

  /// What the list already knows, shown while the rest loads. Null when the page
  /// was opened from a link.
  final Customer? preview;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final isWide = context.isTwoPane;
    final topPadding = MediaQuery.paddingOf(context).top;
    final heroHeight = isWide ? 172.0 : topPadding + 120;

    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            SizedBox(height: heroHeight, width: double.infinity, child: const HeroBackground()),
            Padding(
              padding: EdgeInsets.fromLTRB(
                isWide ? 40 : 16,
                heroHeight - (isWide ? 60 : 56),
                isWide ? 40 : 16,
                24 + MediaQuery.paddingOf(context).bottom,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 840),
                child: BlocBuilder<CustomerDetailCubit, CustomerDetailState>(
                  builder: (context, state) => _Content(state, preview: preview, isWide: isWide),
                ),
              ),
            ),
            if (!isWide)
              Positioned(
                left: 16,
                top: topPadding + 8,
                child: HeroIconButton(
                  icon: Icons.arrow_back,
                  tooltip: 'Back to customers',
                  onPressed: onBack,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content(this.state, {required this.preview, required this.isWide});

  final CustomerDetailState state;
  final Customer? preview;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final customer = switch (state) {
      CustomerDetailLoaded(:final detail) => detail.customer,
      _ => preview,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (customer != null)
          _Header(customer, isWide: isWide)
        else if (state is CustomerDetailLoading)
          AppSkeleton(
            label: 'Loading customer',
            child: _Header(CustomerCard.placeholder, isWide: isWide),
          )
        else
          const SizedBox(height: 80),
        SizedBox(height: isWide ? 24 : 20),
        switch (state) {
          CustomerDetailLoading() => AppSkeleton(
            label: 'Loading contact details',
            child: _Details(ContactCard.placeholder, isWide: isWide),
          ),
          CustomerDetailLoaded(:final detail) => _Details(detail, isWide: isWide),
          CustomerDetailFailed(:final failure) => _FailureCard(failure),
        },
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header(this.customer, {required this.isWide});

  final Customer customer;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final avatar = Container(
      padding: EdgeInsets.all(isWide ? 6 : 5),
      decoration: BoxDecoration(shape: BoxShape.circle, color: context.colors.surface),
      child: CustomerAvatar(customer: customer, size: isWide ? 132 : 104),
    );
    final align = isWide ? TextAlign.start : TextAlign.center;
    final name = Semantics(
      header: true,
      child: Text(
        customer.fullName.isEmpty ? 'Unnamed customer' : customer.fullName,
        textAlign: align,
        style: isWide ? context.text.displaySmall : context.text.headlineSmall,
      ),
    );
    final email = Text(
      // A zero-width space lets a long address break before the @.
      customer.email.isEmpty ? 'No email' : customer.email.replaceFirst('@', '\u200B@'),
      semanticsLabel: customer.email.isEmpty ? null : customer.email,
      textAlign: align,
      style: context.text.labelMedium!.copyWith(color: context.colors.onSurfaceVariant),
    );

    if (!isWide) {
      return Column(children: [avatar, const SizedBox(height: 10), name, email]);
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        avatar,
        const SizedBox(width: 24),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [name, email]),
          ),
        ),
      ],
    );
  }
}

class _Details extends StatelessWidget {
  const _Details(this.detail, {required this.isWide});

  final CustomerDetail detail;
  final bool isWide;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: isWide ? CrossAxisAlignment.start : CrossAxisAlignment.stretch,
    children: [
      ConstrainedBox(
        constraints: BoxConstraints(maxWidth: isWide ? 300 : double.infinity),
        child: ContactActions(detail: detail),
      ),
      SizedBox(height: isWide ? 24 : 12),
      ContactCard(detail: detail, isWide: isWide),
    ],
  );
}

class _FailureCard extends StatelessWidget {
  const _FailureCard(this.failure);

  final Failure failure;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
    child: Column(
      children: [
        Text(
          failure.canRetry ? 'Contact details didn’t load' : 'Customer not found',
          style: context.text.titleSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          failure.detailMessage,
          textAlign: TextAlign.center,
          style: context.text.labelMedium!.copyWith(color: context.colors.onSurfaceVariant),
        ),
        if (failure.canRetry) ...[
          const SizedBox(height: 18),
          FilledButton(
            onPressed: context.read<CustomerDetailCubit>().load,
            child: const Text('Retry'),
          ),
        ],
      ],
    ),
  );
}
