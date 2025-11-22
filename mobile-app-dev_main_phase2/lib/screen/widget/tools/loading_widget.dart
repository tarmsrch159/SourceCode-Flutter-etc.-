import 'package:flutter/material.dart';

import '../../../common/constants/colors.dart';

Widget loadingIndicator() {
  return Center(
    child: Container(
      width: 40.0,
      height: 40.0,
      child: CircularProgressIndicator(
        color: mainColor,
      ),
    ),
  );
}
