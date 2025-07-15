import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // State
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 20,
          children: [
            Text(
              'Parent Widget von CounterWidget',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text("Der State von CounterWidget's _counter ist: $_counter"),
            SizedBox(height: 20),
            CounterWidget(
              _counter,
              () {
                setState(() {
                  _counter++;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

class CounterWidget extends StatelessWidget {
  // Attribute
  final int counter;
  final void Function() onCounterIncremented;

  // Konstrukor
  const CounterWidget(this.counter, this.onCounterIncremented, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            spacing: 20,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Counter: $counter',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              FilledButton(
                onPressed: () {
                  onCounterIncremented();
                },
                child: Text('Erhöhe Counter'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
