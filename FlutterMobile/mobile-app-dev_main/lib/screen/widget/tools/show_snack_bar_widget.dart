import 'package:flutter/material.dart';

import '../../../common/constants/colors.dart';
import '../../../service_locator.dart';

ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSnackBarWidget(
    text,
    {Color color = mainColor}) {
  return ScaffoldMessenger.of(NavigationService.navigatorKey.currentContext!)
      .showSnackBar(
    SnackBar(
      duration: const Duration(milliseconds: 800),
      backgroundColor: color,
      content: Center(
        child: Text(text),
      ),
    ),
  );
}

ScaffoldFeatureController<SnackBar, SnackBarClosedReason>
    showSnackBarErrorWidget(code, message) {
  return ScaffoldMessenger.of(NavigationService.navigatorKey.currentContext!)
      .showSnackBar(
    SnackBar(
      backgroundColor: mainColor,
      content: Center(
        child: Text("${message}"),
      ),
    ),
  );
}
