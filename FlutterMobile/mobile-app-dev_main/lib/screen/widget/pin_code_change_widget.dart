// ignore_for_file: use_build_context_synchronously

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/threads/eworkflow/eworkflow_threads.dart';

import '../../common/key_flutter_secure.dart';
import '../../common/key_pref.dart';
import '../../common/tools/hive_tools.dart';
import '../../common/tools/prefs_tools.dart';
import '../../common/tools/secure_tools.dart';
import '../../gen/strings.g.dart';
import '../../service_locator.dart';
import '../pdpa_screen.dart';
import '../tabbar/root_screen.dart';

class PinCodeChangeWidget extends StatefulWidget {
  const PinCodeChangeWidget({super.key});

  @override
  State<PinCodeChangeWidget> createState() => _PinCodeChangeWidgetState();
}

class _PinCodeChangeWidgetState extends State<PinCodeChangeWidget> {
  String enteredPin = '';
  bool isPinVisible = false;
  bool pincodeWrong = false;
  bool pincodeWrongNewBool = false;
  bool pincodeWrongNewConfirmBool = false;

  bool pincodeNewBool = false;
  bool pincodeNewConfirmBool = false;

  // Current pin code
  String pincode = '';
  String pincodeConfirm = '';

  // * New pincode
  String pincodeNew = '';
  String pincodeNewConfirm = '';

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
                // Current pincode
                if (pincode.isEmpty) {
                  setState(() {
                    pincode = enteredPin;
                    print("pincode current : ${pincode}");
                    enteredPin = "";
                  });
                  // * เช็ค current pincode
                  Future.delayed(Duration.zero, () async {
                    // * From api
                    // * Verify pin code
                    var fcmToken = await prefsGetString(fcmTokenPref);
                    var params = {"deviceId": fcmToken, "pinCode": pincode};
                    EWorkFlowThreads()
                        .changePinCodeVerify(params: params)
                        .then((value) {
                      printLoggerDev("changePinCodeVerify > $value");
                      if (value) {
                        // * pincode ถูกต่้อง
                        setState(() {
                          pincodeNewBool = true;
                          pincodeWrong = false;
                        });
                      } else {
                        // * pincode ผิด
                        setState(() {
                          pincodeWrong = true;
                          enteredPin = "";
                          pincode = "";
                        });
                        Future.delayed(Duration(milliseconds: 2000), () {
                          setState(() {
                            pincodeWrong = false;
                            enteredPin = "";
                            pincode = "";
                          });
                        });
                      }
                    });

                    // // * From hive
                    // String currentPincode = await HiveTools().getPincode();
                    // // * Check current pincode match pincode in hive.
                    // if (pincode == currentPincode) {
                    //   // * pincode ถูกต่้อง
                    //   setState(() {
                    //     pincodeNewBool = true;
                    //     pincodeWrong = false;
                    //   });
                    // } else {
                    //   // * pincode ผิด
                    //   setState(() {
                    //     pincodeWrong = true;
                    //     enteredPin = "";
                    //     pincode = "";
                    //   });
                    // }
                  });
                } else {
                  // New pincode
                  if (pincodeNewBool) {
                    setState(() {
                      pincodeNew = enteredPin;

                      pincodeNewBool = false;
                      pincodeNewConfirmBool = true;

                      print("pincodeNew : ${pincodeNew}");
                      enteredPin = "";
                    });
                  } else if (pincodeNewConfirmBool == true) {
                    pincodeNewConfirm = enteredPin;
                    print("pincodeNew : ${pincodeNew}");
                    print("pincodeNewConfirm : ${pincodeNewConfirm}");
                    if (pincodeNew == pincodeNewConfirm) {
                      setState(() {
                        pincodeNewConfirm = enteredPin;

                        pincodeNewBool = false;
                        pincodeNewConfirmBool = false;
                        pincodeWrongNewConfirmBool = false;
                      });
                      // Save pincode new
                      Future.delayed(Duration.zero, () async {
                        // * From hive
                        // * Save pincode new
                        // await HiveTools().savePincode(pincodeNewConfirm);

                        // * From api
                        // * Change pincode
                        var fcmToken = await prefsGetString(fcmTokenPref);
                        var params = {
                          "deviceId": fcmToken,
                          "firstNewPinCode": pincodeNew,
                          "secondNewPinCode": pincodeNewConfirm
                        };
                        EWorkFlowThreads()
                            .changePinCode(params: params)
                            .then((value) async {
                          printLoggerDev("changePinCode : $value");
                          // Close change pincode screen
                          Future.delayed(const Duration(milliseconds: 500), () {
                            Navigator.of(context).pop();
                          });
                        });
                      });
                    } else {
                      setState(() {
                        pincodeNewBool = false;
                        // pincodeNewConfirmBool = false;
                        pincodeWrongNewConfirmBool = true;

                        enteredPin = "";
                      });
                    }
                  }

                  // New pincode confirm
                  // if (pincodeNew.isNotEmpty) {
                  //   pincodeNewConfirm = enteredPin;
                  //   if (pincodeNew == pincodeNewConfirm) {
                  //     setState(() {
                  //       pincodeNewConfirm = enteredPin;

                  //       pincodeNewBool = false;
                  //       pincodeNewConfirmBool = false;
                  //       pincodeWrongNewConfirmBool = false;

                  //       print("pincodeNewConfirm : ${pincodeNewConfirm}");
                  //     });
                  //   } else {
                  //     setState(() {
                  //       pincodeNewBool = false;
                  //       pincodeNewConfirmBool = false;
                  //       pincodeWrongNewConfirmBool = true;

                  //       enteredPin = "";
                  //     });
                  //   }
                  // }
                }

                // Incorrect pincode
                if (pincode.length == 6 && pincodeConfirm.length == 6) {
                  if (pincode != pincodeConfirm) {
                    setState(() {
                      print("incorrect pincode : ${pincode}");
                      print("incorrect pincodeConfirm : ${pincodeConfirm}");
                      enteredPin = "";
                      // pincode = "";
                      pincodeConfirm = "";
                      pincodeWrong = true;
                    });
                  } else {
                    setState(() {
                      pincodeWrong = false;
                    });
                  }
                }
              }
            }

            //  * ยืนยัน Pin code confirm
            if (pincodeConfirm.length == 6) {
              if (pincode == pincodeConfirm) {
                print("pincodeConfirm success: ${pincodeConfirm}");

                // Alert confirm
                showDialog<String>(
                    // barrierColor: Colors.white38,
                    context: context,
                    builder: (BuildContext context) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20.0)),
                            width: double.infinity,
                            height: 250.0,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text(
                                  context.t.confirm,
                                  style: const TextStyle(
                                    fontFamily: 'Prompt',
                                    fontWeight: FontWeight.normal,
                                    color: Colors.black,
                                    decoration: TextDecoration.none,
                                    fontSize: 18.0,
                                  ),
                                ),
                                Text(
                                  context.t.doYouIntendToUseThisPINCode,
                                  style: const TextStyle(
                                      fontFamily: 'Prompt',
                                      fontWeight: FontWeight.normal,
                                      decoration: TextDecoration.none,
                                      fontSize: 16.0,
                                      color: Colors.grey),
                                ),
                                Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      // Back to set new pincode
                                      SizedBox(
                                        width: 150.0,
                                        child: ElevatedButton(
                                          onPressed: () {
                                            setState(() {
                                              pincode = "";
                                              pincodeConfirm = "";
                                              enteredPin = "";
                                            });
                                            Navigator.of(context).pop();
                                          },
                                          style: ButtonStyle(
                                              backgroundColor:
                                                  const MaterialStatePropertyAll(
                                                      Colors.white),
                                              shape: MaterialStateProperty.all<
                                                  RoundedRectangleBorder>(
                                                RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          18.0),
                                                ),
                                              )),
                                          child: Text(
                                            context.t.cancel,
                                            style: const TextStyle(
                                                color: mainColor),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 10.0),

                                      // buttun confirm pin code
                                      SizedBox(
                                        width: 150.0,
                                        child: ElevatedButton(
                                          onPressed: () async {
                                            // Save pincode to storage of hive.
                                            await HiveTools()
                                                .savePincode(pincodeConfirm);
                                            // await HiveTools().removePincode();
                                            await HiveTools().getPincode();

                                            String accessToken =
                                                await prefsGetString(
                                                    accessTokenPref);
                                            String refreshToken =
                                                await prefsGetString(
                                                    refreshTokenPref);
                                            if (accessToken.isNotEmpty &&
                                                refreshToken.isNotEmpty) {
                                              if (!mounted) return;
                                              bool pdpa =
                                                  await prefsGetBool(pdpaPref);
                                              print("pdpa : $pdpa");
                                              // ถ้าเป็น true จะไปหน้า PDPA Screen
                                              if (pdpa) {
                                                Navigator.pushReplacement(
                                                  NavigationService.navigatorKey
                                                      .currentContext!,
                                                  MaterialPageRoute(
                                                    builder: (BuildContext
                                                            context) =>
                                                        const PdpaScreen(),
                                                  ),
                                                );
                                              } else {
                                                Navigator.pushReplacement(
                                                  NavigationService.navigatorKey
                                                      .currentContext!,
                                                  MaterialPageRoute(
                                                    builder: (BuildContext
                                                            context) =>
                                                        const RootScreen(),
                                                  ),
                                                );
                                              }
                                            }

                                            // Navigator.of(context).pop();
                                          },
                                          style: ButtonStyle(
                                              backgroundColor:
                                                  const MaterialStatePropertyAll(
                                                      mainColor),
                                              shape: MaterialStateProperty.all<
                                                  RoundedRectangleBorder>(
                                                RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          18.0),
                                                ),
                                              )),
                                          child: Text(context.t.confirm),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    });
              } else {
                print("pincoedConfirm failed:");
                enteredPin = "";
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
        // leading: const SizedBox(),
        flexibleSpace: const Image(
          image: AssetImage('assets/images/header_big.png'),
          fit: BoxFit.cover,
        ),
        title: Text(
          context.t.changePincode,
          style: const TextStyle(fontSize: 16.0),
        ),
        centerTitle: true,
        actions: [
          // noticationsBadgeWidget(5),
        ],
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      body: SafeArea(
        child: ListView(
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
              child: Builder(
                builder: (context) {
                  if (pincodeNewBool) {
                    return Text(
                      context.t.enterNewPINCODE,
                      style: const TextStyle(color: Colors.black54),
                    );
                  }

                  if (pincodeNewConfirmBool) {
                    return Text(
                      context.t.enterTheNewPINCODEAgain,
                      style: const TextStyle(color: Colors.black54),
                    );
                  }

                  // Wrong  pincode
                  if (pincodeWrong) {
                    return Text(
                      context.t.pINCodeNotMatchPleaseTryAgain,
                      style: const TextStyle(color: Colors.black54),
                    );
                  }

                  // Confirm correct
                  if (pincodeWrongNewConfirmBool) {
                    return Text(
                      context.t.pinCodeIncorrectPleaseTryAgain,
                      style: const TextStyle(color: Colors.black54),
                    );
                  }

                  // pincode empty
                  return Text(
                    context.t.enterCurrentPINCODE,
                    style: const TextStyle(color: Colors.black54),
                  );
                },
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
          ],
        ),
      ),
    );
  }
}
