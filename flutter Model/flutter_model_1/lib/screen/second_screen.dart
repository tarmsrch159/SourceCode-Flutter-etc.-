import 'package:flutter/material.dart';
import 'package:flutter_model_1/screen/first_screen.dart';

class secondScreen extends StatelessWidget {
  const secondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: const Text('This second page Go to Main page!'),
      ),
    );
  }
}
