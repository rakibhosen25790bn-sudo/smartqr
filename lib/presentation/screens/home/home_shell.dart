import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/app_routes.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../providers/app_providers.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/subscription_provider.dart';
import '../mode1/mode1_screen.dart';
import '../mode2/mode2_screen.dart';
import '../mode3/mode3_screen.dart';
import '../profile/profile_screen.dart';
import '../scanner/qr_scanner_screen.dart';
import '../../widgets/common_widgets.dart';

class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  bool _showOfflineBanner = false;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    if (!authState.isAuthenticated) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final l10n = AppLocalizations.of(context);
    final currentIndex = ref.watch(bottomNavIndexProvider);
    final isOnline = ref.watch(isOnlineProvider);
    final canAccessMode3 = ref.watch(canAccessMode3Provider);

    final screens = [
      const Mode1Screen(),
      const Mode2Screen(),
      canAccessMode3 ? const Mode3Screen() : const Mode3Screen(),
      const ProfileScreen(),
      const QrScannerScreen(),
    ];

    return Scaffold(
      body: Column(
        children: [
          if (!isOnline || _showOfflineBanner)
            OfflineBanner(
              isOnline: isOnline,
              onDismiss: () => setState(() => _showOfflineBanner = false),
            ),
          Expanded(child: screens[currentIndex]),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          if (index == 2 && !canAccessMode3) {
            Navigator.pushNamed(context, AppRoutes.subscription);
            return;
          }
          ref.read(bottomNavIndexProvider.notifier).state = index;
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.lock_outline),
            label: l10n.mode1,
          ),
          NavigationDestination(
            icon: const Icon(Icons.cloud_outlined),
            label: l10n.mode2,
          ),
          NavigationDestination(
            icon: Icon(
              canAccessMode3 ? Icons.diamond_outlined : Icons.lock,
            ),
            label: l10n.mode3,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            label: l10n.profile,
          ),
          NavigationDestination(
            icon: const Icon(Icons.qr_code_scanner),
            label: l10n.qrScanner,
          ),
        ],
      ),
    );
  }
}
