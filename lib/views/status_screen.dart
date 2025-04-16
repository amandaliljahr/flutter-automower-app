import 'package:flutter/material.dart';
import '../widgets/bottom_nav_widget.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  void _onNavTapped(BuildContext context, int index) {
    const routes = ['/home', '/status', '/settings'];
    if (index != 1) {
      Navigator.pushReplacementNamed(context, routes[index]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Status')),
      body: const Center(child: Text('Status Screen')),
      bottomNavigationBar: BottomNavWidget(
        currentIndex: 1,
        onTap: (index) => _onNavTapped(context, index),
      ),
    );
  }
}
