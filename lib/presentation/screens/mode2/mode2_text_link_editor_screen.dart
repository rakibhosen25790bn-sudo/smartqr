import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/app_routes.dart';
import '../../../core/constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/mode2_provider.dart';

enum Mode2EditorType { text, link }

class Mode2TextLinkEditorScreen extends ConsumerStatefulWidget {
  const Mode2TextLinkEditorScreen({
    super.key,
    this.editorType = Mode2EditorType.text,
    this.existingItem,
  });

  final Mode2EditorType editorType;
  final Map<String, dynamic>? existingItem;

  @override
  ConsumerState<Mode2TextLinkEditorScreen> createState() =>
      _Mode2TextLinkEditorScreenState();
}

class _Mode2TextLinkEditorScreenState
    extends ConsumerState<Mode2TextLinkEditorScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.existingItem != null) {
      _titleController.text = widget.existingItem!['title'] ?? '';
      _contentController.text = widget.existingItem!['content'] ?? '';
      _descriptionController.text = widget.existingItem!['description'] ?? '';
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final user = ref.read(authProvider).user;
    if (user == null) {
      setState(() => _isLoading = false);
      return;
    }

    try {
      if (widget.editorType == Mode2EditorType.text) {
        await ref.read(mode2Provider.notifier).createTextQr(
              ownerId: user.id,
              title: _titleController.text.trim(),
              content: _contentController.text.trim(),
              description: _descriptionController.text.trim().isEmpty
                  ? null
                  : _descriptionController.text.trim(),
            );
      } else {
        await ref.read(mode2Provider.notifier).createLinkQr(
              ownerId: user.id,
              title: _titleController.text.trim(),
              url: _contentController.text.trim(),
              description: _descriptionController.text.trim().isEmpty
                  ? null
                  : _descriptionController.text.trim(),
            );
      }

      if (mounted) {
        Navigator.pop(context, true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).save)),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final mode2State = ref.watch(mode2Provider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.editorType == Mode2EditorType.text
              ? l10n.addText
              : l10n.addLink,
        ),
        actions: [
          TextButton(
            onPressed: _isLoading ? null : _save,
            child: _isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.save),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          children: [
            // Storage Analysis Card
            Card(
              color: colorScheme.surfaceContainerHighest,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.cloud_outlined,
                          size: 20,
                          color: AppTheme.mode2Color,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Mode 2 Cloud Storage',
                          style: TextStyle(
                            color: AppTheme.mode2Color,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: mode2State.usagePercent,
                      backgroundColor: colorScheme.surface,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        mode2State.isStorageLimitReached
                            ? Colors.red
                            : AppTheme.mode2Color,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${(mode2State.usagePercent * 100).toStringAsFixed(0)}% Used',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text(
                      '${_formatBytes(mode2State.totalStorageUsed)} / ${_formatBytes(mode2State.storageLimit)}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    if (mode2State.isStorageLimitReached)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          l10n.storageLimitReached,
                          style: TextStyle(
                            color: colorScheme.error,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: l10n.title,
                hintText: 'Enter title...',
              ),
              validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _contentController,
              decoration: InputDecoration(
                labelText: widget.editorType == Mode2EditorType.text
                    ? l10n.text
                    : l10n.link,
                hintText: widget.editorType == Mode2EditorType.text
                    ? 'Enter your text...'
                    : 'https://example.com',
              ),
              maxLines: widget.editorType == Mode2EditorType.text ? 8 : 3,
              keyboardType: widget.editorType == Mode2EditorType.link
                  ? TextInputType.url
                  : TextInputType.multiline,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Required';
                if (widget.editorType == Mode2EditorType.link) {
                  final urlPattern = RegExp(
                    r'^https?:\/\/([\w-]+\.)+[\w-]+(/[\w- ./?%&=]*)?$',
                  );
                  if (!urlPattern.hasMatch(v.trim())) {
                    return 'Enter valid URL';
                  }
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: InputDecoration(
                labelText: l10n.aboutMe,
                hintText: 'Add description (optional)...',
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            Card(
              color: colorScheme.surfaceContainerHighest,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 20,
                          color: AppTheme.mode2Color,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Mode 2',
                          style: TextStyle(
                            color: AppTheme.mode2Color,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.editorType == Mode2EditorType.text
                          ? 'Your text will be stored in the cloud. QR code will be globally accessible. You can update content anytime without changing the QR.'
                          : 'Your link will be stored in the cloud. QR code will be globally accessible. You can update the link anytime without changing the QR.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }
}
