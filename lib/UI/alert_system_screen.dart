
import 'package:flutter/material.dart';

import '../custom/waste_alert_card.dart';




class AlertSystemScreen extends StatelessWidget {
  const AlertSystemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final alerts = [
      {'title': 'Soft plastics in recycling', 'description': 'Remove soft plastics before recycling.'},
      {'title': 'Pizza boxes', 'description': 'Rinse before recycling.'},
      {'title': 'Batteries', 'description': 'Take to e-waste drop-off.'},
    ];

    return ListView.builder(
      itemCount: alerts.length,
      itemBuilder: (context, index){
        final a = alerts[index];
        return WasteAlertCard(title: a['title']!, description: a['description']!);
      },
    );
  }
}