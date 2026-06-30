import 'dart:io';

import 'package:flutter/material.dart';

import '../../../core/localization/app_localizations.dart';

class FileViewerScreen extends StatelessWidget {
  final dynamic args;

  const FileViewerScreen({super.key, this.args});

  String? get filePath {
    if (args is String) return args as String;
    if (args is Map) return args['path'] as String?;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final path = filePath;

    if (path == null || !File(path).existsSync()) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.view)),
        body: const Center(child: Text('File not found')),
      );
    }

    final ext = path.split('.').last.toLowerCase();
    final isImage = ['jpg', 'jpeg', 'png', 'webp', 'gif'].contains(ext);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.view)),
      body: isImage
          ? InteractiveViewer(
              child: Center(child: Image.file(File(path))),
            )
          : Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.insert_drive_file, size: 64),
                  const SizedBox(height: 16),
                  Text(path.split(Platform.pathSeparator).last),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text(l10n.open),
                  ),
                ],
              ),
            ),
    );
  }
}
