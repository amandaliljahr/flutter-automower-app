import 'package:flutter/material.dart';
import '../widgets/bottom_nav_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _onNavTapped(BuildContext context, int index) {
    const routes = ['/home', '/status', '/settings'];
    if (index != 0) {
      Navigator.pushReplacementNamed(context, routes[index]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: const Center(child: Text('Home Screen')),
      bottomNavigationBar: BottomNavWidget(
        currentIndex: 0,
        onTap: (index) => _onNavTapped(context, index),
      ),
    );
  }
}
