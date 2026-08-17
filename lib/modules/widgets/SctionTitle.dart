import 'package:flutter/material.dart';
import 'package:maezum/shared/components/constant.dart';

class SectionTitleScreen extends StatelessWidget {
  final String title;
  const SectionTitleScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Text(
        '${this.title}',
        // textAlign: TextAlign.left,
        style: TextStyle(
          fontSize: defualtFontSize,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
