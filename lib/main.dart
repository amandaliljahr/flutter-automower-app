/* 
Huvudfilen där appen startar, och initialiseringen av appen och olika skärmar sker.
Här kan man också lägga till din appens övergripande navigation (t.ex. MaterialApp eller CupertinoApp).
*/


import 'package:flutter/material.dart';
import 'views/home_screen.dart';
import 'views/status_screen.dart';
import 'views/settings_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AutomowerApp',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white38,
        primarySwatch: Colors.green,
      ),
      initialRoute: '/home',
      routes: {
        '/home': (context) => const HomeScreen(),
        '/status': (context) => const StatusScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}
