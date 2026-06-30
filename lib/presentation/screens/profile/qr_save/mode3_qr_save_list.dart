import 'package:flutter/material.dart';

import '../../../../core/localization/app_localizations.dart';

class Mode3QrSaveListScreen extends StatelessWidget {
  const Mode3QrSaveListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('🟣 ${l10n.mode3QrList}'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.sort), onPressed: () {}),
        ],
      ),
      body: Center(child: Text(l10n.mode3QrList)),
    );
  }
}
