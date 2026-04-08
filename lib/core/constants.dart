import 'package:flutter/material.dart';

class AppColors {
  // Primary Gradient Colors
  static const Color primaryDeepViolet = Color(0xFF4B0082);
  static const Color primarySoftLavender = Color(0xFFE6E6FA);
  
  // Theme Colors
  static const Color bgDark = Color(0xFF0F0C29);
  static const Color bgLight = Color(0xFFF0F2F5);
  
  // Accent Colors
  static const Color accentPurple = Color(0xFF8A2BE2);
  static const Color accentPink = Color(0xFFFF00FF);
  
  // Glassmorphism/Neumorphism helper colors
  static const Color glassWhite = Colors.white24;
  static const Color glassBlack = Colors.black26;
  
  static LinearGradient primaryGradient = const LinearGradient(
    colors: [primaryDeepViolet, accentPurple],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class AppStrings {
  static const String name = "Maanisha S";
  static const String role = "Flutter Developer";
  static const String location = "Tenkasi, India";
  static const String tagline = "Building scalable mobile applications with Flutter";
  
  static const String experience = "2.5+ years experience Flutter developer";
  static const List<String> expertise = [
    "REST API integration",
    "Firebase (Auth, FCM)",
    "BLoC state management",
  ];
  
  static const String githubUrl = "https://github.com/Maanisha-S";
  static const String email = "selva.maanisha137@gmail.com";
  static const String phone = "+91 73395 39660";
  static const String linkedIn = "https://linkedin.com/in/maanisha-s-23a574291";
}
