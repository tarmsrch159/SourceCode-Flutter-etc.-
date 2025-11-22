import 'package:bloc_cubit_1/cubit/theme/theme_cubit.dart';
import 'package:bloc_cubit_1/screen/setting.dart';
import 'package:bloc_cubit_1/screen/user_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/theme/theme_cubit.dart';

void main() {
  return runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
            title: 'My App',
            theme: ThemeData.light(),              
            home: Scaffold(
              backgroundColor: Colors.white,
              body: Center(child: Text('10'),),
            ),
          );
  }
}
