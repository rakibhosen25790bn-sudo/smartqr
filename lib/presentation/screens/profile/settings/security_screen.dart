import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/localization/app_localizations.dart';
import '../../../services/biometric_service.dart';

class SecurityScreen extends ConsumerStatefulWidget {
  const SecurityScreen({super.key});

  @override
  ConsumerState<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends ConsumerState<SecurityScreen> {
  bool _appLockEnabled = false;
  bool _biometricEnabled = false;
  int _autoLockSeconds = 30;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.security)),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.lock),
            title: Text(l10n.changePassword),
            trailing: const Icon(Icons.chevron_right),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.fingerprint),
            title: Text(l10n.biometricLock),
            subtitle: const Text('Fingerprint / Face Unlock'),
            value: _biometricEnabled,
            onChanged: (v) async {
              if (v) {
                final ok = await BiometricService.instance.authenticate();
                if (ok) setState(() => _biometricEnabled = true);
              } else {
                setState(() => _biometricEnabled = false);
              }
            },
          ),
          SwitchListTile(
            secondary: const Icon(Icons.pin),
            title: Text(l10n.appLock),
            value: _appLockEnabled,
            onChanged: (v) => setState(() => _appLockEnabled = v),
          ),
          ListTile(
            leading: const Icon(Icons.timer),
            title: Text(l10n.autoLockTimer),
            subtitle: Text('$_autoLockSeconds seconds'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showAutoLockPicker(l10n),
          ),
        ],
      ),
    );
  }

  void _showAutoLockPicker(AppLocalizations l10n) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [30, 60, 120, 300, 600]
              .map(
                (s) => ListTile(
                  title: Text('$s seconds'),
                  onTap: () {
                    setState(() => _autoLockSeconds = s);
                    Navigator.pop(ctx);
                  },
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
