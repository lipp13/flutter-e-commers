import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(const SportsLiveApp());
}

class SportsLiveApp extends StatelessWidget {
  const SportsLiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SportsLive',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: HomeScreen(),
    );
  }
}