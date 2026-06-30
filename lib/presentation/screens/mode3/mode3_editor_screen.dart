import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/app_routes.dart';
import '../../../core/app_theme.dart';
import '../../../core/constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../data/models/qr_item_model.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/mode3_provider.dart';

class Mode3EditorScreen extends ConsumerStatefulWidget {
  const Mode3EditorScreen({
    super.key,
    this.existingItem,
  });

  final Map<String, dynamic>? existingItem;

  @override
  ConsumerState<Mode3EditorScreen> createState() => _Mode3EditorScreenState();
}

class _Mode3EditorScreenState extends ConsumerState<Mode3EditorScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  QrContentType _selectedType = QrContentType.text;
  bool _passwordProtected = false;
  final _passwordController = TextEditingController();
  DateTime? _expiryDate;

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
    _passwordController.dispose();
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
      await ref.read(mode3Provider.notifier).createBusinessQr(
            ownerId: user.id,
            title: _titleController.text.trim(),
            contentType: _selectedType,
            content: _contentController.text.trim(),
            description: _descriptionController.text.trim().isEmpty
                ? null
                : _descriptionController.text.trim(),
            passwordProtected: _passwordProtected,
            password: _passwordProtected ? _passwordController.text : null,
            expiryDate: _expiryDate,
          );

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

  Future<void> _selectExpiryDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 30)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => _expiryDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final mode3State = ref.watch(mode3Provider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Business QR'),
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
                          Icons.diamond_outlined,
                          size: 20,
                          color: AppTheme.mode3Color,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Mode 3 Premium Storage',
                          style: TextStyle(
                            color: AppTheme.mode3Color,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: mode3State.usagePercent,
                      backgroundColor: colorScheme.surface,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        mode3State.isStorageLimitReached
                            ? Colors.red
                            : AppTheme.mode3Color,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${(mode3State.usagePercent * 100).toStringAsFixed(0)}% Used',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text(
                      '${_formatBytes(mode3State.totalStorageUsed)} / ${_formatBytes(mode3State.storageLimit)}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    if (mode3State.isStorageLimitReached)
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
            DropdownButtonFormField<QrContentType>(
              value: _selectedType,
              decoration: InputDecoration(
                labelText: l10n.type,
              ),
              items: QrContentType.values.map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Text(type.name.toUpperCase()),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedType = value);
                }
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _contentController,
              decoration: InputDecoration(
                labelText: _selectedType == QrContentType.link
                    ? l10n.link
                    : l10n.text,
                hintText: _selectedType == QrContentType.link
                    ? 'https://example.com'
                    : 'Enter content...',
              ),
              maxLines: 5,
              keyboardType: _selectedType == QrContentType.link
                  ? TextInputType.url
                  : TextInputType.multiline,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Required';
                if (_selectedType == QrContentType.link) {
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
            // Advanced Options
            Card(
              color: colorScheme.surfaceContainerHighest,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Advanced Options',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 16),
                    SwitchListTile(
                      title: const Text('Password Protected'),
                      subtitle: const Text('Require password to access content'),
                      value: _passwordProtected,
                      onChanged: (value) {
                        setState(() => _passwordProtected = value);
                      },
                    ),
                    if (_passwordProtected) ...[
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _passwordController,
                        decoration: const InputDecoration(
                          labelText: 'Password',
                          hintText: 'Enter password...',
                        ),
                        obscureText: true,
                        validator: (v) {
                          if (_passwordProtected && (v == null || v.length < 4)) {
                            return 'Min 4 characters';
                          }
                          return null;
                        },
                      ),
                    ],
                    const SizedBox(height: 16),
                    ListTile(
                      title: const Text('Expiry Date'),
                      subtitle: Text(
                        _expiryDate == null
                            ? 'No expiry set'
                            : '${_expiryDate!.day}/${_expiryDate!.month}/${_expiryDate!.year}',
                      ),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: _selectExpiryDate,
                    ),
                  ],
                ),
              ),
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
                          Icons.diamond_outlined,
                          size: 20,
                          color: AppTheme.mode3Color,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Mode 3 Premium',
                          style: TextStyle(
                            color: AppTheme.mode3Color,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Advanced business QR with analytics, password protection, and custom expiry dates.',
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
