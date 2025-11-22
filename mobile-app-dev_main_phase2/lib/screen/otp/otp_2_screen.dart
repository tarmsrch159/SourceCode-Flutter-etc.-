import 'dart:async';

import 'package:easy_loading_button/easy_loading_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screen_lock/flutter_screen_lock.dart';
import 'package:flutter_timer_countdown/flutter_timer_countdown.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/cubit/otp/otp_cubit.dart';
import 'package:hi_tech_app/models/profile_model.dart';
import 'package:hi_tech_app/screen/login_screen.dart';
import 'package:hi_tech_app/screen/pincode/pincode_screen.dart';
import 'package:hi_tech_app/service_locator.dart';
import 'package:hi_tech_app/threads/eworkflow/eworkflow_threads.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/style.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../common/helper/formatter_time_convert.dart';
import '../../common/helper/lang_helper.dart';
import '../../common/key_pref.dart';
import '../../cubit/profile/profile_cubit.dart';
import '../../gen/strings.g.dart';
import '../../services/tools/fetch_api_cubit.dart';
import '../base_screen.dart';
import '../header/header_otp.dart';
import '../header/header_profile.dart';
import '../widget/profile_widget.dart';

class OTP2Screen extends StatefulWidget {
  String employeeId = "";
  String idCard = "";
  String kycToken = "";
  OTP2Screen(
      {super.key, this.employeeId = "", this.idCard = "", this.kycToken = ""});

  @override
  State<OTP2Screen> createState() => _OTP2ScreenState();
}

class Countdown extends AnimatedWidget {
  Animation<int> animation;
  Countdown({Key? key, required this.animation})
      : super(key: key, listenable: animation);

  @override
  build(BuildContext context) {
    Duration clockTimer = Duration(seconds: animation.value);

    String timerText =
        '${clockTimer.inMinutes.remainder(60).toString()}:${clockTimer.inSeconds.remainder(60).toString().padLeft(2, '0')}';

    // print('animation.value  ${animation.value} ');
    // print('inMinutes ${clockTimer.inMinutes.toString()}');
    // print('inSeconds ${clockTimer.inSeconds.toString()}');
    // print(
    //     'inSeconds.remainder ${clockTimer.inSeconds.remainder(60).toString()}');

    return Text(
      "${context.t.pleaseEnterTheInternalCode} $timerText ${context.t.minute}",
    );
  }
}

class _OTP2ScreenState extends State<OTP2Screen> with TickerProviderStateMixin {
  OtpFieldController otpController = OtpFieldController();

  TextEditingController textEditingController = TextEditingController();
  // ..text = "123456";

  // ignore: close_sinks
  StreamController<ErrorAnimationType>? errorController;

  Widget? flagDisplay = const SizedBox();

  bool outOfTime = false;
  bool confirmAction = false;

  String refOTP = "";
  String hidePhoneNumber = "";

  // seconds
  int limitTime = 0;
  int timeMinute = 5;
  int timeSecond = 60;

  // code otp
  String codeOtp = "";

  // kyc profile
  String employeeName = "";
  String positionName = "";
  String employeeCode = "";
  String personalId = "";
  String birthDate = "";
  String startWorkDate = "";
  String employeePicture = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    printLoggerDev("kycToken : ${widget.kycToken}");

    // * Send OTP
    // sendOTP();

    // * kyc Profile
    kycProfile();

    Future.delayed(const Duration(milliseconds: 100), () async {
      // Obtain shared preferences.
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      // Try reading data from the 'action' key. If it doesn't exist, returns null.
      final String _langSelected = prefs.getString(langSelected) ?? '';

      print("_langSelected get from prefs: ${_langSelected}");

      if (_langSelected.isNotEmpty) {
        /// Selected languge.
        ///
        setState(() {
          flagDisplay = flagDisplayKYCWidget(_langSelected);
        });
      } else {
        setState(() {
          flagDisplay = flagDisplayKYCWidget('en');
        });
      } // Prints after 1 second.
    });

    _controller = AnimationController(
        vsync: this,
        duration: Duration(
            seconds:
                levelClock) // gameData.levelClock is a user entered number elsewhere in the applciation
        );

    _controller.forward();
  }

  late AnimationController _controller;
  int levelClock = 300;

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  // * Resend OTP
  Future<void> resendOTP() async {
    printLoggerDev("Resend OTP");
    // * Resend otp again
    await sendOTP();
  }

  // * Send OTP
  Future<void> sendOTP({resend = false}) async {
    printLoggerDev("sendOTP OTP");
    var params = {"kycToken": widget.kycToken};
    EWorkFlowThreads().kycOtpSend(params: params).then((value) async {
      printLoggerDev("Send OTP : $value");
      // if (resend == true) {
      //   refOTP = value['refOTP'];
      //   hidePhoneNumber = value['hidePhoneNumber'];
      //   limitTime = value['limitTime'];
      //   // * For minute
      //   timeMinute = formattedTimeMinute(timeInSecond: limitTime);
      //   // * For second
      //   timeSecond = formattedTimeSecond(timeInSecond: limitTime);

      //   // * Fetch otp re-state
      //   fetchOtpApiCubit();
      // } else {
      setState(() {
        refOTP = value['refOTP'];
        hidePhoneNumber = value['hidePhoneNumber'];
        limitTime = value['limitTime'];
        // * For minute
        timeMinute = formattedTimeMinute(timeInSecond: limitTime);
        // * For second
        timeSecond = formattedTimeSecond(timeInSecond: limitTime);
      });
      // }
    });
  }

  // * Verify OTP
  Future<void> verifyOTP() async {
    printLoggerDev("verifyOTP OTP");
    var params = {
      "kycToken": widget.kycToken,
      "refOTP": refOTP,
      "code": codeOtp,
    };

    EWorkFlowThreads().kycOtpVerify(params: params).then((value) async {
      printLoggerDev("verifyOTP OTP : $value");
    });
  }

  // * kyc profile
  Future<void> kycProfile() async {
    printLoggerDev("kycProfile ");
    var params = {"kycToken": "${widget.kycToken}"};
    // * Threads kyc profile
    EWorkFlowThreads().kycProfile(params: params).then((value) async {
      printLoggerDev("kycProfile > $value");
      setState(() {
        if (value.containsKey('employeeName')) {
          employeeName = value['employeeName'] ?? '';
          positionName = value['positionName'] ?? '';
          employeeCode = value['employeeCode'] ?? '';
          personalId = value['personalId'] ?? '';
          birthDate = value['birthDate'] ?? '';
          startWorkDate = value['startWorkDate'] ?? '';
          employeePicture = value['employeePicture'] ?? '';
        }
      });
    });
  }

  Widget textBoxLabel(titleLabel, text) {
    return Container(
      padding: EdgeInsets.all(4.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 5.0),
          Text(
            titleLabel,
            style: TextStyle(fontSize: 14, color: Color(0xffA4A4A4)),
          ),
          Text(
            text,
            style: TextStyle(fontSize: 14, color: Color(0xff282828)),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(width: 1, color: Color(0xffE3E3E3)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // * Time count down.
  // * Load time count down
  final Future<String> _calculation = Future<String>.delayed(
    const Duration(seconds: 5),
    () => 'Data Loaded',
  );

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      resizeToAvoidBottomInset: false,
      appBarWidget: AppBar(
        leading: const SizedBox(),
        title: Text(
          context.t.personalInfo,
          style: const TextStyle(fontSize: 16.0),
        ),
        centerTitle: true,
        actions: [
          // เปลี่ยนภาษา
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 20.0),
          //   child: PopupMenuButton(
          //       // add icon, by default "3 dot" icon
          //       icon: flagDisplay,
          //       itemBuilder: (context) {
          //         return [
          //           PopupMenuItem<String>(
          //             value: 'en',
          //             child: flagImageDropdownWidget('en'),
          //           ),
          //           PopupMenuItem<String>(
          //             value: 'th',
          //             child: flagImageDropdownWidget('th'),
          //           ),
          //           PopupMenuItem<String>(
          //             value: 'vn',
          //             child: flagImageDropdownWidget('vn'),
          //           ),
          //           PopupMenuItem<String>(
          //             value: 'lo',
          //             child: flagImageDropdownWidget('lo'),
          //           ),
          //           PopupMenuItem<String>(
          //             value: 'cb',
          //             child: flagImageDropdownWidget('cb'),
          //           ),
          //           PopupMenuItem<String>(
          //             value: 'mm',
          //             child: flagImageDropdownWidget('mm'),
          //           ),
          //         ];
          //       },
          //       onSelected: (value) async {
          //         print(
          //             'AppLocale.values : ${AppLocale.en.languageCode.runtimeType} = seleceted value : ${value.toString()}');
          //         // Obtain shared preferences.
          //         final SharedPreferences prefs =
          //             await SharedPreferences.getInstance();
          //         // Save an String value to 'langSelected' key.
          //         await prefs.setString(langSelected, value.toString());

          //         /// Selected languge.
          //         selectedLang(value);

          //         setState(() {
          //           flagDisplay = flagDisplayKYCWidget(value);
          //         });
          //       }),
          // ),
        ],
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      child: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    children: [
                      // * Header OTP KYC
                      headerOtp(
                        context,
                        employeeName: employeeName,
                        positionName: positionName,
                        employeeCode: employeeCode,
                        personalId: personalId,
                        birthDate: birthDate,
                        startWorkDate: startWorkDate,
                        employeePicture: employeePicture,
                      ),

                      // * OTP Code
                      Column(
                        children: [
                          const SizedBox(height: 10.0),
                          // Text(context.t.oTPConfirm),
                          // const SizedBox(height: 10.0),
                          // Text(context.t.pleaseEnterYourVerificationCode,
                          //     style: TextStyle(color: Colors.grey)),
                          // const SizedBox(height: 10.0),
                          // // Mobile number
                          // Text(hidePhoneNumber),
                          // const SizedBox(height: 10.0),
                          // // Ref code
                          // Text("Ref : $refOTP",
                          //     style: TextStyle(color: Colors.grey)),
                          // const SizedBox(height: 10.0),
                          // Center(child: Text("dddd : $_start")),
                          Countdown(
                            animation: StepTween(
                              begin:
                                  levelClock, // THIS IS A USER ENTERED NUMBER
                              end: 0,
                            ).animate(_controller),
                          ),

                          // OTP Pin code
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 0.0, horizontal: 30.0),
                              child: Container(
                                margin: const EdgeInsets.fromLTRB(
                                    2.0, 0.0, 2.0, 0.0),
                                child: PinCodeTextField(
                                  appContext: context,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  textStyle: const TextStyle(
                                      color: mainColor, fontSize: 30.0),
                                  pastedTextStyle: const TextStyle(
                                      color: mainColor,
                                      fontWeight: FontWeight.bold),
                                  length: 6,
                                  // obscureText: true,
                                  // obscuringCharacter: '*',
                                  // obscuringWidget: const FlutterLogo(
                                  //   size: 24,
                                  // ),
                                  blinkWhenObscuring: false,
                                  animationType: AnimationType.fade,
                                  validator: (v) {
                                    if (v!.length < 3) {
                                      return null;
                                    } else {
                                      return null;
                                    }
                                  },
                                  pinTheme: PinTheme(
                                    shape: PinCodeFieldShape.box,
                                    borderRadius: BorderRadius.circular(5),
                                    fieldHeight: 50,
                                    fieldWidth: 40,
                                    activeColor: mainColor,
                                    selectedColor: mainColor,
                                    disabledColor: mainColor,
                                    inactiveColor: mainColor,
                                    inactiveFillColor: Colors.white,
                                    selectedFillColor: Colors.white,
                                    activeFillColor: Colors.white,
                                  ),
                                  cursorColor: mainColor,
                                  animationDuration:
                                      const Duration(milliseconds: 300),
                                  enableActiveFill: true,
                                  errorAnimationController: errorController,
                                  controller: textEditingController,
                                  keyboardType: TextInputType.number,
                                  boxShadows: const [
                                    BoxShadow(
                                      offset: Offset(0, 1),
                                      color: Colors.black12,
                                      blurRadius: 10,
                                    )
                                  ],
                                  onCompleted: (v) {
                                    debugPrint("Completed > $v");
                                    codeOtp = v;
                                    confirmAction = true;

                                    // * Fetch otp re-state
                                    fetchOtpApiCubit();
                                    // setState(() {
                                    //   confirmAction = true;
                                    // });
                                  },
                                  // onTap: () {
                                  //   print("Pressed");
                                  // },21312
                                  onChanged: (value) {
                                    debugPrint(value);
                                    codeOtp = value;
                                    confirmAction = false;
                                    // * Fetch otp re-state
                                    fetchOtpApiCubit();
                                  },
                                  beforeTextPaste: (text) {
                                    debugPrint("Allowing to paste $text");
                                    //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
                                    //but you can show anything you want here, like your pop up saying wrong paste format or etc
                                    return true;
                                  },
                                ),
                              ),
                            ),
                          ),

                          // Count down time,
                          outOfTime == false
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Text(
                                    //     "${context.t.pleaseEnterTheInternalCode} "),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0),

                                      // * Time count down.
                                      child: Countdown(
                                        animation: StepTween(
                                          begin:
                                              levelClock, // THIS IS A USER ENTERED NUMBER
                                          end: 0,
                                        ).animate(_controller),
                                      ),
                                      // child: TimerCountdown(
                                      //   enableDescriptions: false,
                                      //   spacerWidth: 4,
                                      //   format:
                                      //       CountDownTimerFormat.minutesSeconds,
                                      //   endTime: DateTime.now().add(
                                      //     Duration(
                                      //       // minutes: timeMinute,
                                      //       // seconds: timeSecond,
                                      //       minutes: timeMinute,
                                      //       seconds: timeSecond,
                                      //     ),
                                      //   ),
                                      //   onEnd: () {
                                      //     print("Timer finished");
                                      //     setState(() {
                                      //       outOfTime = true;
                                      //     });
                                      //   },
                                      // ),
                                      // child: FutureBuilder<String>(
                                      //   future:
                                      //       _calculation, // a previously-obtained Future<String> or null
                                      //   builder: (BuildContext context,
                                      //       AsyncSnapshot<String> snapshot) {
                                      //     List<Widget> children;
                                      //     if (snapshot.hasData) {
                                      //       children = <Widget>[
                                      //         TimerCountdown(
                                      //           enableDescriptions: false,
                                      //           spacerWidth: 4,
                                      //           format: CountDownTimerFormat
                                      //               .minutesSeconds,
                                      //           endTime: DateTime.now().add(
                                      //             Duration(
                                      //               // minutes: timeMinute,
                                      //               // seconds: timeSecond,
                                      //               minutes: timeMinute,
                                      //               seconds: timeSecond,
                                      //             ),
                                      //           ),
                                      //           onEnd: () {
                                      //             print("Timer finished");
                                      //             setState(() {
                                      //               outOfTime = true;
                                      //             });
                                      //           },
                                      //         )
                                      //       ];
                                      //     } else if (snapshot.hasError) {
                                      //       children = <Widget>[];
                                      //     } else {
                                      //       children = const <Widget>[];
                                      //     }
                                      //     return Center(
                                      //       child: Column(
                                      //         mainAxisAlignment:
                                      //             MainAxisAlignment.center,
                                      //         children: children,
                                      //       ),
                                      //     );
                                      //   },
                                      // ),
                                    ),
                                    // Text(" ${context.t.minute}"),
                                  ],
                                )
                              :
                              // Timeout
                              Text(
                                  context.t
                                      .theSpecifiedTimeHasExpiredPleaseGetNewCode,
                                  style: TextStyle(color: Colors.red),
                                ),

                          const SizedBox(height: 10.0),

                          // Resend OTP
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "${context.t.youDidNotReceiveAnOTPcode}",
                                style: const TextStyle(color: Colors.grey),
                              ),
                              // InkWell(
                              //   onTap: () async {
                              //     // * Resend OTP
                              //     await resendOTP();
                              //   },
                              //   child: Text(
                              //     context.t.resendOTP,
                              //     style: TextStyle(
                              //         color: mainColor,
                              //         decoration: TextDecoration.underline),
                              //   ),
                              // ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () async {
                                  // * Resend OTP
                                  await resendOTP();
                                },
                                child: Text(
                                  context.t.resendOTP,
                                  style: TextStyle(
                                      color: mainColor,
                                      decoration: TextDecoration.underline),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10.0),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            BlocBuilder<OtpCubit, OtpState>(
              builder: (context, state) {
                printLoggerDev("OtpCubit : load");
                return Container(
                  margin: EdgeInsets.only(bottom: 30.0),
                  child: EasyButton(
                    idleStateWidget: Text(
                      context.t.confirm,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                    loadingStateWidget: const CircularProgressIndicator(
                      strokeWidth: 3.0,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.white,
                      ),
                    ),
                    useEqualLoadingStateWidgetDimension: true,
                    useWidthAnimation: false,
                    width: 280.0,
                    height: 40.0,
                    borderRadius: 40.0,
                    elevation: 2.0,
                    contentGap: 6.0,
                    buttonColor: confirmAction && outOfTime == false
                        ? buttonColor
                        : buttonColor.withOpacity(.5),
                    onPressed: confirmAction && outOfTime == false
                        ? () async {
                            // After [onPressed], it will trigger animation running backwards, from end to beginning
                            printLoggerDev("codeOtp : $codeOtp");
                            //* Verify code
                            verifyOTP();
                            // * Loading
                            await Future.delayed(
                                const Duration(milliseconds: 2000), () => 42);

                            return () {
                              // Optional returns is returning a VoidCallback that will be called
                              // after the animation is stopped at the beginning.
                              // A best practice would be to do time-consuming task in [onPressed],
                              // and do page navigation in the returned VoidCallback.
                              // So that user won't missed out the reverse animation.
                            };
                          }
                        : null,
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
