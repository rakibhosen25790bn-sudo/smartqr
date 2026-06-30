import 'package:flutter/material.dart';

import '../../../core/localization/app_localizations.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.privacyPolicy)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'SmartQr respects your privacy. We do not sell or unnecessarily share your personal information.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text('🔹 What we collect', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('• Data you store in the app (notes, QR, links, files)\n'
                '• Email and User ID when using Firebase\n'
                '• Device info (model, OS, crash logs)'),
            SizedBox(height: 16),
            Text('🔹 Data usage', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('• Running app features\n• QR creation and scanning\n'
                '• Data sync and backup\n• App improvement'),
            SizedBox(height: 16),
            Text('🔹 Local data (Mode 1)', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('All data stays on your device only. Nothing uploaded to server.'),
            SizedBox(height: 16),
            Text('🔹 Online data (Mode 2/3)', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Data may be stored in Firebase. Sync works when internet is available.'),
            SizedBox(height: 16),
            Text('🔹 Your rights', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('You can delete data and delete your account.'),
          ],
        ),
      ),
    );
  }
}
