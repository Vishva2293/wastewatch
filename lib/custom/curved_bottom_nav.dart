import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import '../common/constants.dart';


class CurvedBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CurvedBottomNav({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return CurvedNavigationBar(
      backgroundColor: AppColors.background,
      color: AppColors.primary,
      index: currentIndex,
      height: 60,
      items: const [
        Icon(Icons.home, color: Colors.white),
        Icon(Icons.camera_alt, color: Colors.white),
        Icon(Icons.insights, color: Colors.white),
        Icon(Icons.settings, color: Colors.white),
      ],
      onTap: onTap,
    );
  }
}