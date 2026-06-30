import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/localization/app_localizations.dart';
import '../../../providers/auth_provider.dart';

class MyAccountScreen extends ConsumerWidget {
  const MyAccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(authProvider).user;

    if (user == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.myAccount)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.myAccount)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SectionHeader(title: '🖼️ Profile Info'),
          _InfoTile(l10n.fullName, user.displayName ?? '-'),
          _InfoTile(l10n.username, user.username ?? '-'),
          _InfoTile(l10n.email, user.email),
          _InfoTile(l10n.phoneNumber, user.phoneNumber ?? '-'),
          _InfoTile(l10n.aboutMe, user.aboutMe ?? '-'),
          const Divider(height: 32),
          _SectionHeader(title: '📊 Account Status'),
          _InfoTile(
            l10n.accountType,
            user.isPremium ? l10n.premiumUser : l10n.freeUser,
          ),
          _InfoTile(l10n.memberSince, DateFormat.yMMMd().format(user.memberSince)),
          if (user.premiumExpiryDate != null)
            _InfoTile(
              'Premium Expiry',
              DateFormat.yMMMd().format(user.premiumExpiryDate!),
            ),
          const Divider(height: 32),
          _SectionHeader(title: '💾 Usage Info'),
          _InfoTile(l10n.totalQrCreated, '${user.totalQrCreated}'),
          _InfoTile(l10n.totalQrSaved, '${user.totalQrSaved}'),
          _InfoTile('Mode 1 ${l10n.storageUsed}', _formatBytes(user.mode1StorageUsed)),
          _InfoTile('Mode 2 ${l10n.storageUsed}', _formatBytes(user.mode2StorageUsed)),
          _InfoTile('Mode 3 ${l10n.storageUsed}', _formatBytes(user.mode3StorageUsed)),
          _InfoTile(l10n.storageUsed, _formatBytes(user.totalStorageUsed)),
          const Divider(height: 32),
          _SectionHeader(title: '🔄 Backup & Sync'),
          _InfoTile('Sync', user.syncEnabled ? 'Enabled' : 'Disabled'),
          _InfoTile(
            'Last Backup',
            user.lastBackupDate != null
                ? DateFormat.yMMMd().format(user.lastBackupDate!)
                : '-',
          ),
          const Divider(height: 32),
          _SectionHeader(title: '🔐 Account Security'),
          ListTile(
            leading: const Icon(Icons.lock),
            title: Text(l10n.changePassword),
            trailing: const Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }

  String _formatBytes(int bytes) {
    if (bytes >= 1073741824) return '${(bytes / 1073741824).toStringAsFixed(1)} GB';
    if (bytes >= 1048576) return '${(bytes / 1048576).toStringAsFixed(1)} MB';
    if (bytes >= 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '$bytes B';
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
      ),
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
      subtitle: Text(value, style: Theme.of(context).textTheme.bodyLarge),
    );
  }
}
