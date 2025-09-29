import 'package:flutter/material.dart';

class HelloStatelessScreen extends StatelessWidget {
  const HelloStatelessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Hello World (StatelessWidget)')),
    );
  }
}



