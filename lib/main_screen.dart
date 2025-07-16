import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Counter extends ChangeNotifier {
  // State
  int counter = 0;

  // Methoden zum Manipulieren des State
  void increment() {
    counter++;
    notifyListeners();
  }
}

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final counterNotifier = context.watch<Counter>();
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
            Text(
              "Der State von CounterWidget's _counter ist: ${counterNotifier.counter}",
            ),
            SizedBox(height: 20),
            CounterWidget(),
          ],
        ),
      ),
    );
  }
}

class CounterWidget extends StatelessWidget {
  // Konstrukor
  const CounterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final counterNotifier = context.watch<Counter>();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            spacing: 20,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Counter: ${counterNotifier.counter}",
              ),
              FilledButton(
                onPressed: () {
                  counterNotifier.increment();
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
