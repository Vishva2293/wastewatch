import 'package:flutter/material.dart';

class Responsive {
  static double wp(BuildContext context, double percent) {
    return MediaQuery.of(context).size.width * percent / 100;
  }

  static double hp(BuildContext context, double percent) {
    return MediaQuery.of(context).size.height * percent / 100;
  }

  static double sp(BuildContext context, double size) {
    return (MediaQuery.of(context).size.width / 100) * (size / 3);
  }
}