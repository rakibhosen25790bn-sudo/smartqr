import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/app_routes.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../providers/auth_provider.dart';
import '../../widgets/mode_card.dart';
import 'logout_dialog.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(authProvider).user;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.profile)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (user != null)
            ListTile(
              leading: CircleAvatar(
                backgroundImage: user.photoUrl != null
                    ? NetworkImage(user.photoUrl!)
                    : null,
                child: user.photoUrl == null
                    ? Text(user.displayName?.substring(0, 1).toUpperCase() ?? 'U')
                    : null,
              ),
              title: Text(user.displayName ?? user.email),
              subtitle: Text(
                user.isPremium ? l10n.premiumUser : l10n.freeUser,
              ),
            ),
          const Divider(),
          ModeCard(
            mode: 1,
            title: l10n.myAccount,
            subtitle: user?.email ?? '',
            icon: Icons.account_circle,
            onTap: () => Navigator.pushNamed(context, AppRoutes.myAccount),
          ),
          const SizedBox(height: 8),
          ModeCard(
            mode: 2,
            title: l10n.subscription,
            subtitle: user?.isPremium == true
                ? l10n.premiumPlan
                : l10n.freePlan,
            icon: Icons.card_membership,
            onTap: () => Navigator.pushNamed(context, AppRoutes.subscription),
          ),
          const SizedBox(height: 8),
          ModeCard(
            mode: 1,
            title: l10n.qrSave,
            subtitle: '${l10n.mode1} • ${l10n.mode2} • ${l10n.mode3}',
            icon: Icons.bookmark,
            onTap: () => Navigator.pushNamed(context, AppRoutes.qrSave),
          ),
          const SizedBox(height: 8),
          ModeCard(
            mode: 2,
            title: l10n.settings,
            subtitle: '${l10n.security} • ${l10n.language}',
            icon: Icons.settings,
            onTap: () => Navigator.pushNamed(context, AppRoutes.settings),
          ),
          const SizedBox(height: 24),
          ListTile(
            leading: Icon(Icons.logout, color: Theme.of(context).colorScheme.error),
            title: Text(l10n.logout, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            onTap: () => showLogoutDialog(context, ref),
          ),
        ],
      ),
    );
  }
}
