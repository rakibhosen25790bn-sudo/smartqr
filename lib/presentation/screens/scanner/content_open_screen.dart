import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../data/models/qr_item_model.dart';
import 'scan_preview_screen.dart';

class ContentOpenScreen extends StatelessWidget {
  final dynamic args;

  const ContentOpenScreen({super.key, this.args});

  ScanPreviewArgs? get previewArgs =>
      args is ScanPreviewArgs ? args as ScanPreviewArgs : null;

  Future<void> _openContent(BuildContext context) async {
    final preview = previewArgs;
    if (preview == null) return;

    if (preview.contentType == QrContentType.link) {
      final uri = Uri.tryParse(preview.content);
      if (uri != null && await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final preview = previewArgs;

    if (preview == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.open)),
        body: const Center(child: Text('No content')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.open)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _iconForType(preview.contentType),
                size: 80,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 24),
              Text(
                preview.title ?? preview.contentType.name,
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                preview.content,
                textAlign: TextAlign.center,
                maxLines: 10,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 32),
              if (preview.contentType == QrContentType.link)
                ElevatedButton.icon(
                  onPressed: () => _openContent(context),
                  icon: const Icon(Icons.open_in_browser),
                  label: Text(l10n.open),
                ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _iconForType(QrContentType type) {
    return switch (type) {
      QrContentType.link => Icons.link,
      QrContentType.text => Icons.text_fields,
      QrContentType.file => Icons.picture_as_pdf,
      QrContentType.wifi => Icons.wifi,
      QrContentType.contact => Icons.contact_phone,
      QrContentType.appData => Icons.qr_code_2,
    };
  }
}
