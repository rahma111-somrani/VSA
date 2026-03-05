import 'package:flutter/material.dart';
import 'package:vsahha/screens/homepage.dart';

void main() {
  runApp(const VSAHHAApp());
}

class VSAHHAApp extends StatelessWidget {
  const VSAHHAApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VSAHHA',
      theme: ThemeData(
        fontFamily: 'Arial',
      ),
      home: const Homepage(),
    );
  }
}