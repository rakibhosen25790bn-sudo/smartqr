import 'package:flutter/material.dart';

enum AppMode {
  mode1,
  mode2,
  mode3,
}

class ModeBadge extends StatelessWidget {
  final AppMode mode;
  final bool isPremium;

  const ModeBadge({
    super.key,
    required this.mode,
    this.isPremium = false,
  });

  @override
  Widget build(BuildContext context) {
    Color color;
    IconData icon;
    String text;

    switch (mode) {
      case AppMode.mode1:
        color = Colors.green;
        icon = Icons.lock;
        text = 'Mode 1';
        break;

      case AppMode.mode2:
        color = Colors.blue;
        icon = Icons.cloud;
        text = 'Mode 2';
        break;

      case AppMode.mode3:
        color = Colors.purple;
        icon = Icons.workspace_premium;
        text = 'Mode 3';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color,
          width: 1.2,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: color,
          ),

          const SizedBox(width: 6),

          Text(
            text,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),

          if (mode == AppMode.mode3) ...[
            const SizedBox(width: 6),

            Icon(
              isPremium
                  ? Icons.verified
                  : Icons.lock_outline,
              size: 15,
              color: color,
            ),
          ],
        ],
      ),
    );
  }
}