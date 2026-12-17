import 'package:flutter/material.dart';
import 'views/home_page.dart';

void main() {
  runApp(const UASMobileApp());
}

class UASMobileApp extends StatelessWidget {
  const UASMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Eksplorasi Musik - UAS Pemrograman Mobile',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}