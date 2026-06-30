import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../core/constants.dart';

class QrCard extends StatelessWidget {
  final String data;
  final String title;
  final String? subtitle;
  final double size;
  final VoidCallback? onSave;
  final VoidCallback? onShare;
  final VoidCallback? onTap;

  const QrCard({
    super.key,
    required this.data,
    required this.title,
    this.subtitle,
    this.size = 220,
    this.onSave,
    this.onShare,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: colorScheme.outline.withValues(alpha: 0.3),
                  ),
                ),
                child: QrImageView(data: data, size: size),
              ),
              if (onSave != null || onShare != null) ...[
                const SizedBox(height: 16),
                Row(
                  children: [
                    if (onSave != null)
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: onSave,
                          icon: const Icon(Icons.download),
                          label: const Text('Save QR'),
                        ),
                      ),
                    if (onSave != null && onShare != null)
                      const SizedBox(width: 12),
                    if (onShare != null)
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: onShare,
                          icon: const Icon(Icons.share),
                          label: const Text('Share'),
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
