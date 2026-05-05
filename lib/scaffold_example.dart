import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Scaffold Demo',
      home: Scaffold(
        backgroundColor: Colors.blue.shade50,
        appBar: AppBar(
          title: const Text('Scaffold Example'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'This text is inside the Scaffold body.',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}