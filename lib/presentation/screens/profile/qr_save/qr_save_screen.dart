import 'package:flutter/material.dart';

import '../../../core/app_routes.dart';
import '../../../core/localization/app_localizations.dart';
import '../../widgets/mode_card.dart';

class QrSaveScreen extends StatelessWidget {
  const QrSaveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.qrSave)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('📊 Summary',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text('${l10n.totalQrSaved}: 0'),
                  Text('Mode 1: 0 • Mode 2: 0 • Mode 3: 0'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ModeCard(
            mode: 1,
            title: '🟢 ${l10n.mode1QrList}',
            subtitle: l10n.mode1,
            icon: Icons.list,
            onTap: () => Navigator.pushNamed(context, AppRoutes.mode1QrSaveList),
          ),
          const SizedBox(height: 8),
          ModeCard(
            mode: 2,
            title: '🔵 ${l10n.mode2QrList}',
            subtitle: l10n.mode2,
            icon: Icons.cloud,
            onTap: () => Navigator.pushNamed(context, AppRoutes.mode2QrSaveList),
          ),
          const SizedBox(height: 8),
          ModeCard(
            mode: 3,
            title: '🟣 ${l10n.mode3QrList}',
            subtitle: l10n.mode3,
            icon: Icons.diamond,
            onTap: () => Navigator.pushNamed(context, AppRoutes.mode3QrSaveList),
          ),
        ],
      ),
    );
  }
}
