import 'package:decision_maker_app/widgets/gradient_background.dart';
import 'package:flutter/material.dart';

class DecisionMakerApp extends StatelessWidget {
  const DecisionMakerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Let\'s make today\'s decision!'),
          actions: [
            IconButton(onPressed: () {}, icon: Icon(Icons.question_mark)),
          ],
          backgroundColor: const Color.fromARGB(255, 212, 212, 212),
        ),

        body: GradientBackground(),
      ),
    );
  }
}
