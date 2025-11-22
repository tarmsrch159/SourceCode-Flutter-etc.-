import 'package:flutter/material.dart';

Widget headerLarge(BuildContext context) {
  return Row(
    children: <Widget>[
      Expanded(
        child: Container(
          height: 150.0,
          decoration: const BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage('assets/images/header_big.png'),
            ),
          ),
        ),
      )
    ],
  );
}
