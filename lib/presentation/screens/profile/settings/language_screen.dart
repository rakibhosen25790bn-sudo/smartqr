import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/localization/app_localizations.dart';
import '../../../providers/app_providers.dart';

class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final currentLocale = ref.watch(localeProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.language)),
      body: ListView(
        children: [
          _LanguageTile(
            title: l10n.bangla,
            code: 'bn',
            isSelected: currentLocale.languageCode == 'bn',
            onTap: () =>
                ref.read(localeProvider.notifier).setLocale('bn'),
          ),
          _LanguageTile(
            title: l10n.english,
            code: 'en',
            isSelected: currentLocale.languageCode == 'en',
            onTap: () =>
                ref.read(localeProvider.notifier).setLocale('en'),
          ),
          _LanguageTile(
            title: l10n.hindi,
            code: 'hi',
            isSelected: currentLocale.languageCode == 'hi',
            onTap: () =>
                ref.read(localeProvider.notifier).setLocale('hi'),
          ),
          _LanguageTile(
            title: l10n.autoDetect,
            code: 'auto',
            isSelected: false,
            onTap: () =>
                ref.read(localeProvider.notifier).setLocale('auto'),
          ),
        ],
      ),
    );
  }
}

class _LanguageTile extends StatelessWidget {
  final String title;
  final String code;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageTile({
    required this.title,
    required this.code,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      trailing: isSelected
          ? Icon(Icons.check, color: Theme.of(context).colorScheme.primary)
          : null,
      onTap: onTap,
    );
  }
}
