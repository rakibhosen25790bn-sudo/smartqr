import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      height: 72,

      onDestinationSelected: onTap,

      destinations: const [
        NavigationDestination(
          icon: Icon(
            Icons.lock_outline,
          ),
          selectedIcon: Icon(
            Icons.lock,
          ),
          label: 'Mode 1',
        ),

        NavigationDestination(
          icon: Icon(
            Icons.cloud_outlined,
          ),
          selectedIcon: Icon(
            Icons.cloud,
          ),
          label: 'Mode 2',
        ),

        NavigationDestination(
          icon: Icon(
            Icons.workspace_premium_outlined,
          ),
          selectedIcon: Icon(
            Icons.workspace_premium,
          ),
          label: 'Mode 3',
        ),

        NavigationDestination(
          icon: Icon(
            Icons.person_outline,
          ),
          selectedIcon: Icon(
            Icons.person,
          ),
          label: 'Profile',
        ),

        NavigationDestination(
          icon: Icon(
            Icons.qr_code_scanner_outlined,
          ),
          selectedIcon: Icon(
            Icons.qr_code_scanner,
          ),
          label: 'Scan',
        ),
      ],
    );
  }
}