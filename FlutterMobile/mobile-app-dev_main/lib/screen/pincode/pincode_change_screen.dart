import 'package:flutter/material.dart';

import '../widget/pin_code_change_widget.dart';

class PinCodeChangeScreen extends StatefulWidget {
  const PinCodeChangeScreen({super.key});

  @override
  State<PinCodeChangeScreen> createState() => _PinCodeChangeScreenState();
}

class _PinCodeChangeScreenState extends State<PinCodeChangeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return const PinCodeChangeWidget();
  }
}
