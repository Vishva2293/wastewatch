
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:wastewatch/UI/voice_logging_screen.dart';
import '../common/constants.dart';
import '../custom/curved_bottom_nav.dart';
import '../custom/custom_app_bar.dart';
import 'insights_screen.dart';
import 'settings_screen.dart';
import 'waste_scan_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    Center(child: Text('Home Dashboard')),
    WasteScanScreen(),
    InsightsScreen(),
    VoiceLoggingScreen(),
    SettingsScreen() ,
  ];

  void _onNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.white,
        color: Colors.green,
        height: 60,
        animationCurve: Curves.easeInOut,
        animationDuration: const Duration(milliseconds: 300),
        index: _currentIndex,
        items: const [
          Icon(Icons.home, size: 30, color: Colors.white),
          Icon(Icons.camera_alt, size: 30, color: Colors.white),
          Icon(Icons.bar_chart, size: 30, color: Colors.white),
          Icon(Icons.list, size: 30, color: Colors.white),
          Icon(Icons.settings, size: 30, color: Colors.white),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
  /*Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: AppText.homeTitle),
      body: _screens[_currentIndex],
      bottomNavigationBar: CurvedBottomNav(currentIndex: _currentIndex, onTap: _onNavTap),
    );
  }*/
}