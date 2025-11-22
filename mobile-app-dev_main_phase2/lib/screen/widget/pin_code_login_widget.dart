import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/cubit/pincode_login/cubit/pincode_login_cubit.dart';
import 'package:hi_tech_app/services/firebase/controller/navigator_notification_app.dart';
import 'package:hi_tech_app/threads/eworkflow/eworkflow_threads.dart';

import '../../common/key_pref.dart';
import '../../common/tools/hive_tools.dart';
import '../../common/tools/prefs_tools.dart';
import '../../event/core/notification_events.dart';
import '../../event/model/notification_events_args.dart';
import '../../gen/strings.g.dart';
import '../../service_locator.dart';
import '../../services/firebase/firebase_remote_config_service.dart';
import '../../services/firebase/main.dart';
import '../device_info/device_info.dart';
import '../pdpa_screen.dart';
import '../tabbar/root_screen.dart';
import 'tools/loading_widget.dart';

class PinCodeLoginWidget extends StatefulWidget {
  const PinCodeLoginWidget({super.key});

  @override
  State<PinCodeLoginWidget> createState() => _PinCodeLoginWidgetState();
}

class _PinCodeLoginWidgetState extends State<PinCodeLoginWidget> {
  String enteredPin = '';
  bool isPinVisible = false;
  bool pincodeIncorrect = false;
  String pincode = '';
  String pincodeConfirm = '';

  // * Firebase remote config
  bool devicePersonalInfoConfig = false;

  // loading
  bool loading = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    setState(() {
      devicePersonalInfoConfig = devicePersonalInfo;
      printLoggerDev("devicePersonalInfoConfig : $devicePersonalInfoConfig");
    });
  }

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
          minimumSize: Size(80, 80),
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
                    // enteredPin = "";
                  });
                }

                // Incorrect pincode
                if (pincode.length == 6) {
                  // * Set pincode incorrect
                  Future.delayed(Duration(milliseconds: 5000), () {
                    // setState(() {
                    //   print("incorrect pincode : ${pincode}");
                    //   pincode = "";
                    //   pincodeConfirm = "";
                    //   pincodeIncorrect = true;
                    //   enteredPin = "";
                    // });
                  });
                  Future.delayed(Duration.zero, () async {
                    // * From hive

                    // * From Api
                    // * ถ้า verify ผ่าน จะไปหน้า root screen ทันที
                    var fcmToken = await prefsGetString(fcmTokenPref);
                    var params = {"deviceId": fcmToken, "pinCode": pincode};
                    await EWorkFlowThreads()
                        .pinCodeVerify(params: params)
                        .then((value) {
                      // * ถ้าเป็น true จะเปลี่ยน text
                      if (value == true) {
                        setState(() {
                          pincode = "";
                          pincodeConfirm = "";
                          pincodeIncorrect = false;
                          enteredPin = "";
                        });

                        // PincodeLoginBloc
                        // printLoggerDev("selectNotificationStream : out");
                      } else {
                        setState(() {
                          pincode = "";
                          pincodeConfirm = "";
                          pincodeIncorrect = true;
                          enteredPin = "";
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
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: const SizedBox(),
        flexibleSpace: const Image(
          image: AssetImage('assets/images/header_big.png'),
          fit: BoxFit.cover,
        ),
        title: Text(
          context.t.pINCode,
          style: TextStyle(fontSize: 16.0),
        ),
        centerTitle: true,
        actions: [
          // noticationsBadgeWidget(5),
        ],
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              physics: const BouncingScrollPhysics(),
              children: [
                const SizedBox(height: 50),
                const Center(
                  child: Image(
                    width: 250.0,
                    image: AssetImage("assets/images/hi_tech_logo.png"),
                  ),
                ),
                const SizedBox(height: 40),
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
                const SizedBox(height: 20),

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

                const SizedBox(height: 20),

                /// visiblity toggle button
                // IconButton(
                //   onPressed: () {
                //     setState(() {
                //       isPinVisible = !isPinVisible;
                //     });
                //   },
                //   icon: Icon(
                //     isPinVisible ? Icons.visibility_off : Icons.visibility,
                //   ),
                // ),

                SizedBox(height: isPinVisible ? 50.0 : 8.0),

                /// digits
                for (var i = 0; i < 3; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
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
                                  enteredPin = enteredPin.substring(
                                      0, enteredPin.length - 1);
                                }
                              },
                            );
                          },
                          child: const Icon(
                            Icons.backspace_outlined,
                            color: Colors.black,
                            size: 50,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                /// reset button
                // TextButton(
                //   onPressed: () {
                //     setState(() {
                //       enteredPin = '';
                //     });
                //   },
                //   child: const Text(
                //     'Reset',
                //     style: TextStyle(
                //       fontSize: 20,
                //       color: Colors.black,
                //     ),
                //   ),
                // ),

                if (devicePersonalInfoConfig) ...[
                  TextButton(
                    onPressed: () {
                      Navigator.of(context, rootNavigator: false).push(
                        MaterialPageRoute(
                          builder: (context) => const DeviceInfo(),
                        ),
                      );
                    },
                    child: Text("Device info"),
                  ),
                ]
              ],
            ),
            if (loading) ...[
              const Opacity(
                opacity: 0.5,
                child: ModalBarrier(dismissible: false, color: Colors.black),
              ),
              loadingIndicator(),
            ]
          ],
        ),
      ),
    );
  }
}
