import 'package:flutter/material.dart';
import 'package:choppacity_ai_tools/core/widgets/custom_app_bar.dart';

class LanguageIdentifierView extends StatelessWidget {
  const LanguageIdentifierView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(title: 'Language Identifier'),
      body: Center(
        child: Text(
          'Language Identifier',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
