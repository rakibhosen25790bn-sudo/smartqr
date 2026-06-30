import 'package:flutter/material.dart';

class StorageCard extends StatelessWidget {
  final String title;
  final String usedStorage;
  final String totalStorage;
  final int fileCount;
  final int qrCount;
  final Color color;
  final IconData icon;

  const StorageCard({
    super.key,
    required this.title,
    required this.usedStorage,
    required this.totalStorage,
    required this.fileCount,
    required this.qrCount,
    required this.color,
    required this.icon,
  });

  double _calculateProgress() {
    final used = double.tryParse(
          usedStorage.replaceAll(RegExp(r'[^0-9.]'), ''),
        ) ??
        0;

    final total = double.tryParse(
          totalStorage.replaceAll(RegExp(r'[^0-9.]'), ''),
        ) ??
        1;

    return (used / total).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final progress = _calculateProgress();

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor:
                      color.withOpacity(0.15),
                  child: Icon(
                    icon,
                    color: color,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              borderRadius:
                  BorderRadius.circular(8),
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  usedStorage,
                  style: const TextStyle(
                    fontWeight:
                        FontWeight.w600,
                  ),
                ),
                Text(
                  totalStorage,
                  style: const TextStyle(
                    fontWeight:
                        FontWeight.w600,
                  ),
                ),
              ],
            ),

            const Divider(height: 30),

            Row(
              children: [
                Expanded(
                  child: _InfoItem(
                    icon: Icons.folder,
                    label: 'Files',
                    value:
                        fileCount.toString(),
                  ),
                ),
                Expanded(
                  child: _InfoItem(
                    icon: Icons.qr_code,
                    label: 'QRs',
                    value:
                        qrCount.toString(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon),

        const SizedBox(height: 6),

        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight:
                FontWeight.bold,
          ),
        ),

        Text(label),
      ],
    );
  }
}