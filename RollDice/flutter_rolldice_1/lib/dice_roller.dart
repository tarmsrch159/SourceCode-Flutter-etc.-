import 'package:flutter/material.dart';
import 'dart:math'; //Library for Random Dice nakrub

//When i use Statefulwidget
//I always have to use two classes together
class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});
  //if is StatefulWidget
  //We have to use createState instead build method
  //Because of we're force to implement because we're extending by StatefulWidget

  //inside brackets of state argument is send should be name of the class
  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

//when Created second class and extends as
//State the name has to put in the bracket is the name of the first class
class _DiceRollerState extends State<DiceRoller> {

  //in this case use for seet initial value as 2
  var currentDiceRoll = 2;

  void rollDice() {
    //setState is provided by flutter for re-execute or re-rendering for displaying
    //new value to UI or screen of user
    setState(() {
      currentDiceRoll = Random().nextInt(6) + 1;

      // activeDiceImage = 'assets/images/dice-$roll.png';
    });
    // print('Changing image....');
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/dice-$currentDiceRoll.png',
          width: 200,
        ),

        //The second way to have more spacing
        const SizedBox(
          height: 20,
        ),
        TextButton(
            onPressed: rollDice,
            style: TextButton.styleFrom(

                //The first way to have more spacing
                // padding: const EdgeInsets.only(top: 20),
                //Change color of the text
                foregroundColor: Colors.white,
                textStyle: const TextStyle(fontSize: 28)),
            child: const Text('Roll Dice'))
      ],
    );
  }
}
