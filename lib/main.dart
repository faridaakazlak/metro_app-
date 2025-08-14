import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:metro_app/home_page.dart';
import 'package:metro_app/second_page.dart';
import 'package:metro_app/test.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home:HomePage(),
      );
  }
}