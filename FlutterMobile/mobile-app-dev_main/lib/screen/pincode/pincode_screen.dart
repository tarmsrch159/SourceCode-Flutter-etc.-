import 'package:flutter/material.dart';
// import 'package:flutter_pin_code_widget/flutter_pin_code_widget.dart';
import 'package:flutter_screen_lock/flutter_screen_lock.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';

import '../widget/pin_code_widget.dart';

class PinCode extends StatefulWidget {
  String kycToken;
  PinCode({super.key, this.kycToken = ""});

  @override
  State<PinCode> createState() => _PinCodeState();
}

class _PinCodeState extends State<PinCode> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PinCodeWidget(kycToken: widget.kycToken);
  }
}
