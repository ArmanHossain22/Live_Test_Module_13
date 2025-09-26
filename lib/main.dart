import 'package:flutter/material.dart';
import 'package:live_test_assignment/home.dart';

void main() {
  runApp(const LiveTestAssignment());
}

class LiveTestAssignment extends StatelessWidget {
  const LiveTestAssignment({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Live Test',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey,)
      ),
      home: const Home(),
      debugShowCheckedModeBanner: false,
    );
  }
}
