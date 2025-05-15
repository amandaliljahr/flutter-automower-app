import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'dart:async';
import 'dart:convert';

class BLEService {
  final String deviceName = "IMS1";
  final Guid nusRxUuid = Guid("8f2afb31-2163-48fa-a42b-6430801d2262");
  final Guid nusTxUuid = Guid("799cfb3e-2e77-40c0-b11c-23e67b0a5500");

//"799cfb3e-2e77-40c0-b11c-23e67b0a5500"
//"8f2afb31-2163-48fa-a42b-6430801d2262"
  BluetoothDevice? device;
  bool isConnected = false;
  List<BluetoothService> services = [];

  Future<void> connectToDevice(BluetoothDevice targetDevice) async {
    try {
      await targetDevice.connect();
      device = targetDevice;
      isConnected = true;
      services = await targetDevice.discoverServices();

      for (var service in services) {
          print('Service UUID: ${service.uuid}');
          for (var char in service.characteristics) {
          print('  Characteristic UUID: ${char.uuid}');
        }
      }
    } catch (e) {
      throw Exception("Error connecting to device: $e");
    }
  }

  Future<void> disconnectFromDevice() async {
    if (device != null) {
      await device!.disconnect();
      isConnected = false;
      services.clear();
    }
  }

  Future<List<String>> sendData(String data) async {
  if (device == null) throw Exception("Device not connected");

  BluetoothCharacteristic? rxChar;
  BluetoothCharacteristic? txChar;

/*  for (var service in services) {
    for (var char in service.characteristics) {
      if (char.uuid == nusRxUuid) rxChar = char;
      if (char.uuid == nusTxUuid) txChar = char;
    }
  }
*/

  for (var service in services) {
    for (var char in service.characteristics) {
      if (char.uuid == nusTxUuid) {
        if (char.properties.write || char.properties.writeWithoutResponse) {
          rxChar = char;
        }
        if (char.properties.notify) {
          txChar = char;
        }

        print("Found characteristic: ${char.uuid}");
        print("  Write: ${char.properties.write}");
        print("  Notify: ${char.properties.notify}");
      }
    }
  }
  if (rxChar == null || txChar == null) {
    throw Exception("Required charcter not found");
  }

  await txChar.setNotifyValue(true);

  final completer = Completer<List<String>>();
  List<String> receivedData = [];

  late final StreamSubscription<List<int>> subscription;
  subscription = txChar.onValueReceived.listen((value) async {
    try {
      String decoded = String.fromCharCodes(value);
      receivedData.add(decoded);

      await subscription.cancel();
      completer.complete(receivedData);
    } catch (e) {
      completer.completeError("Failed to decode received data: $e");
    }
  });

  await rxChar.write(utf8.encode(data));

  return completer.future.timeout(
    Duration(seconds: 5),
    onTimeout: () {
      subscription.cancel();
      throw Exception("Timed out waiting for response from device.");
    },
  );
}
}