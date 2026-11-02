import 'package:flutter/material.dart';
import 'package:choppacity_ai_tools/core/widgets/custom_app_bar.dart';

class ToxicCommentView extends StatelessWidget {
  const ToxicCommentView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(title: 'Toxic Comment Detection'),
      body: Center(
        child: Text(
          'Toxic Comment Detection',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
