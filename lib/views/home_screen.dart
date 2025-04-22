import 'package:flutter/material.dart';
import '../widgets/bottom_nav_widget.dart';
import '../widgets/command_button_widget.dart';
import '../widgets/connection_status_widget.dart';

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
      appBar: AppBar(
          title: const Text('Mower Control Panel'),
          centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const ConnectionStatusWidget(isConnected: false), // mock: true = ansluten
            const SizedBox(height: 12),

            // TODO: add status_card_widget (shows actual status like driving, stopped, collision)
            const SizedBox(height: 12),

            CommandButtonWidget(
              onForward: () => print('Forward'),
              onBackward: () => print('Backward'),
              onLeft: () => print('Left'),
              onRight: () => print('Right'),
              onStop: () => print('Stop'),
            ),
            const SizedBox(height: 12),
          ],
        )
      ),
      bottomNavigationBar: BottomNavWidget(
        currentIndex: 0,
        onTap: (index) => _onNavTapped(context, index),
      ),
    );
  }
}
