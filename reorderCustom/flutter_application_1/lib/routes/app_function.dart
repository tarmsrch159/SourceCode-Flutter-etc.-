import 'package:flutter/material.dart';
import 'package:flutter_application_1/another%20page/anotherpageScreen_bk.dart';
import 'package:flutter_application_1/routes/app_route.dart';

class AppFunction {
  static const initialRoute = Routes.anotherpagePath;
  static Map<String, WidgetBuilder> routes = {
    Routes.anotherpagePath: (context) => AnotherScreen()
  };
}
