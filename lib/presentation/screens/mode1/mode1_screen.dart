import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/app_routes.dart';
import '../../../core/constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../providers/storage_provider.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/qr_card.dart';
import '../../../services/ads_service.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'text_link_editor_screen.dart';

class Mode1Screen extends ConsumerStatefulWidget {
  const Mode1Screen({super.key});

  @override
  ConsumerState<Mode1Screen> createState() => _Mode1ScreenState();
}

class _Mode1ScreenState extends ConsumerState<Mode1Screen> {
  BannerAd? _bannerAd;

  @override
  void initState() {
    super.initState();
    _bannerAd = AdsService.instance.createBannerAd(
      adUnitId: 'ca-app-pub-3940256099942544/6300978111',
    );
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  void _showAddMenu() {
    final l10n = AppLocalizations.of(context);
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.text_fields),
              title: Text(l10n.addText),
              onTap: () {
                Navigator.pop(ctx);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TextLinkEditorScreen(
                      editorType: EditorType.text,
                    ),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.link),
              title: Text(l10n.addLink),
              onTap: () {
                Navigator.pop(ctx);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TextLinkEditorScreen(
                      editorType: EditorType.link,
                    ),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo),
              title: Text(l10n.addPhoto),
              onTap: () {
                Navigator.pop(ctx);
                _pickFile('image');
              },
            ),
            ListTile(
              leading: const Icon(Icons.videocam),
              title: Text(l10n.addVideo),
              onTap: () {
                Navigator.pop(ctx);
                _pickFile('video');
              },
            ),
            ListTile(
              leading: const Icon(Icons.audiotrack),
              title: Text(l10n.addAudio),
              onTap: () {
                Navigator.pop(ctx);
                _pickFile('audio');
              },
            ),
            ListTile(
              leading: const Icon(Icons.description),
              title: Text(l10n.addDocument),
              onTap: () {
                Navigator.pop(ctx);
                _pickFile('document');
              },
            ),
            ListTile(
              leading: const Icon(Icons.insert_drive_file),
              title: Text(l10n.addFile),
              onTap: () {
                Navigator.pop(ctx);
                _pickFile('file');
              },
            ),
            ListTile(
              leading: const Icon(Icons.folder),
              title: Text(l10n.addFolder),
              onTap: () {
                Navigator.pop(ctx);
                _pickFile('folder');
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickFile(String type) async {
    // TODO: Implement file picker
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('File picker for $type - Coming soon')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final storageAsync = ref.watch(mode1StorageProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.mode1),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(child: ModeBadge(mode: AppConstants.mode1)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        children: [
          storageAsync.when(
            data: (quota) => StorageAnalysisCard(
              usagePercent: quota.usagePercent,
              usedFormatted: quota.formattedUsed,
              limitFormatted: quota.formattedLimit.isEmpty
                  ? 'Device'
                  : quota.formattedLimit,
            ),
            loading: () => const LinearProgressIndicator(),
            error: (_, __) => const SizedBox.shrink(),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ActionChip(
                label: Text(l10n.favorites),
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.favorites),
              ),
              ActionChip(
                label: Text(l10n.recent),
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.recent),
              ),
              ActionChip(
                label: Text(l10n.trash),
                onPressed: () => Navigator.pushNamed(context, AppRoutes.trash),
              ),
              ActionChip(
                label: Text(l10n.storageAnalysis),
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.storageAnalysis),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            l10n.mode1QrList,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          QrCard(
            data: '{"qr_id":"demo","owner_id":"local","mode":1}',
            title: 'Demo QR',
            subtitle: l10n.mode1,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddMenu,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: _bannerAd != null
          ? SizedBox(
              height: 50,
              child: AdWidget(ad: _bannerAd!),
            )
          : null,
    );
  }
}
