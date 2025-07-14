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
                'Parent Widget von RedBlueWidget',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text("Der State von RedBlueWidget _isRed ist: ____"),
              SizedBox(height: 20),
              RedBlueWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

class RedBlueWidget extends StatefulWidget {
  const RedBlueWidget({super.key});

  @override
  State<RedBlueWidget> createState() => _RedBlueWidgetState();
}

class _RedBlueWidgetState extends State<RedBlueWidget> {
  bool _isRed = true;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'RedBlueWidget',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              'State: _isRed = $_isRed',
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isRed = true;
                    });
                  },
                  child: Container(
                    width: 100,
                    height: 100,
                    color: _isRed ? Colors.red : Colors.grey,
                    child: const Center(child: Text('Red')),
                  ),
                ),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isRed = false;
                    });
                  },
                  child: Container(
                    width: 100,
                    height: 100,
                    color: !_isRed ? Colors.blue : Colors.grey,
                    child: const Center(child: Text('Blue')),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
