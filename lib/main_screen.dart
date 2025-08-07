import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'main_screen.g.dart';

class ShoppingItem {
  final String name;
  final int quantity;

  ShoppingItem(this.name, this.quantity);
}

@riverpod
class ShoppingCart extends _$ShoppingCart {
  @override
  List<ShoppingItem> build() {
    return [];
  }

  void addItem(ShoppingItem item) {
    state = [...state, item];
  }

  void removeItem(ShoppingItem item) {
    state = state.where((i) => i != item).toList();
  }

  void clearCart() {
    state = [];
  }
}

@Riverpod(keepAlive: true)
DatabaseRepository databaseRepository(Ref ref) {
  return FirestoreRepository();
}

@riverpod
class Counter extends _$Counter {
  @override
  int build() {
    return 0;
  }

  void increment() {
    state++;
  }
}

class FirestoreRepository implements DatabaseRepository {}

abstract class DatabaseRepository {}

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counterNotifier = ref.watch(counterProvider);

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
              "Der State von CounterWidget's _counter ist: $counterNotifier",
            ),
            SizedBox(height: 20),
            CounterWidget(),
          ],
        ),
      ),
    );
  }
}

class CounterWidget extends ConsumerWidget {
  // Konstrukor
  const CounterWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counterNotifier = ref.watch(counterProvider);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            spacing: 20,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Counter: $counterNotifier",
              ),
              FilledButton(
                onPressed: () {
                  ref.read(counterProvider.notifier).increment();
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
