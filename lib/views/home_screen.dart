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

  void _onNavTapped(BuildContext context, int index) {
    const routes = ['/home', '/status', '/settings'];
    if (index != 0) {
      Navigator.pushReplacementNamed(context, routes[index]);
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
            const SizedBox(height: 12),

            StatusCardWidget(statusNotifier: mowerStatus),
            const SizedBox(height: 12),

            CommandButtonWidget(
              onForward: () {
                print('Forward');
                mowerStatus.value = 'Mowing';
              },
              onBackward: () {
                print('Backward');
                mowerStatus.value = 'Mowing';
              },
              onLeft: () {
                print('Left');
                mowerStatus.value = 'Mowing';
              },
              onRight: () {
                print('Right');
                mowerStatus.value = 'Mowing';
              },
              onStop: () {
                print('Stop');
                mowerStatus.value = 'Stopped';
              },
            ),
            const SizedBox(height: 12),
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
