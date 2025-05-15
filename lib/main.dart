import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

import 'viewmodels/mower_path_viewmodel.dart';
import 'viewmodels/log_viewmodel.dart';
import 'views/home_screen.dart';
import 'views/status_screen.dart';
import 'views/log_screen.dart';
import 'services/bluetooth/screens/scan_screen.dart';

void main() {
  FlutterBluePlus.setLogLevel(LogLevel.verbose, color: true);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MowerPathViewModel()),
        ChangeNotifierProvider(create: (_) => LogViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AutomowerApp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00FF5B),
          brightness: Brightness.dark,
        ).copyWith(
          surface: const Color(0xFF1E1E1E),
          primary: const Color(0xFF00FF5B),
          secondary: const Color(0xFF00FF5B),
          onPrimary: Colors.black,
          onSecondary: Colors.black,
          onSurface: Colors.white,
        ),
        scaffoldBackgroundColor: Colors.black,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white70),
          titleLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF00FF5B),
          foregroundColor: Colors.black,
        ),
      ),
      initialRoute: '/home',
      routes: {
        '/home': (context) => const HomeScreen(),
        '/status': (context) => const StatusScreen(),
        '/settings': (context) => const LogScreen(),
        '/bluetooth': (context) => const ScanScreen(),
      },
     // navigatorObservers: [BluetoothAdapterStateObserver()],
    );
  }
}
