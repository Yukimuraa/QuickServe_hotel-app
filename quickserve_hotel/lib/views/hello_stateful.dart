import 'package:flutter/material.dart';
import 'package:quickserve_hotel/widgets/primary_button.dart';

class HelloStatefulScreen extends StatefulWidget {
  const HelloStatefulScreen({super.key});

  @override
  State<HelloStatefulScreen> createState() => _HelloStatefulScreenState();
}

class _HelloStatefulScreenState extends State<HelloStatefulScreen> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hello World (StatefulWidget)')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Counter: $counter', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            PrimaryButton(
              label: 'Increment',
              icon: Icons.add,
              onPressed: () => setState(() => counter++),
            ),
          ],
        ),
      ),
    );
  }
}



