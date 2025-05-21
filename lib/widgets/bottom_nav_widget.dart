import 'package:flutter/material.dart';

// A bottom navigation bar with three tabs: Mower, Mower Path, and Log.
// `currentIndex` highlights the selected tab.
// `onTap` handles tab changes.
class BottomNavWidget extends StatelessWidget {
  final int currentIndex; // Index of the currently selected tab
  final Function(int) onTap; // Callback when a tab is tapped

  const BottomNavWidget({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex, // Highlights the active tab
      onTap: onTap, // Triggers tab change when user taps an item
      backgroundColor: Colors.black,
      selectedItemColor: const Color.fromARGB(255, 219, 61, 30), // Red-orange
      unselectedItemColor: Colors.white,
      type: BottomNavigationBarType.fixed, // Keeps all icons visible
      items: [
        // Tab 0: Mower
        BottomNavigationBarItem(
          icon: Icon(Icons.agriculture),
          label: 'Mower',
        ),
        // Tab 1: Mower Path
        BottomNavigationBarItem(
          icon: Icon(Icons.route),
          label: 'Mower Path',
        ),
        // Tab 2: Log
        BottomNavigationBarItem(
          icon: Icon(Icons.article),
          label: 'Log',
        ),
      ],
    );
  }
}
