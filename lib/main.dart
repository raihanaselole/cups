import 'package:flutter/material.dart';
import 'screens/auth/login_screen.dart';

void main() {
  runApp(const CupsStayApp());
}

class CupsStayApp extends StatelessWidget {
  const CupsStayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CupsStay',
      home: const LoginScreen(),
    );
  }
}