import 'package:flutter/material.dart';
import 'package:g1_ims_app/services/bluetooth/controllers/send_data.dart';
import '../widgets/bottom_nav_widget.dart';
import '../widgets/command_button_widget.dart';
import '../widgets/connection_status_widget.dart';
import '../widgets/status_card_widget.dart';
import '../widgets/battery_status_widget.dart';
import '../widgets/auto_mode_buttons_widget.dart';

class HomeScreen extends StatefulWidget {
  final BLEService? bleService;

  const HomeScreen({super.key, this.bleService});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ValueNotifier<String> mowerStatus = ValueNotifier<String>('Stopped');
  static const double spacing = 12.0;

  Future<void> _sendCommand(String command) async {
    try {
      await widget.bleService?.sendData(command);
      print('Command sent: $command');
    } catch (e) {
      print('Failed to send command: $e');
    }
  }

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
        automaticallyImplyLeading: false,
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
                _sendCommand("forward:80");
                _updateMowerStatus('Mowing');
              },
              onBackward: () {
                print('Backward');
                _sendCommand("backward:80");
                _updateMowerStatus('Mowing');
              },
              onLeft: () {
                print('Left');
                _sendCommand("left:50");
                _updateMowerStatus('Mowing');
              },
              onRight: () {
                print('Right');
                _sendCommand("right:50");
                _updateMowerStatus('Mowing');
              },
              onStop: () {
                print('Stop');
                _sendCommand("stop");
                _updateMowerStatus('Stopped');
              },
            ),

            AutoModeButtonsWidget(
              onStartAuto: () {
                _sendCommand("auto:start");
                _updateMowerStatus('Auto Mode Started');
              },
              onStopAuto: () {
                _sendCommand("auto:stop");
                _updateMowerStatus('Auto Mode Stopped');
              },
            ),

            BatteryStatusWidget(
              batteryLevel: 28,
              isCharging: false,
            ),
            const SizedBox(height: spacing),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/bluetooth');
              },
              icon: const Icon(Icons.bluetooth),
              label: const Text("Connect to Bluetooth"),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(200, 50),
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
              ),
            ),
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
