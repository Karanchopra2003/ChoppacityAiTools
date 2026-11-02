import 'package:flutter/material.dart';
import 'package:choppacity_ai_tools/core/widgets/custom_app_bar.dart';

class HousePriceView extends StatelessWidget {
  const HousePriceView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(title: 'House Price Predictor'),
      body: Center(
        child: Text(
          'House Price Predictor',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
