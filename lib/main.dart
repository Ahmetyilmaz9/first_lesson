import 'package:flutter/material.dart';

void main() {
  runApp(TestApp());
}

class TestApp extends StatelessWidget {
  const TestApp({super.key});

  @override
  Widget build(BuildContext context) {
    var myBodyContainer = Container(
      color: const Color.fromARGB(255, 196, 86, 123),
      height: 250,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [myContainer(), myContainer()],
      ),
    );
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: const Text('Test app'),
        ),
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              child: Container(color: Colors.red, width: 300, height: 300),
            ),
            Container(color: Colors.greenAccent, width: 300, height: 300),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            debugPrint('Butona tiklandi');
          },
          backgroundColor: Colors.redAccent,
          child: const Icon(Icons.ac_unit_outlined),
        ),
      ),
    );
  }

  List<Widget> get expandedAnlatim {
    return [
      Expanded(
        flex: 1,
        child: Container(width: 150, height: 200, color: Colors.red),
      ),
      Expanded(
        flex: 2,
        child: Container(width: 150, height: 150, color: Colors.yellow),
      ),
      Expanded(
        flex: 1,
        child: Container(width: 150, height: 150, color: Colors.pink),
      ),
    ];
  }

  Container myContainer() {
    return Container(
      color: Colors.amberAccent,
      width: 125,
      height: 125,
      alignment: Alignment.center,
      child: Container(
        color: Colors.red,
        width: 75,
        height: 75,
        alignment: Alignment.center,
        child: const Text('Merhaba'),
      ),
    );
  }
}
