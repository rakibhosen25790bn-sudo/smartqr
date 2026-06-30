import 'package:flutter/material.dart';

import '../../../core/localization/app_localizations.dart';

class TrashScreen extends StatelessWidget {
  const TrashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.trash)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.delete_outline, size: 64, color: Theme.of(context).colorScheme.outline),
            const SizedBox(height: 16),
            Text(l10n.trash),
            const SizedBox(height: 8),
            Text(l10n.restore, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
