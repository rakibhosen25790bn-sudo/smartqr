import 'package:flutter/material.dart';

import '../../../core/localization/app_localizations.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.termsConditions)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('📌 Introduction', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('By using this app, you agree to these terms. The app is for QR creation, storage and sharing.'),
            SizedBox(height: 16),
            Text('👤 User Responsibility', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('• Provide accurate information\n• Do not misuse the app\n• Secure your account and data'),
            SizedBox(height: 16),
            Text('📦 App Usage', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('• QR creation and storage allowed\n• Personal and business use allowed\n• Illegal use prohibited'),
            SizedBox(height: 16),
            Text('💎 Subscription', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Free and Premium plans available. Refunds per policy.'),
            SizedBox(height: 16),
            Text('☁️ Data & Storage', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('🟢 Mode 1 → Local Encrypted\n🔵 Mode 2 → Cloud Sync\n🟣 Mode 3 → Premium Cloud'),
            SizedBox(height: 16),
            Text('🔐 Security', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Account security is user responsibility. Strong passwords recommended.'),
            SizedBox(height: 16),
            Text('🚫 Prohibited', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Hacking, spam QR, system abuse strictly prohibited.'),
          ],
        ),
      ),
    );
  }
}
