import 'package:flutter/material.dart';
import 'package:flutter_model_1/main.dart';
import 'package:flutter_model_1/postWidget/postWidget.dart';

class firstScreen extends StatelessWidget {
  const firstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: postWidget(),
      ),
    );
  }
}
