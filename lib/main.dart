import 'package:flutter/material.dart';
import 'cyberstore.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'CyberStore',
      debugShowCheckedModeBanner: false,
      home: CyberStore(), 
    );
  }
}
