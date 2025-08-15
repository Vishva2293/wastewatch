import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
//import 'package:firebase_core/firebase_core.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

import 'UI/home_Screen.dart';
import 'UI/insights_screen.dart';
import 'UI/settings_screen.dart';
import 'UI/sign_in_screen.dart';
import 'UI/sign_up_sceen.dart';
import 'UI/splash_screen.dart';
import 'UI/voice_logging_screen.dart';
import 'UI/waste_scan_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  /*await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDCjAGpfQim5Y6nIT1fWsPI_xMgw0jQYjA",
      appId: "1:599926232302:android:2b3c7852a8aad3639a0fff",
      messagingSenderId: "599926232302",
      projectId: "cleanworld-5fb2b",
    ),
  );*/
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WasteWatch',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
     // home: const MainNavigation(),
      // Start from splash
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/signin': (context) => SignInScreen(),
        '/signup': (context) => SignUpScreen(),
        '/mainnav': (context) => const MainNavigation(),
      },

    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _pageIndex = 0;
  final List<Widget> _screens = const [
    HomeScreen(),
    WasteScanScreen(),
    InsightsScreen(),
    VoiceLoggingScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_pageIndex],
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.white,
        color: Colors.green,
        height: 60,
        animationCurve: Curves.easeInOut,
        animationDuration: const Duration(milliseconds: 300),
        index: _pageIndex,
        items: const [
          Icon(Icons.home, size: 30, color: Colors.white),
          Icon(Icons.camera_alt, size: 30, color: Colors.white),
          Icon(Icons.bar_chart, size: 30, color: Colors.white),
          Icon(Icons.list, size: 30, color: Colors.white),
          Icon(Icons.settings, size: 30, color: Colors.white),
        ],
        onTap: (index) {
          setState(() {
            _pageIndex = index;
          });
        },
      ),
    );
  }
}

