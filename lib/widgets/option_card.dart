import 'package:decision_maker_app/models/option.dart';
import 'package:flutter/material.dart';

class OptionCard extends StatelessWidget {
  const OptionCard({super.key, required this.options, required this.index});

  final List<Option> options;
  final int index;

  Option get currentOption {
    return options[index];
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
      child: Card(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(currentOption.text, style: TextStyle(fontSize: 24)),
          ),
        ),
      ),
    );
  }
}
