import 'package:ktmobile/Utils.dart';
import 'package:ktmobile/Views/HomeView.dart';
import 'package:ktmobile/Views/StudentDetail.dart';
import 'package:ktmobile/Views/StudentView.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
      MaterialApp(
        navigatorKey: Utils.navigatorKey,
        title: "My app",
        initialRoute: '/',
        routes: {
          // '/': (context) => LoginView(),
          '/': (context) => HomeView(),
          '/student': (context) => StudentView(),
          // '/productDetail': (context) => ProductDetailView(),
        },
      )
  );

}
