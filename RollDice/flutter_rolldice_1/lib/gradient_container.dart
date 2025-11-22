import 'package:flutter/material.dart';
import 'package:flutter_rolldice_1/dice_roller.dart';
import 'package:flutter_rolldice_1/styled_text.dart';


//StatelessWidget used for static data
//StatefulWidget used for Dynamic data

class GradientContainer extends StatelessWidget {
  //about const
  // we will use const in front of value
  // for dart can optimize value of variable or unlock optimize value

  //For using excute to StatelessWidget
  //it must has in class StatelessWidget
  const GradientContainer({super.key});

  //if i'd like to use StatelessWidget
  //in extends class i have to use @override in front of build method
  //because of StatelessWidget is required that's @override



  @override
  Widget build(context) {
    return Container(
        decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [
          Color.fromARGB(255, 26, 2, 80),
          Color.fromARGB(255, 45, 7, 98),
        ], begin: Alignment.topLeft, end: Alignment.bottomRight)),
        child: const Center(
          child:  DiceRoller()
        ));
  }
  //and Creating a Building method i need to add The return value type of funcions.
}
