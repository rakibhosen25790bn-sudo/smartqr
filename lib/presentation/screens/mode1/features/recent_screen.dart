import 'package:flutter/material.dart';

import '../../../core/localization/app_localizations.dart';

class RecentScreen extends StatelessWidget {
  const RecentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.recent)),
      body: Center(child: Text(l10n.recent)),
    );
  }
}
