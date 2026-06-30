import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/app_routes.dart';
import '../../../core/app_theme.dart';
import '../../../core/constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../providers/app_providers.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/mode3_provider.dart';
import '../../../providers/storage_provider.dart';
import '../../../providers/subscription_provider.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/qr_card.dart';
import 'mode3_editor_screen.dart';

class Mode3Screen extends ConsumerWidget {
  const Mode3Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final canAccess = ref.watch(canAccessMode3Provider);
    final mode3State = ref.watch(mode3Provider);
    final authState = ref.watch(authProvider);
    final isOnline = ref.watch(isOnlineProvider);

    // Load data when screen opens
    ref.listen(authProvider, (previous, next) {
      if (next.user != null && previous?.user?.id != next.user?.id && canAccess) {
        ref.read(mode3Provider.notifier).loadQrItems(next.user!.id);
      }
    });

    if (authState.user != null && canAccess && mode3State.status == Mode3Status.initial) {
      ref.read(mode3Provider.notifier).loadQrItems(authState.user!.id);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.mode3),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(child: ModeBadge(mode: AppConstants.mode3)),
          ),
        ],
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            children: [
              if (!isOnline)
                Card(
                  color: Theme.of(context).colorScheme.errorContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(l10n.offlineBanner),
                  ),
                ),
              // Storage Analysis Card
              Card(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.diamond_outlined,
                            size: 20,
                            color: AppTheme.mode3Color,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Premium Storage',
                            style: TextStyle(
                              color: AppTheme.mode3Color,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(
                        value: mode3State.usagePercent,
                        backgroundColor: Theme.of(context).colorScheme.surface,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          mode3State.isStorageLimitReached
                              ? Colors.red
                              : AppTheme.mode3Color,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${(mode3State.usagePercent * 100).toStringAsFixed(0)}% Used',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      Text(
                        '${_formatBytes(mode3State.totalStorageUsed)} / ${_formatBytes(mode3State.storageLimit)}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      if (mode3State.isStorageLimitReached)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            l10n.storageLimitReached,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                              fontSize: 12,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                l10n.mode3QrList,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              if (mode3State.status == Mode3Status.loading)
                const Center(child: CircularProgressIndicator())
              else if (mode3State.qrItems.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      children: [
                        Icon(
                          Icons.diamond_outlined,
                          size: 64,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No business QR codes yet',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Create your first business QR to get started',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...mode3State.qrItems.map((item) => QrCard(
                      data: item.qrData,
                      title: item.title,
                      subtitle: _formatDate(item.updatedAt),
                    )),
            ],
          ),
          if (!canAccess)
            PremiumLockOverlay(
              onUpgrade: () =>
                  Navigator.pushNamed(context, AppRoutes.subscription),
            ),
        ],
      ),
      floatingActionButton: canAccess
          ? FloatingActionButton(
              onPressed: isOnline && !mode3State.isStorageLimitReached
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const Mode3EditorScreen(),
                        ),
                      );
                    }
                  : null,
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
