import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:g1_ims_app/services/bluetooth/controllers/send_data.dart';
import 'package:g1_ims_app/views/home_screen.dart';

// This screen is for connecting and disconnecting to a chosen device

class ConnectScreen extends StatefulWidget {
  final BluetoothDevice device;

  const ConnectScreen({Key? key, required this.device}): super(key: key);

  @override
  State<ConnectScreen> createState() => _ConnectScreenState();
}

class _ConnectScreenState extends State<ConnectScreen> {
  bool isConnected = false;
  List<BluetoothService> services= [];

  @override
  void initState() {
    super.initState();
  }
  
// Connects to device
  Future<void> _connectToDevice() async {
    final bleService = BLEService();

    try {
      await bleService.connectToDevice(widget.device);

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => HomeScreen(bleService: bleService)
          ),
        );
      }
    }  catch (e) {
      print("Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to connect: $e')),
      );
    }
  }

  // Disconnects to device
  Future<void> _disconnectToDevice() async {
    await widget.device.disconnect();
    setState(() {
      isConnected = false;
      services.clear();
    });
  }

// UI for connect and disconnect screen
  @override
  Widget build(BuildContext context) {

    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            height: 180,
            width: double.infinity,
            color: Colors.blue,
            child: const Center(
              child: Text("Bluetooth App",
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          Card(
            elevation: 2,
            margin: EdgeInsets.symmetric(horizontal: 20),
            child: ListTile(
              title: Text("Device name: ${widget.device.platformName}"),
              subtitle: Text("Device ID: ${widget.device.remoteId}"),
            ),
          ),
          const SizedBox(height: 20),

          ElevatedButton(key: isConnected ? Key('disconnect_button') : Key('connect_button'),
          onPressed: isConnected ? _disconnectToDevice : _connectToDevice,
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: isConnected ? Colors.red : Colors.blue,
            minimumSize: const Size(350, 55),
          ),
          child: Text(isConnected ? "Disconnect" : "Connect"),
        )
      ]),
    );
  }
}