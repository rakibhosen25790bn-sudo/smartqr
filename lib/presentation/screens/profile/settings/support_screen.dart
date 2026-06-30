import 'package:flutter/material.dart';

import '../../../core/localization/app_localizations.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.support)),
      body: ListView(
        children: [
          _SupportTile(
            icon: Icons.help_outline,
            title: l10n.helpCenter,
            subtitle: 'FAQ & Guides',
            onTap: () => _showStaticPage(context, l10n.helpCenter, 'FAQ content here'),
          ),
          _SupportTile(
            icon: Icons.bug_report,
            title: l10n.reportProblem,
            subtitle: 'Bug reports with screenshot',
            onTap: () => _showReportForm(context, l10n),
          ),
          _SupportTile(
            icon: Icons.lightbulb_outline,
            title: l10n.featureRequest,
            onTap: () => _showReportForm(context, l10n, isFeature: true),
          ),
          _SupportTile(
            icon: Icons.email_outlined,
            title: l10n.contactSupport,
            subtitle: 'support@smartqr.app',
            onTap: () {},
          ),
          _SupportTile(
            icon: Icons.menu_book,
            title: l10n.appGuide,
            onTap: () => _showStaticPage(context, l10n.appGuide, 'Mode 1, 2, 3 usage guide'),
          ),
        ],
      ),
    );
  }

  void _showStaticPage(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(child: Text(content)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK')),
        ],
      ),
    );
  }

  void _showReportForm(BuildContext context, AppLocalizations l10n,
      {bool isFeature = false}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              isFeature ? l10n.featureRequest : l10n.reportProblem,
              style: Theme.of(ctx).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(labelText: 'Description'),
              maxLines: 4,
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.attach_file),
              label: const Text('Attach Screenshot'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: () => Navigator.pop(ctx), child: const Text('Submit')),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _SupportTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _SupportTile({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle!) : null,
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
