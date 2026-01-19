// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_app/quotes_app/quotes_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QuotesApp(),
      //
    );
  }
}
