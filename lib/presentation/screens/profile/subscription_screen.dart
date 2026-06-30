import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/localization/app_localizations.dart';
import '../../../providers/subscription_provider.dart';

class SubscriptionScreen extends ConsumerWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final subscription = ref.watch(subscriptionProvider);
    final isPremium = subscription.isPremiumActive;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.subscription)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SectionHeader(title: '📊 ${l10n.currentPlan}'),
          Card(
            child: ListTile(
              leading: Icon(
                isPremium ? Icons.diamond : Icons.person,
                color: isPremium ? Colors.purple : null,
              ),
              title: Text(isPremium ? l10n.premiumPlan : l10n.freePlan),
              subtitle: Text(subscription.status.name),
            ),
          ),
          if (isPremium) ...[
            const SizedBox(height: 16),
            _SectionHeader(title: '📅 Subscription Info'),
            if (subscription.startDate != null)
              _InfoTile('Start', DateFormat.yMMMd().format(subscription.startDate!)),
            if (subscription.expiryDate != null)
              _InfoTile('Expiry', DateFormat.yMMMd().format(subscription.expiryDate!)),
            if (subscription.remainingDays != null)
              _InfoTile('Remaining Days', '${subscription.remainingDays}'),
            const SizedBox(height: 16),
            _SectionHeader(title: '💳 Payment Info'),
            if (subscription.lastTransactionId != null)
              _InfoTile('Transaction ID', subscription.lastTransactionId!),
            if (subscription.lastPaymentDate != null)
              _InfoTile('Last Payment', DateFormat.yMMMd().format(subscription.lastPaymentDate!)),
          ],
          const SizedBox(height: 16),
          _SectionHeader(title: '🚀 Premium Features'),
          const _FeatureTile('Mode 3 Access', Icons.lock_open),
          const _FeatureTile('Cloud Storage', Icons.cloud),
          const _FeatureTile('Analytics', Icons.analytics),
          const _FeatureTile('Custom QR Design', Icons.palette),
          const _FeatureTile('Priority Support', Icons.support_agent),
          const SizedBox(height: 24),
          if (!isPremium)
            ElevatedButton(
              onPressed: () {},
              child: Text(l10n.upgradePremium),
            )
          else ...[
            OutlinedButton(
              onPressed: () {},
              child: Text(l10n.renewSubscription),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () {},
              child: Text(l10n.cancelSubscription),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () {},
              child: Text(l10n.paymentHistory),
            ),
          ],
          const SizedBox(height: 8),
          TextButton(
            onPressed: () {},
            child: Text(l10n.paymentSupport),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String label;
  final String value;
  const _InfoTile(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label, style: Theme.of(context).textTheme.bodySmall),
      subtitle: Text(value),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final String title;
  final IconData icon;
  const _FeatureTile(this.title, this.icon);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, size: 20),
      title: Text(title),
      dense: true,
    );
  }
}
