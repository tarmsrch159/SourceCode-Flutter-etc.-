import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  //defines the constructor for the Hompage widget for make StatelessWidget of Homepage as superclass
  const Homepage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [
          Color.fromARGB(255, 66, 4, 210),
          Color.fromARGB(255, 54, 3, 175)
        ])),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/images/quiz-logo.png',
                width: 200,
              ),
              const SizedBox(
                height: 20,
              ),
              const Text(
                'Learn Flutter the way',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              const SizedBox(
                height: 20,
              ),
              OutlinedButton.icon(
                  onPressed: () => {},
                  icon: const Icon(Icons.arrow_right_alt),
                  label: const Text(
                    'Start Quiz',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ))
            ],
          ),
        ));
  }
}
