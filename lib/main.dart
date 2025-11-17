import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:llc2_pam/utils/no_ssl_override.dart';
import 'screens/home_screen.dart';

void main() {

  HttpOverrides.global = NoSslOverride();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Medical App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}
