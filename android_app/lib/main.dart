import 'package:flutter/material.dart';

void main() {
  runApp(const LuminaLiveApp());
}

class LuminaLiveApp extends StatelessWidget {
  const LuminaLiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lumina Live',
      theme: ThemeData.dark(useMaterial3: true),
      home: const Scaffold(
        body: Center(child: Text('Lumina Live Android')),
      ),
    );
  }
}