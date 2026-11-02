import 'package:flutter/material.dart';
import 'package:choppacity_ai_tools/core/widgets/custom_app_bar.dart';

class EnergyDemandView extends StatelessWidget {
  const EnergyDemandView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(title: 'Energy Demand Forecasting'),
      body: Center(
        child: Text(
          'Energy Demand Forecasting',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
