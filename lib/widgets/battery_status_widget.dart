import 'package:flutter/material.dart';

// A widget that displays battery status as an icon and percentage.
// - Shows different icons and colors based on battery level.
// - Can show charging status if `isCharging` is true (optional).
class BatteryStatusWidget extends StatelessWidget {
  final int batteryLevel; // Battery percentage (0–100)
  final bool isCharging;  // Shows charging icon if true (optional, not used yet)

  const BatteryStatusWidget({
    super.key,
    required this.batteryLevel,
    this.isCharging = false,
  });

  @override
  Widget build(BuildContext context) {
    IconData batteryIcon;

    // Choose icon based on charging state or battery level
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

    // Choose color based on battery level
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
        // Battery icon
        Icon(
          batteryIcon,
          color: batteryColor,
          size: 30,
        ),
        const SizedBox(width: 8),
        // Battery percentage text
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
