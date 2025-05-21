import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/log_viewmodel.dart';
import '../widgets/log_card.dart';
import '../widgets/bottom_nav_widget.dart';

// Screen that shows a list of logs related to mower events or data.
class LogScreen extends StatelessWidget {
  const LogScreen({super.key});

  // Handles bottom navigation tap
  void _onNavTapped(BuildContext context, int index) {
    const routes = ['/home', '/path', '/log'];
    if (index != 2) { // Avoid navigation if already on Log screen
      Navigator.pushReplacementNamed(context, routes[index]);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Watch for changes in the log data using the provider
    final logs = context.watch<LogViewModel>().logs;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('Log'),
        centerTitle: true,
        automaticallyImplyLeading: false, // Removes back button
      ),

      // Dynamically builds a scrollable list of log cards
      body: ListView.builder(
        itemCount: logs.length,
        itemBuilder: (context, index) => LogCard(log: logs[index]),
      ),

      // Bottom navigation bar, current tab is Log
      bottomNavigationBar: BottomNavWidget(
        currentIndex: 2,
        onTap: (index) => _onNavTapped(context, index),
      ),
    );
  }
}
