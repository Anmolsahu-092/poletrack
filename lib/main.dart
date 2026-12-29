import 'package:flutter/material.dart';

void main() {
  runApp(const PoleTrackApp());
}

class PoleTrackApp extends StatelessWidget {
  const PoleTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PoleTrack',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PoleTrack')),
      body: const Center(child: Text('No poles yet')),
    );
  }
}
