import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/app_routes.dart';
import 'core/app_theme.dart';
import 'core/localization/app_localizations.dart';
import 'providers/app_providers.dart';
import 'providers/auth_provider.dart';
import 'services/ads_service.dart';
import 'services/connectivity_service.dart';
import 'services/encryption_service.dart';
import 'services/sync_service.dart';
import 'services/upload_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  try {
    await Firebase.initializeApp();
  } catch (_) {}

  await EncryptionService.instance.initialize();
  await ConnectivityService.instance.initialize();
  await UploadService.instance.initialize();
  await SyncService.instance.initialize();
  await AdsService.instance.initialize();

  runApp(
    const ProviderScope(
      child: SmartQrApp(),
    ),
  );
}

class SmartQrApp extends ConsumerStatefulWidget {
  const SmartQrApp({super.key});

  @override
  ConsumerState<SmartQrApp> createState() => _SmartQrAppState();
}

class _SmartQrAppState extends ConsumerState<SmartQrApp> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(authProvider.notifier).initialize());
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartQr',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
