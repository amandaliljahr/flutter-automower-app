// Flutter imports for UI components
import 'package:flutter/material.dart';
// Provider package is used for state management
import 'package:provider/provider.dart';
// flutter_blue_plus is used for Bluetooth communication
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

// Import ViewModels for managing state
import 'viewmodels/mower_path_viewmodel.dart';
import 'viewmodels/log_viewmodel.dart';

// Import different screen views
import 'views/home_screen.dart';
import 'views/path_screen.dart';
import 'views/log_screen.dart';
import 'services/bluetooth/screens/scan_screen.dart';

void main() {
  // Enable verbose logging in the Bluetooth plugin (for easier debugging)
  FlutterBluePlus.setLogLevel(LogLevel.verbose, color: true);

  // Start the Flutter application with multiple providers for global state
  runApp(
    MultiProvider(
      providers: [
        // Provider for managing mower path state and logic
        ChangeNotifierProvider(create: (_) => MowerPathViewModel()),
        // Provider for managing the event log/history
        ChangeNotifierProvider(create: (_) => LogViewModel()),
      ],
      // Root widget of the application
      child: const MyApp(),
    ),
  );
}

// The main application widget that sets up theming and navigation
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AutomowerApp',

      // Hides the "debug" banner in the top-right corner
      debugShowCheckedModeBanner: false,

      // App-wide theme configuration using Material 3 and dark mode
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,

        // Define the main color scheme for the app
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00FF5B), // Bright green theme color
          brightness: Brightness.dark,
        ).copyWith(
          surface: const Color(0xFF1E1E1E), // Background surface color
          primary: const Color(0xFF00FF5B), // Primary green
          secondary: const Color(0xFF00FF5B),
          onPrimary: Colors.black, // Text/icon color on primary
          onSecondary: Colors.black,
          onSurface: Colors.white,
        ),

        // Set the background color for app screens
        scaffoldBackgroundColor: Colors.black,

        // Customize default text styles
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white70),
          titleLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),

        // App bar styling
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
        ),

        // Styling for floating action buttons
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF00FF5B),
          foregroundColor: Colors.black,
        ),
      ),

      // Set the first screen to display when the app starts
      initialRoute: '/home',

      // Define named routes for navigation between screens
      routes: {
        '/home': (context) => const HomeScreen(),     // Main dashboard screen
        '/path': (context) => const PathScreen(),     // Path creation/editing screen
        '/log': (context) => const LogScreen(),       // Activity/logging screen
        '/bluetooth': (context) => const ScanScreen() // Bluetooth device scan screen
      },

      // Optional: Add navigator observers here if needed
      // navigatorObservers: [BluetoothAdapterStateObserver()],
    );
  }
}
