import 'package:flutter/material.dart';

void main() {
  runApp(const CounterApp());
}

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int count = 0;

  void increment() {
    setState(() {
      count++;
    });
  }

  void decrement() {
    setState(() {
      count--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$count',
              key: const Key('counterText'),
            ),
            ElevatedButton(
              key: const Key('incrementButton'),
              onPressed: increment,
              child: const Text('+'),
            ),
            ElevatedButton(
              key: const Key('decrementButton'),
              onPressed: decrement,
              child: const Text('-'),
            ),
          ],
        ),
      ),
    );
  }
}