import 'package:flutter/material.dart';

import '../common/constants.dart';


class CustomDialog {
  static Future<void> show(BuildContext context, {required String title, required String message}) {
    return showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(title, style: const TextStyle(color: AppColors.primary)),
        content: Text(message, style: const TextStyle(color: AppColors.textDark)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }
}
