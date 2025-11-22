import 'package:flutter/material.dart';
import 'package:quizja/homepage.dart';
import 'package:quizja/question_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({Key ? key}) : super(key: key);
 
  @override
  State<Quiz> createState(){
    return _Quizstate();
  }
}

class _Quizstate extends State<Quiz> {
  Widget activeScreen = const Homepage();

  void switchScreen(){
    setState(() {
      activeScreen = const QuestionScreen();
    });
  }

 @override
 Widget build(context){
  return  MaterialApp(
      home: Scaffold(
        body: activeScreen,
      ),
    );
 } 
}

