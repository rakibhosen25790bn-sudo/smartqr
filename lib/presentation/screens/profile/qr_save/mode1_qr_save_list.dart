import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../services/sync_service.dart';
import '../../../widgets/qr_card.dart';

class Mode1QrSaveListScreen extends ConsumerWidget {
  const Mode1QrSaveListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final items = SyncService.instance.getLocalQrItemsByMode(AppConstants.mode1);

    return Scaffold(
      appBar: AppBar(
        title: Text('🟢 ${l10n.mode1QrList}'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.sort), onPressed: () {}),
          IconButton(icon: const Icon(Icons.filter_list), onPressed: () {}),
        ],
      ),
      body: items.isEmpty
          ? Center(child: Text(l10n.mode1QrList))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              itemBuilder: (ctx, i) {
                final item = items[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: QrCard(
                    data: item.qrData,
                    title: item.title,
                    subtitle: item.contentType.name,
                  ),
                );
              },
            ),
    );
  }
}
