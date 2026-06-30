import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/app_routes.dart';
import '../../../core/constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/mode1_provider.dart';

enum EditorType { text, link }

class TextLinkEditorScreen extends ConsumerStatefulWidget {
  const TextLinkEditorScreen({
    super.key,
    this.editorType = EditorType.text,
    this.existingItem,
  });

  final EditorType editorType;
  final Map<String, dynamic>? existingItem;

  @override
  ConsumerState<TextLinkEditorScreen> createState() =>
      _TextLinkEditorScreenState();
}

class _TextLinkEditorScreenState extends ConsumerState<TextLinkEditorScreen> {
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
      if (widget.editorType == EditorType.text) {
        await ref.read(mode1Provider.notifier).createTextQr(
              ownerId: user.id,
              title: _titleController.text.trim(),
              content: _contentController.text.trim(),
              description: _descriptionController.text.trim().isEmpty
                  ? null
                  : _descriptionController.text.trim(),
            );
      } else {
        await ref.read(mode1Provider.notifier).createLinkQr(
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

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.editorType == EditorType.text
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
                labelText: widget.editorType == EditorType.text
                    ? l10n.text
                    : l10n.link,
                hintText: widget.editorType == EditorType.text
                    ? 'Enter your text...'
                    : 'https://example.com',
              ),
              maxLines: widget.editorType == EditorType.text ? 8 : 3,
              keyboardType: widget.editorType == EditorType.link
                  ? TextInputType.url
                  : TextInputType.multiline,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Required';
                if (widget.editorType == EditorType.link) {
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
                          color: colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Mode 1',
                          style: TextStyle(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.editorType == EditorType.text
                          ? 'Your text will be stored locally on your device. QR code will be generated for quick access.'
                          : 'Your link will be stored locally on your device. QR code will be generated for quick access.',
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
}
