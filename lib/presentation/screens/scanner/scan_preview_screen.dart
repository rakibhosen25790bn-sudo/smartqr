import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/app_routes.dart';
import '../../../core/app_theme.dart';
import '../../../core/constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../data/models/qr_item_model.dart';
import '../../../services/qr_generator_service.dart';

class ScanPreviewArgs {
  final String content;
  final QrContentType contentType;
  final String? title;
  final String? ownerName;
  final int? fileSize;
  final DateTime? createdAt;
  final String? description;
  final bool isVerified;
  final int? mode;

  const ScanPreviewArgs({
    required this.content,
    required this.contentType,
    this.title,
    this.ownerName,
    this.fileSize,
    this.createdAt,
    this.description,
    this.isVerified = true,
    this.mode,
  });
}

class ScanPreviewScreen extends StatelessWidget {
  final dynamic args;

  const ScanPreviewScreen({super.key, this.args});

  ScanPreviewArgs? get previewArgs =>
      args is ScanPreviewArgs ? args as ScanPreviewArgs : null;

  bool _isSuspiciousLink(String content) {
    if (!content.startsWith('http')) return false;
    final uri = Uri.tryParse(content);
    if (uri == null) return true;
    final suspicious = ['bit.ly', 'tinyurl', 'goo.gl'];
    return suspicious.any((d) => uri.host.contains(d));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final preview = previewArgs;
    final colorScheme = Theme.of(context).colorScheme;

    if (preview == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.preview)),
        body: const Center(child: Text('No preview data')),
      );
    }

    // Parse SmartQr data to get actual content
    final smartQrData = QrGeneratorService.instance.parseSmartQrData(preview.content);
    final displayContent = smartQrData != null
        ? (smartQrData['content'] as String? ?? preview.content)
        : preview.content;
    final mode = smartQrData != null ? (smartQrData['mode'] as int? ?? 1) : preview.mode;
    final ownerId = smartQrData != null ? (smartQrData['owner_id'] as String? ?? '') : '';

    final isSuspicious = preview.contentType == QrContentType.link &&
        _isSuspiciousLink(displayContent);
    final requiresPreview = mode == AppConstants.mode2 ||
        mode == AppConstants.mode3 ||
        preview.contentType == QrContentType.appData;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.preview),
        actions: [
          if (smartQrData != null)
            Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.modeColor(mode).withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.qr_code,
                    size: 16,
                    color: AppTheme.modeColor(mode),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Mode $mode',
                    style: TextStyle(
                      color: AppTheme.modeColor(mode),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(
              _iconForType(preview.contentType),
              size: 64,
              color: colorScheme.primary,
            ),
            const SizedBox(height: 24),
            if (preview.title != null)
              Text(
                preview.title!,
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
            const SizedBox(height: 16),
            _InfoRow(l10n.type, preview.contentType.name),
            if (preview.fileSize != null)
              _InfoRow(l10n.size, '${preview.fileSize} bytes'),
            if (smartQrData != null && ownerId.isNotEmpty)
              _InfoRow('Owner ID', ownerId.substring(0, 8) + '...'),
            if (preview.ownerName != null)
              _InfoRow('Shared by', preview.ownerName!),
            if (preview.createdAt != null)
              _InfoRow(
                l10n.createdDate,
                DateFormat.yMMMd().format(preview.createdAt!),
              ),
            if (preview.description != null)
              _InfoRow('Description', preview.description!),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                displayContent,
                maxLines: 5,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontFamily: 'monospace'),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(
                  isSuspicious ? Icons.warning : Icons.verified,
                  color: isSuspicious ? colorScheme.error : Colors.green,
                ),
                const SizedBox(width: 8),
                Text(
                  isSuspicious ? l10n.suspiciousLink : l10n.verified,
                  style: TextStyle(
                    color: isSuspicious ? colorScheme.error : Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(l10n.cancel),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.contentOpen,
                        arguments: ContentOpenArgs(
                          content: displayContent,
                          contentType: preview.contentType,
                          mode: mode,
                          isSmartQr: smartQrData != null,
                        ),
                      );
                    },
                    child: Text(l10n.open),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _iconForType(QrContentType type) {
    return switch (type) {
      QrContentType.link => Icons.link,
      QrContentType.text => Icons.text_fields,
      QrContentType.file => Icons.insert_drive_file,
      QrContentType.wifi => Icons.wifi,
      QrContentType.contact => Icons.contact_phone,
      QrContentType.appData => Icons.qr_code,
    };
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(label, style: Theme.of(context).textTheme.bodySmall),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
