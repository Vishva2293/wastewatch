import 'package:flutter/material.dart';
import '../custom/common_list_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(8),
      children: [
        CommonListCard(title: 'Profile', subtitle: 'Update your profile info', icon: Icons.person, onTap: (){}),
        CommonListCard(title: 'Notifications', subtitle: 'Manage alerts & reminders', icon: Icons.notifications, onTap: (){}),
        CommonListCard(title: 'Privacy', subtitle: 'App permissions & data', icon: Icons.lock, onTap: (){}),
      ],
    );
  }
}