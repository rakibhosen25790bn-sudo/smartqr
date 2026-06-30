import 'package:flutter/material.dart';

import '../../../core/localization/app_localizations.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.favorites)),
      body: Center(child: Text(l10n.favorites)),
    );
  }
}
