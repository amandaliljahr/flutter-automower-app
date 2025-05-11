import 'package:flutter/material.dart';
import '../widgets/bottom_nav_widget.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _onNavTapped(BuildContext context, int index) {
    const routes = ['/home', '/status', '/settings'];
    if (index != 2) {
      Navigator.pushReplacementNamed(context, routes[index]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('Settings'),
        centerTitle: true,
        automaticallyImplyLeading: false,  // Ta bort back-knappen
      ),
      body: const Center(child: Text('Settings Screen')),
      bottomNavigationBar: BottomNavWidget(
        currentIndex: 2,
        onTap: (index) => _onNavTapped(context, index),
      ),
    );
  }
}
