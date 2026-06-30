import 'package:flutter/material.dart';

import '../../../core/localization/app_localizations.dart';

class StorageLocationScreen extends StatefulWidget {
  const StorageLocationScreen({super.key});

  @override
  State<StorageLocationScreen> createState() => _StorageLocationScreenState();
}

class _StorageLocationScreenState extends State<StorageLocationScreen> {
  String _location = 'internal';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.storageLocation)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Mode 1 (Personal Locker) only',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          RadioListTile<String>(
            title: Text('📱 ${l10n.internalStorage}'),
            subtitle: const Text('Default'),
            value: 'internal',
            groupValue: _location,
            onChanged: (v) => setState(() => _location = v!),
          ),
          RadioListTile<String>(
            title: Text('💾 ${l10n.sdCard}'),
            value: 'sd_card',
            groupValue: _location,
            onChanged: (v) => _showMigrationDialog(l10n),
          ),
        ],
      ),
    );
  }

  void _showMigrationDialog(AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Migrate Data?'),
        content: const Text(
          'This will move all Mode 1 data. Backup recommended before migration.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() => _location = 'sd_card');
              Navigator.pop(ctx);
            },
            child: Text(l10n.confirm),
          ),
        ],
      ),
    );
  }
}
