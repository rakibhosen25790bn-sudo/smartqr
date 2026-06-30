import 'package:flutter/material.dart';

import '../../core/app_theme.dart';
import '../../core/constants.dart';
import '../../core/localization/app_localizations.dart';

class ModeBadge extends StatelessWidget {
  final int mode;

  const ModeBadge({super.key, required this.mode});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final label = switch (mode) {
      1 => l10n.mode1,
      2 => l10n.mode2,
      3 => l10n.mode3,
      _ => 'Mode $mode',
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.modeColor(mode).withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.modeColor(mode)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: AppTheme.modeColor(mode),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class StorageAnalysisCard extends StatelessWidget {
  final double usagePercent;
  final String usedFormatted;
  final String limitFormatted;

  const StorageAnalysisCard({
    super.key,
    required this.usagePercent,
    required this.usedFormatted,
    required this.limitFormatted,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${usagePercent.toStringAsFixed(0)}% Used',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: usagePercent / 100,
                minHeight: 6,
                backgroundColor: colorScheme.surfaceContainerHighest,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$usedFormatted / $limitFormatted',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class SyncStatusBadge extends StatelessWidget {
  final SyncStatus status;
  final double? progress;

  const SyncStatusBadge({
    super.key,
    required this.status,
    this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (icon, color, label) = switch (status) {
      SyncStatus.uploading => (
          Icons.cloud_upload,
          colorScheme.primary,
          progress != null
              ? '${(progress! * 100).toInt()}%'
              : '...',
        ),
      SyncStatus.synced => (Icons.check_circle, Colors.green, ''),
      SyncStatus.failed => (Icons.error, colorScheme.error, ''),
      SyncStatus.pending => (Icons.schedule, Colors.orange, ''),
    };

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        shape: BoxShape.circle,
      ),
      child: progress != null && status == SyncStatus.uploading
          ? SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 2,
                color: color,
              ),
            )
          : Icon(icon, size: 16, color: color, semanticLabel: label),
    );
  }
}

class OfflineBanner extends StatelessWidget {
  final bool isOnline;
  final VoidCallback? onDismiss;

  const OfflineBanner({
    super.key,
    required this.isOnline,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return MaterialBanner(
      backgroundColor: isOnline
          ? Colors.green.withValues(alpha: 0.1)
          : colorScheme.errorContainer,
      content: Text(isOnline ? l10n.onlineBanner : l10n.offlineBanner),
      leading: Icon(
        isOnline ? Icons.wifi : Icons.wifi_off,
        color: isOnline ? Colors.green : colorScheme.error,
      ),
      actions: [
        if (onDismiss != null)
          TextButton(onPressed: onDismiss, child: Text(l10n.confirm)),
      ],
    );
  }
}

class LoadingWidget extends StatelessWidget {
  final String? message;

  const LoadingWidget({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          if (message != null) ...[
            const SizedBox(height: 16),
            Text(message ?? l10n.loading),
          ],
        ],
      ),
    );
  }
}

class PremiumLockOverlay extends StatelessWidget {
  final VoidCallback? onUpgrade;

  const PremiumLockOverlay({super.key, this.onUpgrade});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      color: colorScheme.surface.withValues(alpha: 0.9),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.lock, size: 64, color: AppTheme.mode3Color),
            const SizedBox(height: 16),
            Text(
              l10n.mode3Locked,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (onUpgrade != null) ...[
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: onUpgrade,
                child: Text(l10n.upgradePremium),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
