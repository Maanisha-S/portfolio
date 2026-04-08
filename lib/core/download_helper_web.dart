// ignore_for_file: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'package:flutter/material.dart';

void downloadPdf(BuildContext context) {
  try {
    // In Flutter Web, assets are served from the 'assets/' directory.
    // Our file is 'assets/Maanisha_Flutter.pdf', so its path is 'assets/assets/Maanisha_Flutter.pdf'
    html.AnchorElement anchorElement = html.AnchorElement(href: 'assets/assets/Maanisha_Flutter.pdf');
    anchorElement.download = 'Maanisha_Flutter.pdf';
    anchorElement.click();
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Resume download started..."),
        backgroundColor: Colors.green, // Fallback color, will be overridden by theme if applicable
      ),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Error downloading resume: $e"),
        backgroundColor: Colors.red,
      ),
    );
  }
}
