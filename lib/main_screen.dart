import 'package:flutter/material.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            spacing: 20,
            children: [
              Text(
                'Parent Widget von CounterWidget',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text("Der State von CounterWidget's _counter ist: ____"),
              SizedBox(height: 20),
              CounterWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  // State
  int _counter = 0;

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
                'Counter: $_counter',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              FilledButton(
                onPressed: () {
                  setState(() {
                    _counter++;
                  });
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
