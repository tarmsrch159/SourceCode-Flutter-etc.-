import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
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
import '../../../../base/helper/email_helper.dart';
import '../../../../base/linear_gradient_data.dart';
import '../../../../base/pref_data.dart';
import '../../../../base/resizer/fetch_pixels.dart';
import '../../../../base/service_locator.dart';
import '../../../../base/widget_utils.dart';
import '../../../../gen/strings.g.dart';
import '../../../../repo/repository.dart';
import '../../../../services/api/api_threads.dart';
import '../../../../services/api/shared/api_shared_threads.dart';
import '../../../cubit/cubit_kyc_verify/kyc_verify_cubit.dart';
import '../../../data/data_file.dart';
import '../../../models/merkle/model_login.dart';
import '../../../models/merkle/model_request_verlify_email.dart';
import '../../../models/merkle/shared/model_profile.dart';
import '../../../models/model_price_alert.dart';
import '../../../routes/app_routes.dart';
import '../../../view_models/view_models.dart';
import '../../appbar/appbar_widget.dart';

class KycEmailOtpVerifyScreen extends StatefulWidget {
  const KycEmailOtpVerifyScreen({Key? key}) : super(key: key);

  @override
  State<KycEmailOtpVerifyScreen> createState() =>
      _KycEmailOtpVerifyScreenState();
}

class _KycEmailOtpVerifyScreenState extends State<KycEmailOtpVerifyScreen>
    with TickerProviderStateMixin {
  void finishView() {
    Constant.closeApp();
  }

  void backToPrev() {
    Constant.backToPrev(context);
  }

  TextEditingController emailController = TextEditingController();
  FocusNode emailFocusNode = FocusNode();
  Color borderColorEmailTextField = borderColor;
  String textEmailValid = "Please enter valid email address";
  bool validateEmail = false;
  bool verificationCode = false;
  final vm = NavigationService.navigatorKey.currentContext!.watch<ViewModel>();
  bool agree = false;
  String? image;
  String? code;

  late AnimationController _controller;
  int levelClock = 0;

  bool visibleClick = true;
  bool animateLoading = false;

  List<ModelPriceAlert> priceAlertLists = DataFile.priceAlertList;

  Future<void> doSomeAsyncStuff() async {
    image = await PrefData.getImage();
    code = await PrefData.getCode();
  }

  FocusNode myFocusNode = FocusNode();
  Color color = borderColor;

  var horspace = FetchPixels.getPixelHeight(20);

  @override
  void initState() {
    if (!mounted) false;

    setState(() {
      levelClock = 180;
    });

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    Future(() async {
      // ModelProfile profile = await ApiSharedThreads().getProfileThreads();
      // log("profile : ${profile.toJson()}");

      // String emailText = profile.email ?? "";
      // emailController.text = emailText;
      setState(() {});
    });

    super.initState();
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
        color: Colors.white,
        border: Border(
          // top: BorderSide(
          //     width: FetchPixels.getPixelHeight(0), color: Colors.white),
          // left: BorderSide(
          //     width: FetchPixels.getPixelHeight(0), color: Colors.white),
          // right: BorderSide(
          //     width: FetchPixels.getPixelHeight(0), color: Colors.white),
          bottom: BorderSide(
              width: FetchPixels.getPixelHeight(1), color: merkleBlueColor),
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
      resizeToAvoidBottomInset: false,
      appBar: appbarWidget(
        // title: getCustomFont("Know your Customer", 22, Colors.white, 1,
        //     fontWeight: FontWeight.w700, textAlign: TextAlign.center),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            getVerSpace(FetchPixels.getPixelHeight(4)),
            // * Know your Customer
            getCustomFont(context.t.knowYourCustomer, 22, Colors.white, 1,
                fontWeight: FontWeight.w700),
            getVerSpace(FetchPixels.getPixelHeight(4)),
            // * 1/7 ยืนยันอีเมล
            getCustomFont(
                "1/${BlocProvider.of<KycVerifyCubit>(context, listen: true).totalStep} ${context.t.confirmEmail}",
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
                    //   horizontal: FetchPixels.getPixelHeight(20),
                    // ),
                    children: [
                      getVerSpace(FetchPixels.getPixelHeight(20)),
                      SizedBox(
                          child: Center(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            getSvgImage("merkle/bg_frame.svg"),
                            getSvgImage("merkle/bg_frame_mobile.svg"),
                          ],
                        ),
                      )),
                      getVerSpace(FetchPixels.getPixelHeight(20)),
                      getCustomFont(context.t.addYourEmail, 18,
                          Repository.darkGreenWhiteColor(context), 1,
                          fontWeight: FontWeight.w700,
                          textAlign: TextAlign.center),
                      getVerSpace(FetchPixels.getPixelHeight(20)),
                      //Email TextField
                      emailTextField(),
                      if (validateEmail) ...[
                        getVerSpace(FetchPixels.getPixelHeight(5)),
                        getCustomFont(textEmailValid, 15, Colors.red, 1,
                            fontWeight: FontWeight.w400,
                            textAlign: TextAlign.start),
                      ],
                      // getDefaultTextFiledWithLabelOnChange(
                      //     isBackgroundColor: true,
                      //     bgColor: Colors.transparent,
                      //     context,
                      //     context.t.email,
                      //     emailController,
                      //     isEnable: false,
                      //     height: FetchPixels.getPixelHeight(60),
                      //     onChangedFunction: (value) {
                      //   setState(() {});
                      // }),

                      // getVerSpace(FetchPixels.getPixelHeight(10)),
                      // sendOtpButton(context),
                      getVerSpace(FetchPixels.getPixelHeight(20)),
                      // getVerSpace(FetchPixels.getPixelHeight(500)),
                      getPaddingWidget(
                        EdgeInsets.symmetric(
                            horizontal: FetchPixels.getPixelHeight(0)),
                        getMultilineCustomFont(
                            context.t.enteryouremailtoverifyyouraccount,
                            15,
                            merkleGrey40Color,
                            fontWeight: FontWeight.w400,
                            textAlign: TextAlign.center,
                            txtHeight: FetchPixels.getPixelHeight(1.3)),
                      ),
                      if (kDebugMode) ...[
                        InkWell(
                          onTap: () {
                            // emailController.text =
                            //     "222acceptable@awgarstone.com";
                            // emailController.text = "nattapong.n@unigainfo.com";
                            // emailController.text = "tawatchai.h1994@gmail.com";
                            emailController.text =
                                "programmer.test.th@gmail.com";
                            // passwordController.text = "Qwer1234!";
                            setState(() {});
                          },
                          child: getCustomFont("ทดสอบ", 15, textMerkleColor, 1,
                              fontWeight: FontWeight.w600,
                              textAlign: TextAlign.end),
                          // child: getCustomLinearGradientFont("Forgot Password?", 15, 1,
                          //     fontWeight: FontWeight.w600, textAlign: TextAlign.end),
                        ),
                      ],

                      // AnimationLimiter(
                      //   child: Column(
                      //     children: AnimationConfiguration.toStaggeredList(
                      //       duration: const Duration(milliseconds: 200),
                      //       childAnimationBuilder: (widget) => SlideAnimation(
                      //         horizontalOffset: 44.0,
                      //         child: FadeInAnimation(child: widget),
                      //       ),
                      //       children: [
                      //         getVerSpace(FetchPixels.getPixelHeight(190)),
                      //         nextStepButton(),
                      //       ],
                      //     ),
                      //   ),
                      // ),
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

  Widget emailTextField() {
    return Focus(
      onFocusChange: (hasFocus) {
        // _checkFields();
        // // print("hasFocus : ${hasFocus}");
        if (hasFocus) {
          setState(() {
            borderColorEmailTextField = blueColor;
            emailFocusNode.canRequestFocus = true;
          });
        } else {
          setState(() {
            borderColorEmailTextField = borderColor;
            emailFocusNode.canRequestFocus = false;
            // FocusScope.of(context).unfocus();
          });
        }
      },
      child: Container(
        height: FetchPixels.getPixelHeight(60),
        margin: EdgeInsets.zero,
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
            color: Repository.darkBlackWhiteColor(context),
            border: Border.all(
                color: borderColorEmailTextField,
                width: FetchPixels.getPixelHeight(1)),
            borderRadius:
                BorderRadius.circular(FetchPixels.getPixelHeight(12))),
        child: MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaleFactor: FetchPixels.getTextScale()),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  // inputFormatters: inputFormatters,
                  // keyboardType: keyboardType,
                  maxLines: 1,
                  controller: emailController,
                  obscuringCharacter: "*",
                  autofocus: false,
                  // obscureText: ispass,
                  showCursor: true,
                  focusNode: emailFocusNode,

                  onChanged: (String val) {
                    print("$val");

                    // hasUppercase = val.contains(RegExp(r'[A-Z]'));
                    // hasDigits = val.contains(RegExp(r'[0-9]'));
                    // hasSpecialCharacters =
                    //     val.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
                    // hasLowercase = val.contains(RegExp(r'[a-z]'));
                    // _checkFields();
                    setState(() {});

                    // validateValue();
                  },

                  style: TextStyle(
                      color: Repository.darkgrey40WhiteColor(context),
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      fontFamily: Constant.fontsFamily),
                  decoration: InputDecoration(
                      contentPadding: EdgeInsets.all(10),
                      border: InputBorder.none,
                      hintText: 'กรุณากรอกข้อมูล',
                      hintStyle: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          fontFamily: Constant.fontsFamily)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget nextStepButton() {
    return vm.isDark == true
        ? ButtonLoadingWidget(
            visibleClick: visibleClick,
            animateLoading: animateLoading,
            widget: getButton(
              context, font_Green, context.t.next,
              Colors.black,
              () async {
                setState(() {
                  validateEmail = emailController.text.isEmpty;
                });

                String formattEmail =
                    EmailHelper().validateEmail(emailController.text) ?? "";
                print("formattEmail.isNotEmpty : ${formattEmail.isNotEmpty}");

                if (formattEmail.isNotEmpty) {
                  validateEmail = true;
                  textEmailValid = formattEmail;

                  setState(() {});
                  return false;
                } else {
                  validateEmail = false;
                  textEmailValid = "";

                  visibleClick = false;
                  animateLoading = !animateLoading;
                  setState(() {});

                  await Future.delayed(Duration(milliseconds: 400));

                  visibleClick = true;
                  animateLoading = !animateLoading;
                  setState(() {});

                  Constant.sendToNext(context, Routes.kycEmailOtpPincodeRoute,
                      arguments: {"email": emailController.text});

                  setState(() {});
                }

                if (!validateEmail) {}
              },
              16,
              isBorder: true,
              borderColor: merklefontGreen,
              borderWidth: 1.5,
              weight: FontWeight.w600,
              buttonHeight: FetchPixels.getPixelHeight(60),
              borderRadius:
                  BorderRadius.circular(FetchPixels.getPixelHeight(15)),
              // buttonHeight: FetchPixels.getPixelHeight(60)
            ),
          )
        : ButtonLoadingWidget(
            visibleClick: visibleClick,
            animateLoading: animateLoading,
            widget: getLinearGradientButton(
              context,
              // * Next
              context.t.next,
              Colors.white,
              () async {
                setState(() {
                  validateEmail = emailController.text.isEmpty;
                });

                String formattEmail =
                    EmailHelper().validateEmail(emailController.text) ?? "";
                print("formattEmail.isNotEmpty : ${formattEmail.isNotEmpty}");

                if (formattEmail.isNotEmpty) {
                  validateEmail = true;
                  textEmailValid = formattEmail;

                  setState(() {});
                  return false;
                } else {
                  validateEmail = false;
                  textEmailValid = "";

                  visibleClick = false;
                  animateLoading = !animateLoading;
                  setState(() {});

                  await Future.delayed(Duration(milliseconds: 400));

                  visibleClick = true;
                  animateLoading = !animateLoading;
                  setState(() {});

                  Constant.sendToNext(context, Routes.kycEmailOtpPincodeRoute,
                      arguments: {"email": emailController.text});

                  setState(() {});
                }

                if (!validateEmail) {}
              },
              16,
              weight: FontWeight.w600,
              borderRadius:
                  BorderRadius.circular(FetchPixels.getPixelHeight(15)),
              buttonHeight: FetchPixels.getPixelHeight(60),
              isLinearGradient: true,
              linearGradient: emailController.text.isEmpty
                  ? linearDisableGradientBnt
                  : linearGradientBnt,
            ),
          );
    // return getLinearGradientButton(
    //   context,
    //   "Next",
    //   Colors.white,
    //   () {
    //     setState(() {
    //       validateEmail = emailController.text.isEmpty;
    //     });

    //     String formattEmail =
    //         EmailHelper().validateEmail(emailController.text) ?? "";
    //     print("formattEmail.isNotEmpty : ${formattEmail.isNotEmpty}");
    //     if (formattEmail.isNotEmpty) {
    //       validateEmail = true;
    //       textEmailValid = formattEmail;
    //       setState(() {});
    //       return false;
    //     } else {
    //       validateEmail = false;
    //       textEmailValid = "";
    //       setState(() {});
    //     }
    //     Constant.sendToNext(context, Routes.kycEmailOtpVerify2Screen);
    //   },
    //   16,
    //   weight: FontWeight.w600,
    //   borderRadius: BorderRadius.circular(FetchPixels.getPixelHeight(15)),
    //   buttonHeight: FetchPixels.getPixelHeight(60),
    //   isLinearGradient: true,
    //   linearGradient: linearGradientBnt,
    // );
  }

  Widget sendOtpButton(BuildContext context) {
    return getBorderLinearGradientButton(
      context,
      Colors.white,
      "Send OTP",
      () {
        setState(() {
          validateEmail = emailController.text.isEmpty;
        });
        if (!validateEmail) {
          setState(() {
            verificationCode = true;
          });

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
          // Constant.sendToNext(context, Routes.homeScreenRoute);
        }
      },
      16,
      weight: FontWeight.w600,
      borderRadius: BorderRadius.circular(FetchPixels.getPixelHeight(15)),
      buttonHeight: FetchPixels.getPixelHeight(60),
      isBorder: true,
      borderColor: Colors.white,
      borderWidth: FetchPixels.getPixelHeight(2),
      linearGradient: linearGradientBnt,
    );
  }
}
