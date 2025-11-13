import 'package:flutter/material.dart';
import 'pages/splash_screen.dart';

void main() {
  runApp(const UTSMobileApp());
}

class UTSMobileApp extends StatelessWidget {
  const UTSMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTSMOBILE',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: false,
      ),
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
