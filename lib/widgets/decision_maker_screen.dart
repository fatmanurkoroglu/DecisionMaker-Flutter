import 'package:decision_maker_app/models/option.dart';
import 'package:decision_maker_app/widgets/option_card.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class DecisionMakerScreen extends StatefulWidget {
  const DecisionMakerScreen({super.key});

  @override
  State<DecisionMakerScreen> createState() => _DecisionMakerScreenState();
}

class _DecisionMakerScreenState extends State<DecisionMakerScreen> {
  final List<Option> options = [
    Option(text: 'Drink Water'),
    Option(text: 'Read'),
  ];

  final randomizer = Random();
  final myController = TextEditingController();
  var decisionText = '-';

  void addOptionToList() {
    setState(() {
      options.add(Option(text: myController.text));
      myController.clear();
      decisionText = '-';
    });
  }

  void makeDecision() {
    var randomIndex = randomizer.nextInt(options.length);

    setState(() {
      decisionText = options[randomIndex].text.toUpperCase();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(32),
              child: Column(
                children: [
                  Text(
                    decisionText,
                    style: TextStyle(fontSize: 48, color: Colors.black),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: makeDecision,
                    child: Text('Choose'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32),

            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: TextField(
                    controller: myController,
                    maxLength: 15,
                    decoration: InputDecoration(hintText: 'Add an option'),
                  ),
                ),
                SizedBox(width: 4),
                IconButton(
                  onPressed: addOptionToList,
                  icon: Icon(
                    Icons.add_circle_sharp,
                    size: 48,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            SizedBox(height: 16),

            if (options.isEmpty)
              Expanded(
                child: Center(
                  child: Text(
                    'Add some options!',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.w300),
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: options.length,
                  itemBuilder: (ctx, index) {
                    return Dismissible(
                      key: ValueKey(options[index].id),

                      onDismissed: (direction) {
                        setState(() {
                          options.removeAt(index);
                        });
                      },

                      background: Container(
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),

                      child: OptionCard(options: options, index: index),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
