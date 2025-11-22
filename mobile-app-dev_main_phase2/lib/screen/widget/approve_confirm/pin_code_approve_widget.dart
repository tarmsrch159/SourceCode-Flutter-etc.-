import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/threads/eworkflow/eworkflow_threads.dart';

import '../../../common/key_pref.dart';
import '../../../common/tools/hive_tools.dart';
import '../../../common/tools/prefs_tools.dart';
import '../../../gen/strings.g.dart';
import '../../../service_locator.dart';
import '../../pdpa_screen.dart';
import '../../tabbar/root_screen.dart';

class PinCodeApproveWidget extends StatefulWidget {
  const PinCodeApproveWidget({super.key});

  @override
  State<PinCodeApproveWidget> createState() => _PinCodeApproveWidgetState();
}

class _PinCodeApproveWidgetState extends State<PinCodeApproveWidget> {
  String enteredPin = '';
  bool isPinVisible = false;
  bool pincodeIncorrect = false;
  String pincode = '';
  String pincodeConfirm = '';

  /// this widget will be use for each digit
  Widget numButton(int number) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50.0),
          ),
          side: BorderSide(width: 1, color: Colors.black54),
          minimumSize: Size(60, 60),
        ),
        onPressed: () async {
          setState(() {
            if (enteredPin.length < 6) {
              enteredPin += number.toString();

              if (enteredPin.length == 6) {
                if (pincode.isEmpty) {
                  setState(() {
                    pincode = enteredPin;
                    print("pincode : ${pincode}");
                    enteredPin = "";
                  });
                }

                // Incorrect pincode
                if (pincode.length == 6) {
                  // * Set pincode incorrect
                  Future.delayed(Duration(milliseconds: 1000), () {
                    setState(() {
                      print("incorrect pincode : ${pincode}");
                      pincode = "";
                      pincodeConfirm = "";
                      pincodeIncorrect = true;
                    });
                  });
                  Future.delayed(Duration.zero, () async {
                    // * From hive
                    String pincodeFromHive = await HiveTools().getPincode();

                    // * From Api
                    // * ถ้า verify ผ่าน จะไปหน้า root screen ทันที
                    var fcmToken = await prefsGetString(fcmTokenPref);
                    var params = {"deviceId": fcmToken, "pinCode": pincode};
                    await EWorkFlowThreads()
                        .pinCodeVerify(params: params)
                        .then((value) {
                      printLoggerDev("pinCodeVerify : $value");
                      // * ถ้าเป็น true จะเปลี่ยน text
                      if (value) {
                        setState(() {
                          pincode = "";
                          pincodeConfirm = "";
                          pincodeIncorrect = false;
                        });
                      } else {
                        Future.delayed(Duration(milliseconds: 2000), () {
                          setState(() {
                            print("incorrect then pincode : ${pincode}");
                            pincode = "";
                            pincodeConfirm = "";
                            pincodeIncorrect = false;
                          });
                        });
                      }
                    });
                  });
                }
              }
            }
          });
        },
        child: Text(
          number.toString(),
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.normal,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      physics: const BouncingScrollPhysics(),
      children: [
        // const SizedBox(height: 5),
        Center(
          child: Text(
            context.t.approval,
            style: TextStyle(color: Colors.red),
          ),
        ),
        const SizedBox(height: 5),
        Center(
          child: !pincodeIncorrect
              ? Text(
                  context.t.enterPINCode,
                  style: const TextStyle(color: Colors.black54),
                )
              : !pincodeIncorrect
                  ? const SizedBox()
                  : Text(
                      context.t.pinCodeIncorrectPleaseTryAgain,
                      style: const TextStyle(color: Colors.red),
                    ),
        ),
        const SizedBox(height: 5),

        /// pin code area
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            6,
            (index) {
              return Container(
                margin: const EdgeInsets.all(6.0),
                width: isPinVisible ? 50 : 16,
                height: isPinVisible ? 50 : 16,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6.0),
                  color: index < enteredPin.length
                      ? isPinVisible
                          ? Colors.green
                          : mainColor
                      : mainColor.withOpacity(0.1),
                ),
                child: isPinVisible && index < enteredPin.length
                    ? Center(
                        child: Text(
                          enteredPin[index],
                          style: const TextStyle(
                            fontSize: 17,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      )
                    : null,
              );
            },
          ),
        ),

        // const SizedBox(height: 5),

        SizedBox(height: isPinVisible ? 50.0 : 8.0),

        /// digits
        for (var i = 0; i < 3; i++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                3,
                (index) => numButton(1 + 3 * i + index),
              ).toList(),
            ),
          ),

        /// 0 digit with back remove
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const TextButton(onPressed: null, child: SizedBox()),
              numButton(0),
              Container(
                margin: EdgeInsets.only(top: 20),
                child: TextButton(
                  onPressed: () {
                    setState(
                      () {
                        if (enteredPin.isNotEmpty) {
                          enteredPin =
                              enteredPin.substring(0, enteredPin.length - 1);
                        }
                      },
                    );
                  },
                  child: const Icon(
                    Icons.backspace_outlined,
                    color: Colors.black,
                    size: 30,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
