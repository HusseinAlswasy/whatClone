import 'package:flutter/material.dart';
import 'package:whacl/feature/screens/home_Screen.dart';

class WhatsAppClone extends StatefulWidget {
  const WhatsAppClone({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _WhatsAppCloneState createState() => _WhatsAppCloneState();
}

class _WhatsAppCloneState extends State<WhatsAppClone> {
  bool isDarkMode = false;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WhatsApp Clone',
      theme: isDarkMode ? _darkTheme() : _lightTheme(),
      home: HomeScreen(toggleTheme: toggleTheme, isDarkMode: isDarkMode),
      debugShowCheckedModeBanner: false,
    );
  }

  ThemeData _lightTheme() {
    return ThemeData(
      primarySwatch: Colors.teal,
      primaryColor: Color(0xFF075E54),
      appBarTheme: AppBarTheme(
        backgroundColor: Color(0xFF075E54),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      scaffoldBackgroundColor: Colors.white,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Color(0xFF075E54),
        brightness: Brightness.light,
        surface: Colors.white,
      ),
    );
  }

  
  ThemeData _darkTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      primarySwatch: Colors.teal,
      primaryColor: Color(0xFF1F2C34),
      appBarTheme: AppBarTheme(
        backgroundColor: Color(0xFF1F2C34),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      scaffoldBackgroundColor: Color(0xFF0B141A),
      colorScheme: ColorScheme.fromSeed(
        seedColor: Color(0xFF1F2C34),
        brightness: Brightness.dark,
        surface: Color(0xFF0B141A),
      ),
    );
  }
}
