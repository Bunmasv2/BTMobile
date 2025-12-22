import 'package:flutter/material.dart';
class Utils{
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  static int selectIndex = 0;
  static String userName = "NikiNiCole";
}
class AppConstants {
  // Thời gian giả lập loading (3 giây)
  static const int delaySeconds = 3;

  // Màu sắc chủ đạo
  static const Color primaryColor = Colors.blueAccent;
  static const Color backgroundColor = Color(0xFFEEEEEE); // Grey 200

  // Màu Shimmer
  static Color shimmerBase = Colors.grey[300]!;
  static Color shimmerHighlight = Colors.grey[100]!;
}