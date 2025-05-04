import 'package:flutter/material.dart';
import '../widgets/bottom_nav_widget.dart';
import '../widgets/command_button_widget.dart';
import '../widgets/connection_status_widget.dart';
import '../widgets/status_card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ValueNotifier<String> mowerStatus = ValueNotifier<String>('Stopped');

  // Define a constant for spacing
  static const double spacing = 12.0;

  // Helper function to update mower status
  void _updateMowerStatus(String status) {
    mowerStatus.value = status;
  }

  void _onNavTapped(BuildContext context, int index) {
    const routes = ['/home', '/status', '/settings'];
    if (index != 0) {
      // Use pushNamed to allow navigation back
      Navigator.pushNamed(context, routes[index]);
    }
  }

  @override
  void dispose() {
    mowerStatus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white12,
        title: const Text('Mower Control Panel'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const ConnectionStatusWidget(isConnected: false), // mock: true = ansluten
            const SizedBox(height: spacing),

            StatusCardWidget(statusNotifier: mowerStatus),
            const SizedBox(height: spacing),

            CommandButtonWidget(
              onForward: () {
                print('Forward');
                _updateMowerStatus('Mowing');
              },
              onBackward: () {
                print('Backward');
                _updateMowerStatus('Mowing');
              },
              onLeft: () {
                print('Left');
                _updateMowerStatus('Mowing');
              },
              onRight: () {
                print('Right');
                _updateMowerStatus('Mowing');
              },
              onStop: () {
                print('Stop');
                _updateMowerStatus('Stopped');
              },
            ),
            const SizedBox(height: spacing),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavWidget(
        currentIndex: 0,
        onTap: (index) => _onNavTapped(context, index),
      ),
    );
  }
}
