import 'package:flutter/material.dart';
// import 'package:flutter_pin_code_widget/flutter_pin_code_widget.dart';
import 'package:flutter_screen_lock/flutter_screen_lock.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';

import '../widget/pin_code_login_widget.dart';
import '../widget/pin_code_widget.dart';

class PinCodeLogin extends StatefulWidget {
  const PinCodeLogin({super.key});

  @override
  State<PinCodeLogin> createState() => _PinCodeLoginState();
}

class _PinCodeLoginState extends State<PinCodeLogin> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return const PinCodeLoginWidget();
  }
}
