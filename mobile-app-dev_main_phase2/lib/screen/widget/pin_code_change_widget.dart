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
  //* Text condition
  bool pincodeWrong = false;
  bool pincodeWrongNewBool = false;
  bool pincodeWrongNewConfirmBool = false;
  bool pincodeTextSuccessBool = false;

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
            printLoggerDev(
                "enteredPin : $enteredPin : length > ${enteredPin.length}");

            printLoggerDev("pincodeNewBool : $pincodeNewBool");
            printLoggerDev("pincodeNewConfirmBool : $pincodeNewConfirmBool");
            printLoggerDev("pincode : $pincode");
            printLoggerDev("pincodeNew : $pincodeNew");
            printLoggerDev("pincodeNewConfirm : $pincodeNewConfirm");

            if (enteredPin.length < 6) {
              enteredPin += number.toString();
              printLoggerDev("enteredPin xx : $enteredPin");

              if (enteredPin.length == 6) {
                // * Current pincode
                if (pincode.isEmpty) {
                  setState(() {
                    pincode = enteredPin;
                    print("pincode current : ${pincode}");
                    // enteredPin = "";
                  });

                  // * เช็ค current pincode
                  Future.delayed(Duration.zero, () async {
                    // * From api
                    // * Verify pin code
                    var fcmToken = await prefsGetString(fcmTokenPref);
                    var params = {"deviceId": fcmToken, "pinCode": pincode};
                    EWorkFlowThreads()
                        .changePinCodeVerify(params: params)
                        .then((value) async {
                      printLoggerDev("changePinCodeVerify > $value");
                      if (value) {
                        // * pincode ถูกต่้อง
                        setState(() {
                          pincodeNewBool = true;
                          pincodeWrong = false;
                          enteredPin = "";
                          // pincode = "";
                        });
                      } else {
                        // * pincode ผิด

                        await Future.delayed(
                            const Duration(milliseconds: 1000), () => 42);

                        setState(() {
                          pincodeWrong = true;
                          enteredPin = "";
                          pincode = "";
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
                  // * New pincode
                  if (pincodeNewBool) {
                    print("pincodeNew : ${pincodeNew}");
                    Future.delayed(Duration.zero, () async {
                      await Future.delayed(
                          const Duration(milliseconds: 1000), () => 42);

                      setState(() {
                        pincodeNew = enteredPin;
                        print("pincodeNew pincodeNew : ${pincodeNew}");
                        pincodeNewBool = false;
                        pincodeNewConfirmBool = true;

                        enteredPin = "";
                      });

                      print("pincodeNew clear enteredPin : ${enteredPin}");
                    });
                    print("pincodeNew pincodeNewBool : ${pincodeNew}");

                    // * pincode comfirm
                  } else if (pincodeNewConfirmBool == true) {
                    pincodeNewConfirm = enteredPin;
                    print("pincodeNew : ${pincodeNew}");
                    print("pincodeNewConfirm : ${pincodeNewConfirm}");

                    // * pincode new กับ pincode new comfirm มีค่าเท่ากัน ส่งค่าไปบันทึกที่ api
                    if (pincodeNew == pincodeNewConfirm) {
                      // * Save pincode new
                      Future.delayed(Duration.zero, () async {
                        // * From hive
                        // * Save pincode new
                        // await HiveTools().savePincode(pincodeNewConfirm);

                        // * From api
                        // * Change pincode
                        var fcmToken = await prefsGetString(
                            fcmTokenPref); // * device id is token
                        var params = {
                          "deviceId": fcmToken,
                          "firstNewPinCode": pincodeNew,
                          "secondNewPinCode": pincodeNewConfirm
                        };

                        // * ปิดแสดงข้อความต
                        setState(() {
                          // pincodeNew = "";
                          // pincodeNewConfirm = "";
                          pincodeNewBool = false;
                          // pincodeNewConfirmBool = false;
                          pincodeWrong = false;
                          pincodeWrongNewBool = false;
                          pincodeWrongNewConfirmBool = false;
                        });

                        // * Call api change pin code
                        EWorkFlowThreads()
                            .changePinCode(params: params)
                            .then((value) async {
                          printLoggerDev("changePinCode : $value");

                          await Future.delayed(
                              const Duration(milliseconds: 500), () => 42);

                          // * แสดงข้อความตอนที่เปลี่ยนสำเร็จ
                          setState(() {
                            pincodeTextSuccessBool = true;
                            pincodeNewConfirmBool = false;
                          });

                          await Future.delayed(
                              const Duration(milliseconds: 500), () => 42);

                          Navigator.of(context).pop();

                          // * Close change pincode screen
                          Future.delayed(const Duration(milliseconds: 1600),
                              () {
                            // setState(() {
                            //   pincodeNewConfirm = enteredPin;

                            //   pincodeNewBool = false;
                            //   pincodeNewConfirmBool = false;
                            //   pincodeWrongNewConfirmBool =
                            //       false; // ! ไม่แสดงข้อความ
                            // });
                            if (!mounted) return false;
                            Navigator.of(context).pop();
                          });
                        });
                      });
                    } else {
                      // * pincode new ไม่เท่ากับ pincode new confirm

                      print("pincodeNewConfirm else xx : ${pincodeNewConfirm}");
                      Future.delayed(
                          const Duration(milliseconds: 1000), () => 42);

                      setState(() {
                        pincodeNewBool = false;
                        pincodeNewConfirmBool = false;
                        pincodeWrongNewConfirmBool = true; // * แสดงข้อความ
                        enteredPin = "";
                      });
                      // Future.delayed(Duration(milliseconds: 200), () {
                      //   setState(() {
                      //     pincodeNewBool = false;
                      //     pincodeNewConfirmBool = false;
                      //     pincodeWrongNewConfirmBool = true; // * แสดงข้อความ
                      //     enteredPin = "";
                      //   });
                      // });
                    }
                  }
                }

                // Incorrect pincode
                // if (pincodeNew.length == 6 && pincodeNewConfirm.length == 6) {
                //   printLoggerDev(
                //       "Incorrect  pincodeNew ${pincodeNew} - pincodeNewConfirm ${pincodeNewConfirm}");
                //   if (pincodeNew != pincodeNewConfirm) {
                //     // setState(() {
                //     //   pincodeWrongNewConfirmBool = true;
                //     //   // pincodeWrong = true;
                //     // });
                //     Future.delayed(Duration(milliseconds: 500), () {
                //       setState(() {
                //         print("incorrect pincode : ${pincode}");
                //         print("incorrect pincodeConfirm : ${pincodeConfirm}");
                //         enteredPin = "";
                //         // pincode = "";
                //         // pincodeConfirm = "";
                //         pincodeNewBool = false;
                //         pincodeWrongNewConfirmBool = true;
                //         pincodeNewConfirmBool = false;
                //         // pincodeWrong = true;
                //       });
                //     });
                //   } else {
                //     if (pincodeNew == pincodeNewConfirm) {
                //       Future.delayed(Duration(milliseconds: 1000), () {
                //         setState(() {
                //           pincodeTextSuccessBool = true;
                //         });
                //       });
                //     } else {
                //       Future.delayed(Duration(milliseconds: 2000), () {
                //         setState(() {
                //           pincodeWrong = false;
                //           enteredPin = "";
                //         });
                //       });
                //     }
                //   }
                // }
              }
            }

            // * pincode new ต้องมีตัวอักษรเท่ากับ pincode new confirm
            if (pincodeNew.length == 6 && pincodeNewConfirm.length == 6) {
              printLoggerDev(
                  "xxx pincodeNew ${pincodeNew} - pincodeNewConfirm ${pincodeNewConfirm}");
              // * ถ้ากรอก pincode ไม่ตรงกัน ให้กรอก confirm pincode อีกครั้ง
              if (pincodeNew != pincodeNewConfirm) {
                Future.delayed(Duration.zero, () async {
                  // * แสดงข้อความไม่ตรงกัน
                  setState(() {
                    pincodeNewBool = false;
                    pincodeNewConfirmBool = false;
                    pincodeWrongNewConfirmBool = true; // * แสดงข้อความ
                  });
                  await Future.delayed(Duration(milliseconds: 3000), () => 1);
                  // * แสดงข้อความ pincode confirm new
                  setState(() {
                    pincodeNewBool = false;
                    pincodeNewConfirmBool = true;
                    pincodeWrongNewConfirmBool = false; // * แสดงข้อความ
                    enteredPin = "";
                    pincodeNewConfirm = "";
                  });
                });
              }

              if (pincodeNew == pincodeNewConfirm) {
                // setState(() {
                //   pincodeNewConfirmBool = true;
                // });
                Future.delayed(Duration.zero, () async {
                  await Future.delayed(Duration(milliseconds: 1000), () => 42);
                  // * แสดงข้อความบันทึกสำเร็จ
                  // setState(() {
                  //   pincodeTextSuccessBool = true;
                  // });
                });

                // Future.delayed(Duration(milliseconds: 1000), () {
                //   setState(() {
                //     pincodeTextSuccessBool = true;
                //   });
                // });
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
                      context.t.pinCodeIncorrectPleaseTryAgain,
                      style: const TextStyle(
                          color: Colors.red, fontWeight: FontWeight.bold),
                    );
                  }

                  // Confirm correct
                  if (pincodeWrongNewConfirmBool) {
                    return Text(
                      context.t.pINCodeNotMatchPleaseTryAgain,
                      style: const TextStyle(
                          color: Colors.red, fontWeight: FontWeight.bold),
                    );
                  }

                  // * Change pincode succces
                  if (pincodeTextSuccessBool) {
                    return Text(
                      context.t.successfullyChangedPINCode,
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
