import 'package:flutter/material.dart';

class BottomNavWidget extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavWidget({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      backgroundColor: Colors.black,
      selectedItemColor: const Color.fromARGB(255, 219, 61, 30),
      unselectedItemColor: Colors.white,
      type: BottomNavigationBarType.fixed,
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.agriculture),
          label: 'Mower',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.route),
          label: 'Mower Path',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.article),
          label: 'Log',
        ),
      ],
    );
  }
}
