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
    "Responsive UI Design",
    "Real-time Database",
  ];
  
  static const String aboutIntro = "Highly skilled Flutter Developer with over 2.5 years of experience in creating high-quality, high-performance mobile applications. I specialize in building enterprise-grade apps with real-time features and seamless API integrations.";
  
  static const String myJourney = "My journey in mobile development began with a curiosity for how technology can bridge gaps and solve real-world problems. Over the years, I've had the privilege of working on diverse projects, ranging from enterprise-grade grievance management systems to real-time SOS applications. Each project has refined my technical skills and reinforced my commitment to delivering seamless user experiences.";

  static const String workPhilosophy = "I believe in writing clean, maintainable, and efficient code. My approach focuses on scalability and robust architecture, ensuring that the applications I build can grow alongside the business. I am passionate about staying up-to-date with the latest Flutter trends and best practices to provide cutting-edge solutions.";

  static const String beyondCoding = "When I'm not coding, I'm usually exploring new design patterns, contributing to the developer community, or mentoring aspiring tech enthusiasts. I find inspiration in minimal design and strive to incorporate aesthetic excellence into every project I touch.";
  
  static const String githubUrl = "https://github.com/Maanisha-S";
  static const String email = "selva.maanisha137@gmail.com";
  static const String phone = "+91 73395 39660";
  static const String linkedIn = "https://linkedin.com/in/maanisha-s-23a574291";
}
