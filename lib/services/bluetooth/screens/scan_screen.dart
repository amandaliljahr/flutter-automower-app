import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:get/get.dart';
import 'package:g1_ims_app/services/bluetooth/controllers/bluetooth_controller.dart';
import 'package:g1_ims_app/services/bluetooth/screens/bluetooth_off_screen.dart';
import 'package:g1_ims_app/services/bluetooth/screens/connect_screen.dart';

// Screen for scanning for devices

class ScanScreen extends StatefulWidget {
  const ScanScreen({Key? key}) : super(key: key);

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  BluetoothAdapterState _adapterState = BluetoothAdapterState.unknown;
  late StreamSubscription<BluetoothAdapterState> _adapterStateSubscription;

  @override
  void initState() {
    super.initState();

    _adapterStateSubscription = FlutterBluePlus.adapterState.listen((state) {
      if (mounted) {
        setState(() {
          _adapterState = state;
        });
      }
    });

    // Preloads initial adapter state
    FlutterBluePlus.adapterState.first.then((state) {
      if (mounted) {
        setState(() {
          _adapterState = state;
        });
      }
    });
  }

  @override
  void dispose() {
    _adapterStateSubscription.cancel();
    super.dispose();
  }

// UI for scanning
  @override
  Widget build(BuildContext context) {
    if (_adapterState != BluetoothAdapterState.on) {
      return BluetoothOffScreen(adapterState: _adapterState);
    }
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(""),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: GetBuilder<BluetoothController>(
        init: BluetoothController(),
        builder: (controller) {
          return SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: kToolbarHeight + 20),
                Container(
                  height: 160,
                  width: double.infinity,
                  color: Colors.blue,
                  child: const Center(
                    child: Text(
                      "Bluetooth Connect",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                Center(
                  child: ElevatedButton(
                    key: const Key('scan_button'),
                    onPressed: () => controller.scanDevices(),
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.blue,
                      minimumSize: const Size(350, 55),
                    ),
                    child: Obx(() {
                      return controller.isScanning.value
                          ? const Text("Scanning..")
                          : const Text("Scan");
                    }),
                  ),
                ),
                const SizedBox(height: 20),

                StreamBuilder<List<ScanResult>>(
                  stream: controller.scanResults,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: Column(
                          children: [
                            CircularProgressIndicator(),
                            SizedBox(height: 10),
                            Text(
                              "Scanning for devices...",
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                      );
                    }

                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Center(
                        child: Column(
                          children: [
                            SizedBox(height: 10),
                            Text("No devices found.",
                                style: TextStyle(fontSize: 16)),
                          ],
                        ),
                      );
                    }

                    final results = snapshot.data!
                        .where((result) => result.device.platformName.isNotEmpty)
                        .toList();

                    return ListView.builder(
                      shrinkWrap: true,
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        final data = results[index];
                        return Card(
                          elevation: 2,
                          child: ListTile(
                            key: Key('device_tile_${data.device.platformName}'),
                            title: Text(data.device.platformName),
                            subtitle: Text(data.device.remoteId.toString()),
                            trailing: Text(data.rssi.toString()),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      ConnectScreen(device: data.device),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
