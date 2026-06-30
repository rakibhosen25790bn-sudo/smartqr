import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/app_routes.dart';
import '../../../core/app_theme.dart';
import '../../../core/constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../providers/app_providers.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/mode2_provider.dart';
import '../../../providers/storage_provider.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/qr_card.dart';
import 'mode2_text_link_editor_screen.dart';

class Mode2Screen extends ConsumerWidget {
  const Mode2Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final mode2State = ref.watch(mode2Provider);
    final authState = ref.watch(authProvider);
    final isOnline = ref.watch(isOnlineProvider);

    // Load data when screen opens
    ref.listen(authProvider, (previous, next) {
      if (next.user != null && previous?.user?.id != next.user?.id) {
        ref.read(mode2Provider.notifier).loadQrItems(next.user!.id);
      }
    });

    if (authState.user != null && mode2State.status == Mode2Status.initial) {
      ref.read(mode2Provider.notifier).loadQrItems(authState.user!.id);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.mode2),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(child: ModeBadge(mode: AppConstants.mode2)),
          ),
        ],
      ),
      body: ListView(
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
                        Icons.cloud_outlined,
                        size: 20,
                        color: AppTheme.mode2Color,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Cloud Storage',
                        style: TextStyle(
                          color: AppTheme.mode2Color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: mode2State.usagePercent,
                    backgroundColor: Theme.of(context).colorScheme.surface,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      mode2State.isStorageLimitReached
                          ? Colors.red
                          : AppTheme.mode2Color,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${(mode2State.usagePercent * 100).toStringAsFixed(0)}% Used',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Text(
                    '${_formatBytes(mode2State.totalStorageUsed)} / ${_formatBytes(mode2State.storageLimit)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  if (mode2State.isStorageLimitReached)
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
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ActionChip(
                label: Text(l10n.addText),
                avatar: const Icon(Icons.text_fields),
                onPressed: isOnline && !mode2State.isStorageLimitReached
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const Mode2TextLinkEditorScreen(
                              editorType: Mode2EditorType.text,
                            ),
                          ),
                        );
                      }
                    : null,
              ),
              ActionChip(
                label: Text(l10n.addLink),
                avatar: const Icon(Icons.link),
                onPressed: isOnline && !mode2State.isStorageLimitReached
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const Mode2TextLinkEditorScreen(
                              editorType: Mode2EditorType.link,
                            ),
                          ),
                        );
                      }
                    : null,
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            l10n.mode2QrList,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          if (mode2State.status == Mode2Status.loading)
            const Center(child: CircularProgressIndicator())
          else if (mode2State.qrItems.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    Icon(
                      Icons.cloud_outlined,
                      size: 64,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No QR codes yet',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Create your first QR code to get started',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            )
          else
            ...mode2State.qrItems.map((item) => QrCard(
                  data: item.qrData,
                  title: item.title,
                  subtitle: _formatDate(item.updatedAt),
                )),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: isOnline && !mode2State.isStorageLimitReached
            ? () {
                showModalBottomSheet(
                  context: context,
                  builder: (ctx) => SafeArea(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          leading: const Icon(Icons.text_fields),
                          title: Text(l10n.addText),
                          onTap: () {
                            Navigator.pop(ctx);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const Mode2TextLinkEditorScreen(
                                  editorType: Mode2EditorType.text,
                                ),
                              ),
                            );
                          },
                        ),
                        ListTile(
                          leading: const Icon(Icons.link),
                          title: Text(l10n.addLink),
                          onTap: () {
                            Navigator.pop(ctx);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const Mode2TextLinkEditorScreen(
                                  editorType: Mode2EditorType.link,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              }
            : null,
        child: const Icon(Icons.add),
      ),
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
