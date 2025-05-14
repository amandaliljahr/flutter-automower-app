import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/log_viewmodel.dart';
import '../widgets/log_card.dart';
import '../widgets/bottom_nav_widget.dart';

class LogScreen extends StatelessWidget {
  const LogScreen({super.key});

  void _onNavTapped(BuildContext context, int index) {
    const routes = ['/home', '/status', '/settings'];
    if (index != 2) {
      Navigator.pushReplacementNamed(context, routes[index]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final logs = context.watch<LogViewModel>().logs;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('Log'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        itemCount: logs.length,
        itemBuilder: (context, index) => LogCard(log: logs[index]),
      ),
      bottomNavigationBar: BottomNavWidget(
        currentIndex: 2,
        onTap: (index) => _onNavTapped(context, index),
      ),
    );
  }
}
