import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  void showMessage(String msg) {
    debugPrint(msg);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('AppBar Demo'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => showMessage('Menu pressed'),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () => showMessage('Search pressed'),
            ),
            IconButton(
              icon: const Icon(Icons.more_vert),
              onPressed: () => showMessage('More pressed'),
            ),
          ],
        ),
        body: const Center(
          child: Text('AppBar can show title, menu, and actions.'),
        ),
      ),
    );
  }
}