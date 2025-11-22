import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:pinput/pinput.dart';

import '../../../../base/app/view/base_screen.dart';
import '../../../../base/app/widget/button_loading_widget.dart';
import '../../../../base/app/widget/countdown.dart';
import '../../../../base/color_data.dart';
import '../../../../base/constant.dart';
import '../../../../base/linear_gradient_data.dart';
import '../../../../base/pref_data.dart';
import '../../../../base/resizer/fetch_pixels.dart';
import '../../../../base/widget_utils.dart';
import '../../../../gen/strings.g.dart';
import '../../../../repo/repository.dart';
import '../../../../services/api/api_threads.dart';
import '../../../cubit/cubit_kyc_verify/kyc_verify_cubit.dart';
import '../../../data/data_file.dart';
import '../../../models/merkle/model_login.dart';
import '../../../models/merkle/model_request_verlify_email.dart';
import '../../../models/model_price_alert.dart';
import '../../../routes/app_routes.dart';
import '../../appbar/appbar_widget.dart';

class KycEmailOtpPincodeScreen extends StatefulWidget {
  const KycEmailOtpPincodeScreen({Key? key}) : super(key: key);

  @override
  State<KycEmailOtpPincodeScreen> createState() =>
      _KycEmailOtpPincodeScreenState();
}

class _KycEmailOtpPincodeScreenState extends State<KycEmailOtpPincodeScreen>
    with TickerProviderStateMixin {
  void finishView() {
    Constant.closeApp();
  }

  void backToPrev() {
    Constant.backToPrev(context);
  }

  TextEditingController otpController = TextEditingController();

  bool visibleClick = true;
  bool animateLoading = false;

  bool validateOtp = false;
  String? image;
  String? code;

  bool start = false;

  late AnimationController _controller;
  int levelClock = 60;

  List<ModelPriceAlert> priceAlertLists = DataFile.priceAlertList;

  Future<void> doSomeAsyncStuff() async {
    image = await PrefData.getImage();
    code = await PrefData.getCode();
  }

  FocusNode myFocusNode = FocusNode();
  Color color = borderColor;

  var horspace = FetchPixels.getPixelHeight(20);

  String email = "";
  String refCode = "";
  DateTime expireDate = DateTime.now();

  int diffSeconds = 0;

  DateTime getNextDeadline(DateTime now) {
    final todaysDeadline = DateTime(now.year, now.month, now.day, 16, 30);

    if (now.isBefore(todaysDeadline)) {
      return todaysDeadline;
    }

    return todaysDeadline.add(Duration(days: 1));
  }

  int visibleCharacters = 5;

  String hiddenEmail = "";

  @override
  void initState() {
    if (!mounted) false;

    Future.delayed(Duration.zero, () async {
      final arg = (ModalRoute.of(context)?.settings.arguments ??
          <String, dynamic>{}) as Map;
      debugPrint("KycEmailOtpPincodeScreen arguments arg : $arg");
      email = arg.containsKey("email") ? arg["email"] : "";
      var getPass = email;
      hiddenEmail = getPass.split("@").first.substring(0, visibleCharacters) +
          ('*' * (email.length - 15));
      hiddenEmail = "${hiddenEmail}@${getPass.split("@").last}";
      print(getPass.split("@").first);

      setState(() {});
      // * Send verification
      sendVerificationCode(email);
    });

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    // setState(() {
    //   levelClock = 180;
    // });

    // _controller = AnimationController(
    //   vsync: this,
    //   duration: const Duration(milliseconds: 500),
    // );

    // Future.delayed(Duration(milliseconds: 1000), () {
    //   _controller = AnimationController(
    //       vsync: this,
    //       duration: Duration(
    //           seconds:
    //               levelClock) // gameData.levelClock is a user entered number elsewhere in the applciation
    //       )
    //     ..repeat();

    //   _controller.forward();
    //   setState(() {});
    // });

    super.initState();
  }

  Future<void> sendVerificationCode(email) async {
    // * verify email

    // * Fetch api verify email
    ModelLoginEmail params = ModelLoginEmail(
      email: email,
      password: "",
    );

    // *  api verify email
    ModelRequestVerifyEmail verifyData =
        await ApiThreads().verifyEmailThreads(params);

    // expireDate = verifyData.expireDate!;

    // // * Diff time exprired
    // var startTime = DateTime.now();
    // diffSeconds = expireDate.difference(startTime).inSeconds;
    diffSeconds = verifyData.expireSecond!;

    print("diffSeconds : $diffSeconds");
    if (diffSeconds > 0) {
      setState(() {
        start = true;
        levelClock = diffSeconds;
      });
    } else {
      setState(() {});
    }

    Future.delayed(Duration(milliseconds: 1000), () {
      _controller = AnimationController(
          vsync: this,
          duration: Duration(
              seconds:
                  levelClock) // gameData.levelClock is a user entered number elsewhere in the applciation
          )
        ..repeat();

      _controller.forward();
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: FetchPixels.getPixelHeight(30),
      height: FetchPixels.getPixelHeight(60),
      margin: EdgeInsets.symmetric(horizontal: FetchPixels.getPixelWidth(5)),
      textStyle: TextStyle(
        fontSize: FetchPixels.getPixelHeight(34),
        color: merkleTealColor,
        fontWeight: FontWeight.w700,
      ),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border(
          // top: BorderSide(
          //     width: FetchPixels.getPixelHeight(0), color: Colors.white),
          // left: BorderSide(
          //     width: FetchPixels.getPixelHeight(0), color: Colors.white),
          // right: BorderSide(
          //     width: FetchPixels.getPixelHeight(0), color: Colors.white),
          bottom: BorderSide(
              width: FetchPixels.getPixelHeight(1),
              color: Repository.darkGreenBlueColor(context)),
        ),
        // border: Border.all(
        //   color: color,
        //   width: FetchPixels.getPixelHeight(1),
        // ),
        // borderRadius: BorderRadius.circular(
        //   FetchPixels.getPixelHeight(1),
        // ),
      ),
    );
    return BaseScreen(
      resizeToAvoidBottomInset: true,
      appBar: appbarWidget(
        // title: getCustomFont("Know your Customer", 22, Colors.white, 1,
        //     fontWeight: FontWeight.w700, textAlign: TextAlign.center),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            getVerSpace(FetchPixels.getPixelHeight(4)),
            getCustomFont(context.t.knowYourCustomer, 22, Colors.white, 1,
                fontWeight: FontWeight.w700),
            getVerSpace(FetchPixels.getPixelHeight(4)),
            getCustomFont(
                "1/${BlocProvider.of<KycVerifyCubit>(context, listen: true).totalStep} ยืนยันอีเมล",
                15,
                Colors.white,
                1,
                fontWeight: FontWeight.w400),
          ],
        ),
        leading: IconButton(
          onPressed: () {
            backToPrev();
          },
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),
      ),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            color: Repository.primaryScreenColor(context),
          ),
          child: getPaddingWidget(
            EdgeInsets.symmetric(horizontal: horspace),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: ListView(
                    primary: true,
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    // padding: EdgeInsets.symmetric(
                    //     horizontal: FetchPixels.getPixelHeight(20)),
                    children: [
                      getVerSpace(FetchPixels.getPixelHeight(20)),
                      SizedBox(
                          child: Center(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            getSvgImage("merkle/bg_frame.svg"),
                            getSvgImage("merkle/bg_frame_mobile_bro.svg"),
                          ],
                        ),
                      )),
                      getVerSpace(FetchPixels.getPixelHeight(20)),
                      AnimationLimiter(
                        child: Column(
                          children: AnimationConfiguration.toStaggeredList(
                            duration: const Duration(milliseconds: 200),
                            childAnimationBuilder: (widget) => SlideAnimation(
                              horizontalOffset: 44.0,
                              child: FadeInAnimation(child: widget),
                            ),
                            children: [
                              getCustomFont(
                                  context.t.entertheverificationCode,
                                  18,
                                  Repository.darkGreenWhiteColor(context),
                                  1,
                                  fontWeight: FontWeight.w700,
                                  textAlign: TextAlign.center),

                              getVerSpace(FetchPixels.getPixelHeight(10)),
                              getCustomFont(
                                  context.t.enterTheOTPsendtoyouremail,
                                  15,
                                  Repository.darkConfirmWhiteGreyColor(context),
                                  1,
                                  fontWeight: FontWeight.w400,
                                  textAlign: TextAlign.center),
                              getVerSpace(FetchPixels.getPixelHeight(10)),
                              getCustomFont(hiddenEmail, 15, merkleBlueColor, 1,
                                  fontWeight: FontWeight.w700,
                                  textAlign: TextAlign.center),
                              getVerSpace(FetchPixels.getPixelHeight(10)),
                              Focus(
                                onFocusChange: (hasFocus) {
                                  if (hasFocus) {
                                    setState(() {
                                      color = blueColor;
                                      myFocusNode.canRequestFocus = true;
                                    });
                                  } else {
                                    setState(() {
                                      color = borderColor;
                                      myFocusNode.canRequestFocus = false;
                                    });
                                  }
                                },
                                child: Pinput(
                                  controller: otpController,
                                  length: 6,
                                  defaultPinTheme: defaultPinTheme,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  focusNode: myFocusNode,
                                  pinputAutovalidateMode:
                                      PinputAutovalidateMode.onSubmit,
                                  showCursor: true,
                                  onCompleted: (pin) {},
                                  mainAxisAlignment: MainAxisAlignment.center,
                                ),
                              ),

                              if (validateOtp) ...[
                                getVerSpace(FetchPixels.getPixelHeight(5)),
                                getCustomFont(context.t.invalidcode, 13,
                                    merkleErrorColor, 1,
                                    fontWeight: FontWeight.w400,
                                    textAlign: TextAlign.center),
                              ],

                              getVerSpace(FetchPixels.getPixelHeight(20)),
                              // Container(
                              //   alignment: Alignment.center,
                              //   child: getRichText(
                              //       "Ref : ",
                              //       merkleTealColor,
                              //       FontWeight.w400,
                              //       16,
                              //       "DBA7AF",
                              //       merkleBlueColor,
                              //       FontWeight.w600,
                              //       16,
                              //       ""),
                              // ),
                              // getVerSpace(FetchPixels.getPixelHeight(10)),
                              CountdownEmailConfirm(
                                start: start,
                                animation: StepTween(
                                  begin:
                                      levelClock, // THIS IS A USER ENTERED NUMBER
                                  end: 0,
                                ).animate(_controller),
                              ),
                              // getMultilineCustomFont(
                              //   "Your OTP will expire in 00:59 minutes. \n Please enter the code promptly.",
                              //   15,
                              //   merkleGrey40Color,
                              //   fontWeight: FontWeight.w400,
                              //   textAlign: TextAlign.center,
                              //   txtHeight: FetchPixels.getPixelHeight(1.3),
                              // ),
                              getVerSpace(FetchPixels.getPixelHeight(20)),
                              // getVerSpace(FetchPixels.getPixelHeight(220)),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  getCustomFont(
                                      context.t.didntrecieveOTPcode,
                                      15,
                                      Repository.darkConfirmWhiteGreyColor(
                                          context),
                                      1,
                                      fontWeight: FontWeight.w400,
                                      textAlign: TextAlign.center),
                                  GestureDetector(
                                    onTap: () async {
                                      // Constant.sendToNext(context, Routes.signUpRoutes);
                                      await sendVerificationCode(email);
                                    },
                                    child: getCustomFont(
                                        context.t.resend,
                                        15,
                                        Repository.darkGreenBlueColor(context),
                                        1,
                                        fontWeight: FontWeight.w600),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                nextStepButton(),
                getVerSpace(FetchPixels.getPixelHeight(20)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget nextStepButton() {
    return ButtonLoadingWidget(
        visibleClick: visibleClick,
        animateLoading: animateLoading,
        widget: getLinearGradientButton(
          context,
          "Confirm",
          Colors.white,
          () async {
            print(
                "otpController : ${otpController.length} : ${otpController.text}");

            if (diffSeconds > 0 && otpController.length == 6) {
              visibleClick = false;
              animateLoading = !animateLoading;
              setState(() {});

              // *

              await Future.delayed(Duration(milliseconds: 400));

              validateOtp = false;
              // * Submit verify email
              var verifyEmail = await ApiThreads()
                  .submitVerifyEmailThreads(pin: "${otpController.text}");

              // * restore btn
              visibleClick = true;
              animateLoading = !animateLoading;
              setState(() {});

              // * Kyc liveness
              if (verifyEmail == null) {
                Constant.sendToNext(context, Routes.kycLivenessScreen,
                    arguments: {"emailVerifyPage": true});
              }
            } else {
              validateOtp = true;
            }
            setState(() {});
          },
          16,
          weight: FontWeight.w600,
          borderRadius: BorderRadius.circular(FetchPixels.getPixelHeight(15)),
          buttonHeight: FetchPixels.getPixelHeight(60),
          isLinearGradient: true,
          linearGradient: (diffSeconds > 0 && otpController.length == 6)
              ? linearGradientBnt
              : linearDisableGradientBnt,
        ));
    // return getLinearGradientButton(
    //   context,
    //   "Confirm",
    //   Colors.white,
    //   () {
    //     print(
    //         "otpController : ${otpController.length} : ${otpController.text}");

    //     if (diffSeconds > 0 && otpController.length == 6) {
    //       validateOtp = false;
    //       Constant.sendToNext(context, Routes.kycLivenessScreen);
    //     } else {
    //       validateOtp = true;
    //     }
    //     setState(() {});
    //   },
    //   16,
    //   weight: FontWeight.w600,
    //   borderRadius: BorderRadius.circular(FetchPixels.getPixelHeight(15)),
    //   buttonHeight: FetchPixels.getPixelHeight(60),
    //   isLinearGradient: true,
    //   linearGradient: (diffSeconds > 0 && otpController.length == 6)
    //       ? linearGradientBnt
    //       : linearDisableGradientBnt,
    // );
  }
}
