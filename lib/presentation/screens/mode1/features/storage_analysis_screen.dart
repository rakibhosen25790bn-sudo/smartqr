import 'package:flutter/material.dart';

import '../../../core/localization/app_localizations.dart';

class StorageAnalysisScreen extends StatelessWidget {
  const StorageAnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.storageAnalysis)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _StorageRow('Photos', '0 B'),
          _StorageRow('Videos', '0 B'),
          _StorageRow('Documents', '0 B'),
          _StorageRow('Audio', '0 B'),
          const Divider(height: 32),
          _StorageRow('Total Used', '0 B', bold: true),
          _StorageRow('Available Device Storage', '-'),
        ],
      ),
    );
  }
}

class _StorageRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;

  const _StorageRow(this.label, this.value, {this.bold = false});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        label,
        style: bold ? const TextStyle(fontWeight: FontWeight.bold) : null,
      ),
      trailing: Text(value),
    );
  }
}
