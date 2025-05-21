import 'package:flutter/material.dart';
import 'package:g1_ims_app/services/bluetooth/controllers/send_data.dart';
import '../widgets/bottom_nav_widget.dart';
import '../widgets/command_button_widget.dart';
import '../widgets/connection_status_widget.dart';
import '../widgets/status_card_widget.dart';
import '../widgets/battery_status_widget.dart';
import '../widgets/auto_mode_buttons_widget.dart';

// Main screen to control the mower manually or in auto mode.
class HomeScreen extends StatefulWidget {
  // BLEService is optional; used to send commands over Bluetooth.
  final BLEService? bleService;

  const HomeScreen({super.key, this.bleService});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Notifier to track the current mower status (e.g., Stopped, Mowing)
  final ValueNotifier<String> mowerStatus = ValueNotifier<String>('Stopped');
  static const double spacing = 12.0;

  // Sends a command string to the mower via Bluetooth.
  // Uses the BLEService passed to the screen.
  Future<void> _sendCommand(String command) async {
    try {
      await widget.bleService?.sendData(command);
      print('Command sent: $command');
    } catch (e) {
      print('Failed to send command: $e');
    }
  }

  // Updates the mower status notifier with new status text.
  void _updateMowerStatus(String status) {
    mowerStatus.value = status;
  }

  // Handles bottom navigation taps and navigates to the appropriate screen.
  void _onNavTapped(BuildContext context, int index) {
    const routes = ['/home', '/path', '/log'];
    if (index != 0) {  // Only navigate if not already on Home screen
      Navigator.pushReplacementNamed(context, routes[index]);
    }
  }

  @override
  void dispose() {
    mowerStatus.dispose();  // Dispose notifier to avoid memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('Mower Control Panel'),
        centerTitle: true,
        automaticallyImplyLeading: false, // No back button on this main screen
      ),

      // Scrollable area containing all controls and status widgets
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Shows Bluetooth connection status (currently hardcoded as disconnected)
            const ConnectionStatusWidget(isConnected: false),
            const SizedBox(height: spacing),

            // Displays current mower status text using ValueNotifier
            StatusCardWidget(statusNotifier: mowerStatus),
            const SizedBox(height: spacing),

            // Manual directional controls: forward, backward, left, right, stop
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

            // Buttons to start or stop automatic mode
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

            // Battery status indicator with level and charging status
            BatteryStatusWidget(
              batteryLevel: 28, // Example static battery level
              isCharging: false,
            ),
            const SizedBox(height: spacing),

            // Button to navigate to Bluetooth connection screen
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

      // Bottom navigation bar for switching between Home, Path, and Log screens
      bottomNavigationBar: BottomNavWidget(
        currentIndex: 0,
        onTap: (index) => _onNavTapped(context, index),
      ),
    );
  }
}
