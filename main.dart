import 'package:flutter/material.dart';
import 'login_screen.dart'; // Changed import name to match the file

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Surveillance Caméra',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const LoginScreen(), // Changed to LoginScreen
      debugShowCheckedModeBanner: false,
    );
  }
}
