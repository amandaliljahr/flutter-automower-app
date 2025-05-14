import 'package:flutter/material.dart';

class BatteryStatusWidget extends StatelessWidget {
  final int batteryLevel; // 0–100
  final bool isCharging;  // För framtida laddningsindikator

  const BatteryStatusWidget({
    super.key,
    required this.batteryLevel,
    this.isCharging = false,
  });

  @override
  Widget build(BuildContext context) {
    IconData batteryIcon;

    if (isCharging) {
      batteryIcon = Icons.battery_charging_full;
    } else if (batteryLevel >= 75) {
      batteryIcon = Icons.battery_6_bar;
    } else if (batteryLevel >= 50) {
      batteryIcon = Icons.battery_4_bar;
    } else if (batteryLevel >= 25) {
      batteryIcon = Icons.battery_3_bar;
    } else {
      batteryIcon = Icons.battery_alert;
    }

    Color batteryColor;
    if (batteryLevel >= 50) {
      batteryColor = Colors.green;
    } else if (batteryLevel >= 25) {
      batteryColor = Colors.orange;
    } else {
      batteryColor = Colors.red;
    }

    return Row(
      children: [
        Icon(
          batteryIcon,
          color: batteryColor,
          size: 30,
        ),
        const SizedBox(width: 8),
        Text(
          '$batteryLevel%',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: batteryColor,
          ),
        ),
      ],
    );
  }
}
