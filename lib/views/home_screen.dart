import 'package:flutter/material.dart';
import '../widgets/bottom_nav_widget.dart';
import '../widgets/command_button_widget.dart';
import '../widgets/connection_status_widget.dart';
import '../widgets/status_card_widget.dart';
import '../widgets/battery_status_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ValueNotifier<String> mowerStatus = ValueNotifier<String>('Stopped');
  static const double spacing = 12.0;

  void _updateMowerStatus(String status) {
    mowerStatus.value = status;
  }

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
        backgroundColor: Colors.black,
        title: const Text('Mower Control Panel'),
        centerTitle: true,
        automaticallyImplyLeading: false,  // Ta bort back-knappen
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const ConnectionStatusWidget(isConnected: false),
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
            BatteryStatusWidget(
              batteryLevel: 28,
              isCharging: false,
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
