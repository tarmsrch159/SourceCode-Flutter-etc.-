import 'package:Merkle/base/app/view/base_screen.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

import '../../../../base/color_data.dart';
import '../../../../base/constant.dart';
import '../../../../base/linear_gradient_data.dart';
import '../../../../base/resizer/fetch_pixels.dart';
import '../../../../base/widget_utils.dart';
import '../../appbar/appbar_widget.dart';

class BuyQrStepper extends StatefulWidget {
  const BuyQrStepper({super.key});

  @override
  State<BuyQrStepper> createState() => _BuyQrStepperState();
}

class _BuyQrStepperState extends State<BuyQrStepper> {
  var horspace = FetchPixels.getPixelWidth(20.0);
  void backToPrev() {
    Constant.backToPrev(context);
  }

  int currentStep = 0;
  bool hide = false;

  //* scrollController
  bool isShowAccept = false;
  final ScrollController _listviewScrollController = ScrollController();
  ScrollController? _scrollController;

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
        appBar: appbarWidget(
          leading: IconButton(
            onPressed: () {
              backToPrev();
            },
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.white,
            ),
          ),
          title: getCustomFont("รายละเอียดกองทุน", 22, Colors.white, 1,
              fontWeight: FontWeight.w700, textAlign: TextAlign.center),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            color: Colors.white,
          ),
          child: getPaddingWidget(
              EdgeInsets.symmetric(horizontal: horspace),
              Column(
                children: [
                  Expanded(
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        canvasColor: Colors.white,
                      ),
                      child: Stepper(
                        // physics: ClampingScrollPhysics(),
                        controller: _scrollController,
                        elevation: 0,
                        controlsBuilder:
                            (BuildContext ctx, ControlsDetails dtl) {
                          return currentStep > 0
                              ? const SizedBox()
                              : const SizedBox();
                        },
                        currentStep: currentStep,
                        connectorColor:
                            MaterialStateProperty.all(merkleTealColor),
                        type: StepperType.horizontal,
                        onStepTapped: (step) => tapped(step),
                        onStepContinue: continued,
                        onStepCancel: cancel,
                        steps: <Step>[
                          firstStep(),
                          secondStep(),
                          secondStepMockup(),
                          thirdStep()
                        ],
                      ),
                    ),
                  ),
                  getLinearGradientButton(
                    context,
                    'ต่อไป',
                    Colors.white,
                    () {
                      continued();
                    },
                    16,
                    weight: FontWeight.w600,
                    borderRadius:
                        BorderRadius.circular(FetchPixels.getPixelHeight(15)),
                    buttonHeight: FetchPixels.getPixelHeight(60),
                    isLinearGradient: true,
                    linearGradient: linearGradientBnt,
                  ),
                  getVerSpace(FetchPixels.getPixelHeight(16.0)),
                ],
              )),
        ));
  }

  Step firstStep() {
    return Step(
      title: const Text(''),
      label: getCustomFont('Confirm QR', 13, Colors.black, 2,
          fontWeight: FontWeight.w400, textAlign: TextAlign.center),
      content: Column(
        children: <Widget>[
          Stack(
            children: [
              Container(
                height: FetchPixels.getPixelHeight(520),
                decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                          color: shadowColor,
                          blurRadius: 15,
                          offset: const Offset(0, 10))
                    ],
                    color: Colors.white,
                    // border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.all(Radius.circular(10.0))),
                child: getPaddingWidget(
                    EdgeInsets.symmetric(horizontal: horspace),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            getCustomLinearGradientFont('ชำระเงิน', 24, 2,
                                fontWeight: FontWeight.w800),
                          ],
                        ),
                        getCustomFont('ยอดที่ต้องชำระ ', 16, Colors.black, 2,
                            fontWeight: FontWeight.w400,
                            textAlign: TextAlign.center),
                        getRichText(
                            '10,000',
                            merkleBlueColor,
                            FontWeight.w800,
                            24,
                            'บาท',
                            merkleBlueColor,
                            FontWeight.w800,
                            24,
                            ''),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        getRichText(
                            'OrderID :',
                            merkleTealColor,
                            FontWeight.w400,
                            13,
                            '1111111',
                            merkleBlueColor,
                            FontWeight.w400,
                            13,
                            ''),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        getCustomFont(
                            '------------------------------------------------',
                            16,
                            Colors.black,
                            1,
                            fontWeight: FontWeight.w400,
                            textAlign: TextAlign.center),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        getCustomFont('สแกน QR Code เพื่อชำระเงิน', 16,
                            merkleBlueColor, 2,
                            fontWeight: FontWeight.w600,
                            textAlign: TextAlign.center),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        getAssetImage('merkle/qrcode_buy_qr_png.png',
                            width: FetchPixels.getPixelWidth(160),
                            height: FetchPixels.getPixelHeight(160.0)),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            getCustomFont(
                                'Download QR code', 15, merkleBlueColor, 2,
                                fontWeight: FontWeight.w400,
                                textAlign: TextAlign.center),
                            getSvgImage('merkle/download_buy_qr.svg')
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        getRichText(
                            'QR Code จะหมดอายุตอน ',
                            grey40,
                            FontWeight.w400,
                            15,
                            '23:59',
                            merkleBlueColor,
                            FontWeight.w400,
                            15,
                            'ของวันนี้'),
                      ],
                    )),
              ),
              Positioned(
                  bottom: 0,
                  right: 0,
                  child: getSvgImage('merkle/CoinGraphic.svg',
                      width: FetchPixels.getPixelWidth(262),
                      height: FetchPixels.getPixelHeight(281)))
            ],
          )
        ],
      ),
      isActive: currentStep >= 0,
      state: currentStep >= 0 ? StepState.complete : StepState.disabled,
    );
  }

  Step secondStep() {
    return Step(
      title: const Text(''),
      label: getCustomFont(
        'อนุมัติ',
        13,
        Colors.black,
        2,
        fontWeight: FontWeight.w400,
        textAlign: TextAlign.center,
      ),
      content: Column(
        children: <Widget>[
          Stack(
            children: [
              Container(
                height: FetchPixels.getPixelHeight(520),
                decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                          color: shadowColor,
                          blurRadius: 15,
                          offset: const Offset(0, 10))
                    ],
                    color: Colors.white,
                    // border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.all(Radius.circular(10.0))),
                child: getPaddingWidget(
                    EdgeInsets.symmetric(horizontal: horspace),
                    Column(
                      children: [
                        getVerSpace(FetchPixels.getPixelHeight(24.0)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            getCustomLinearGradientFont('อนุมัติ', 24, 2,
                                fontWeight: FontWeight.w800),
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(24.0)),
                        Column(
                          children: [
                            getCustomLinearGradientFont(
                                'M-BLOCK', 22, fontWeight: FontWeight.w700, 2),
                            getCustomFont(
                                "Blockchain Infrastructure",
                                20.0,
                                merkleTealColor,
                                fontWeight: FontWeight.w400,
                                1,
                                textAlign: TextAlign.center)
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        getRichText(
                            'OrderID :',
                            merkleTealColor,
                            FontWeight.w400,
                            13,
                            '1111111',
                            merkleBlueColor,
                            FontWeight.w400,
                            13,
                            ''),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        getCustomFont(
                            '------------------------------------------------',
                            16,
                            Colors.black,
                            1,
                            fontWeight: FontWeight.w400,
                            textAlign: TextAlign.center),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            getCustomLinearGradientFont(
                                'ข้อมูลการชำระเงิน', 16, 2,
                                fontWeight: FontWeight.w600),
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        Column(
                          children: [
                            textBelowCard(
                                'วิธีการชำระ',
                                grey40,
                                14.0,
                                FontWeight.w400,
                                'วันที่ชำระ',
                                grey40,
                                14.0,
                                FontWeight.w400),
                            textBelowCard(
                                'QR Code',
                                Colors.black,
                                16.0,
                                FontWeight.w600,
                                '22/03/2024 14:30',
                                Colors.black,
                                16.0,
                                FontWeight.w600),
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        Column(
                          children: [
                            textBelowCard(
                                'จำนวนเงิน',
                                grey40,
                                14.0,
                                FontWeight.w400,
                                'สกุลเงิน',
                                grey40,
                                14.0,
                                FontWeight.w400),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                getRichText(
                                    '10,000.00',
                                    Colors.black,
                                    FontWeight.w600,
                                    16,
                                    'บาท',
                                    grey40,
                                    FontWeight.w400,
                                    13,
                                    ''),
                                getCustomFont(
                                    'THB',
                                    16,
                                    Colors.black,
                                    fontWeight: FontWeight.w600,
                                    2)
                              ],
                            )
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        Column(
                          children: [
                            textBelowCard(
                                'สถานะ',
                                grey40,
                                14.0,
                                FontWeight.w400,
                                'วันที่มีผล',
                                grey40,
                                14.0,
                                FontWeight.w400),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(
                                      FetchPixels.getPixelWidth(5.0)),
                                  decoration: BoxDecoration(
                                      color: HexColor('#E3FCB9'),
                                      borderRadius: BorderRadius.circular(5)),
                                  child: Row(
                                    children: [
                                      getSvgImage('merkle/approved_buy_qr.svg'),
                                      getHorSpace(FetchPixels.getPixelWidth(8)),
                                      getCustomFont(
                                          'อนุมัติ',
                                          14,
                                          success,
                                          fontWeight: FontWeight.w400,
                                          2)
                                    ],
                                  ),
                                ),
                                getCustomFont(
                                    '22/03/2024 14:30',
                                    16,
                                    Colors.black,
                                    fontWeight: FontWeight.w600,
                                    2)
                              ],
                            )
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                      ],
                    )),
              ),
              Positioned(
                  bottom: 0,
                  right: 0,
                  child: getSvgImage('merkle/CoinGraphic.svg',
                      width: FetchPixels.getPixelWidth(262),
                      height: FetchPixels.getPixelHeight(281)))
            ],
          )
        ],
      ),
      isActive: currentStep >= 0,
      state: currentStep >= 1 ? StepState.complete : StepState.disabled,
    );
  }

  Step secondStepMockup() {
    return Step(
      title: const Text(''),
      label: getCustomFont(
        'ยืนยัน',
        13,
        Colors.black,
        2,
        fontWeight: FontWeight.w400,
        textAlign: TextAlign.center,
      ),
      content: Column(
        children: <Widget>[],
      ),
      isActive: currentStep >= 0,
      state: currentStep >= 1 ? StepState.complete : StepState.disabled,
    );
  }

  Step thirdStep() {
    return Step(
      title: const Text(''),
      label: getCustomFont(
        'ทำรายการสำเร็จ',
        13,
        Colors.black,
        2,
        fontWeight: FontWeight.w400,
        textAlign: TextAlign.center,
      ),
      content: Column(
        children: <Widget>[
          Stack(
            children: [
              Container(
                height: FetchPixels.getPixelHeight(520),
                decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                          color: shadowColor,
                          blurRadius: 15,
                          offset: const Offset(0, 10))
                    ],
                    color: Colors.white,
                    // border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.all(Radius.circular(10.0))),
                child: getPaddingWidget(
                    EdgeInsets.symmetric(horizontal: horspace),
                    Column(
                      children: [
                        getVerSpace(FetchPixels.getPixelHeight(24.0)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            getCustomLinearGradientFont('ทำรายการสำเร็จ', 24, 2,
                                fontWeight: FontWeight.w800),
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(24.0)),
                        Column(
                          children: [
                            getCustomLinearGradientFont(
                                'M-BLOCK', 22, fontWeight: FontWeight.w700, 2),
                            getCustomFont(
                                "Blockchain Infrastructure",
                                20.0,
                                merkleTealColor,
                                fontWeight: FontWeight.w400,
                                1,
                                textAlign: TextAlign.center)
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        getRichText(
                            'OrderID :',
                            merkleTealColor,
                            FontWeight.w400,
                            13,
                            '1111111',
                            merkleBlueColor,
                            FontWeight.w400,
                            13,
                            ''),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        getCustomFont(
                            '------------------------------------------------',
                            16,
                            Colors.black,
                            1,
                            fontWeight: FontWeight.w400,
                            textAlign: TextAlign.center),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            getCustomLinearGradientFont(
                                'ข้อมูลการชำระเงิน', 16, 2,
                                fontWeight: FontWeight.w600),
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        Column(
                          children: [
                            textBelowCard(
                                'วิธีการชำระ',
                                grey40,
                                14.0,
                                FontWeight.w400,
                                'วันที่ชำระ',
                                grey40,
                                14.0,
                                FontWeight.w400),
                            textBelowCard(
                                'QR Code',
                                Colors.black,
                                16.0,
                                FontWeight.w600,
                                '22/03/2024 14:30',
                                Colors.black,
                                16.0,
                                FontWeight.w600),
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        Column(
                          children: [
                            textBelowCard(
                                'จำนวนเงิน',
                                grey40,
                                14.0,
                                FontWeight.w400,
                                'สกุลเงิน',
                                grey40,
                                14.0,
                                FontWeight.w400),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                getRichText(
                                    '10,000.00',
                                    Colors.black,
                                    FontWeight.w600,
                                    16,
                                    'บาท',
                                    grey40,
                                    FontWeight.w400,
                                    13,
                                    ''),
                                getCustomFont(
                                    'THB',
                                    16,
                                    Colors.black,
                                    fontWeight: FontWeight.w600,
                                    2)
                              ],
                            )
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                        Column(
                          children: [
                            textBelowCard(
                                'สถานะ',
                                grey40,
                                14.0,
                                FontWeight.w400,
                                'วันที่มีผล',
                                grey40,
                                14.0,
                                FontWeight.w400),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(
                                      FetchPixels.getPixelWidth(5.0)),
                                  decoration: BoxDecoration(
                                      color: HexColor('#E3FCB9'),
                                      borderRadius: BorderRadius.circular(5)),
                                  child: Row(
                                    children: [
                                      getSvgImage('merkle/approved_buy_qr.svg'),
                                      getHorSpace(FetchPixels.getPixelWidth(8)),
                                      getCustomFont(
                                          'อนุมัติ',
                                          14,
                                          success,
                                          fontWeight: FontWeight.w400,
                                          2)
                                    ],
                                  ),
                                ),
                                getCustomFont(
                                    '22/03/2024 14:30',
                                    16,
                                    Colors.black,
                                    fontWeight: FontWeight.w600,
                                    2)
                              ],
                            )
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                      ],
                    )),
              ),
              Positioned(
                  bottom: 0,
                  right: 0,
                  child: getSvgImage('merkle/CoinGraphic.svg',
                      width: FetchPixels.getPixelWidth(262),
                      height: FetchPixels.getPixelHeight(281)))
            ],
          )
        ],
      ),
      isActive: currentStep >= 0,
      state: currentStep >= 2 ? StepState.complete : StepState.disabled,
    );
  }

  Widget textBelowCard(
    String labelLeft,
    Color labelLeftColor,
    double labelLeftSize,
    FontWeight labelLeftfontWeight,
    String labelRight,
    Color labelRightColor,
    double labelRightSize,
    FontWeight labelRightfontWeight,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        getCustomFont(labelLeft, labelLeftSize, labelLeftColor, 2,
            fontWeight: labelLeftfontWeight),
        getCustomFont(labelRight, labelRightSize, labelRightColor, 2,
            fontWeight: labelRightfontWeight),
      ],
    );
  }

  tapped(int step) {
    setState(() => currentStep = step);
  }

  continued() {
    currentStep < 3 ? setState(() => currentStep += 1) : null;
  }

  cancel() {
    currentStep > 0 ? setState(() => currentStep -= 1) : null;
  }
}

enum StepEnabling { sequential, individual }
