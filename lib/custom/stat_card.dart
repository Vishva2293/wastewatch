import 'package:flutter/material.dart';

import '../common/constants.dart';


class StatCard extends StatelessWidget {
  final String title;
  final int count;
  final Color color;

  const StatCard({super.key, required this.title, required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.cardRadius)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color, child: Text('$count', style: const TextStyle(color: Colors.white))),
        title: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }
}