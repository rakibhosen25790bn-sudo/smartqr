import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../data/models/qr_item_model.dart';
import '../../widgets/common_widgets.dart';

class QrDetailsScreen extends StatelessWidget {
  final dynamic args;

  const QrDetailsScreen({super.key, this.args});

  QrItemModel? get item =>
      args is QrItemModel ? args as QrItemModel : null;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final qrItem = item;

    if (qrItem == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.title)),
        body: const Center(child: Text('QR not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(qrItem.title),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(child: ModeBadge(mode: qrItem.mode)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(title: Text(l10n.title), subtitle: Text(qrItem.title)),
          ListTile(title: Text(l10n.type), subtitle: Text(qrItem.contentType.name)),
          ListTile(
            title: Text(l10n.createdDate),
            subtitle: Text(DateFormat.yMMMd().add_jm().format(qrItem.createdAt)),
          ),
          ListTile(
            title: Text(l10n.lastUpdated),
            subtitle: Text(DateFormat.yMMMd().add_jm().format(qrItem.updatedAt)),
          ),
          ListTile(title: Text(l10n.size), subtitle: Text('${qrItem.fileSize} bytes')),
          if (qrItem.syncStatus != SyncStatus.synced)
            ListTile(
              leading: SyncStatusBadge(status: qrItem.syncStatus),
              title: Text(qrItem.syncStatus.name),
            ),
        ],
      ),
    );
  }
}
