import 'package:flutter/material.dart';

class Counter extends ChangeNotifier {
  // State
  int counter = 0;

  // Methoden zum Manipulieren des State
  void increment() {
    counter++;
    notifyListeners();
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final Counter counterNotifier = Counter();

  @override
  void dispose() {
    counterNotifier.dispose();
    super.dispose();
  }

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

            ListenableBuilder(
              listenable: counterNotifier,
              builder: (context, child) {
                return Text(
                  "Der State von CounterWidget's _counter ist: ${counterNotifier.counter}",
                );
              },
            ),

            SizedBox(height: 20),
            CounterWidget(counterNotifier),
          ],
        ),
      ),
    );
  }
}

class CounterWidget extends StatelessWidget {
  // Attribute
  final Counter counterNotifier;

  // Konstrukor
  const CounterWidget(this.counterNotifier, {super.key});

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
              ListenableBuilder(
                listenable: counterNotifier,
                builder: (context, child) {
                  return Text(
                    "Counter: ${counterNotifier.counter}",
                  );
                },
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
