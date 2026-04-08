import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart';

void downloadPdf(BuildContext context) async {
  try {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Downloading resume..."),
        backgroundColor: Colors.blueGrey,
      ),
    );

    // 1. Load the pdf from assets
    final byteData = await rootBundle.load('assets/Maanisha_Flutter.pdf');
    final buffer = byteData.buffer;

    // 2. Get local temporary directory
    final tempDir = await getTemporaryDirectory();
    final file = File('${tempDir.path}/Maanisha_Flutter.pdf');

    // 3. Write data to local file
    await file.writeAsBytes(buffer.asUint8List(byteData.offsetInBytes, byteData.lengthInBytes));

    // 4. Open the file
    final result = await OpenFile.open(file.path);
    if (result.type != ResultType.done) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Could not open PDF: ${result.message}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error downloading resume: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
