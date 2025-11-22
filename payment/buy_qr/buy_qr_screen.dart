import 'package:Merkle/app/data/data_json_2.dart';
import 'package:Merkle/app/models/merkle/model_paymethod.dart';
import 'package:Merkle/app/view/dialog/bottom_sheet/confirm_buy_qr_bottom_sheet.dart';
import 'package:Merkle/base/app/view/base_screen_chart.dart';
import 'package:Merkle/base/resizer/fetch_pixels.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hexcolor/hexcolor.dart';

import '../../../../base/color_data.dart';
import '../../../../base/constant.dart';
import '../../../../base/linear_gradient_data.dart';
import '../../../../base/widget_utils.dart';
import '../../../models/merkle/model_button_qr.dart';
import '../../appbar/appbar_widget.dart';

class BuyQrScreen extends StatefulWidget {
  const BuyQrScreen({super.key});

  @override
  State<BuyQrScreen> createState() => _BuyQrScreenState();
}

class _BuyQrScreenState extends State<BuyQrScreen> {
  var horspace = FetchPixels.getPixelWidth(20.0);
  void backToPrev() {
    Constant.backToPrev(context);
  }

  List<ItemBuyQr> listButtonBuyQR = [];
  String? selectedButton = "0";

  List<ItemPaymethod> listPaymethod = [];
  String? selectedPaymethod = "0";

  TextEditingController amountController = TextEditingController();

  bool _validateAmount = false;

  String textAmountlValid = "Please enter valid name ";

  final List<String> items = [
    'บาท',
  ];
  String? selectedValue;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    BuyQrButtonModel bottonItems = BuyQrButtonModel.fromJson(DataJson2.BuyQr);
    listButtonBuyQR = bottonItems.items ?? [];

    PaymethodModel paymethodItems =
        PaymethodModel.fromJson(DataJson2.paymethod);
    listPaymethod = paymethodItems.items ?? [];

    print('Debug list: ${listPaymethod.length}');
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreenChart(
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
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(25.0),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.centerRight,
                    stops: [0, 0.2, 0.6, 1.0],
                    colors: <Color>[
                      Color(0xff03002E),
                      Color(0xff020E41),
                      Color(0xff103A8C),
                      Color(0xff09AF9F),
                    ],
                  )),
            ),
            title: getCustomFont("เพิ่มทุนกลยุทธ์", 22, Colors.white, 1,
                fontWeight: FontWeight.w700, textAlign: TextAlign.center),

            //-------------------ส่วนงานChart---------------------
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(210.0),
              child: Column(
                children: [
                  Container(
                      alignment: Alignment.center,
                      child: Column(
                        children: [
                          getVerSpace(FetchPixels.getPixelHeight(25.0)),
                          cardDetailOrder('M-BLOCK',
                              'Blockchain Infrastructure', '+56.00 %', [
                            textBelowCard(
                              'ราคา NAV ปัจจุบัน',
                              '+11.522 THB (0.5222%)',
                              '',
                              grey40,
                              merkleBlueColor,
                              merkleBlueColor,
                            ),
                            textBelowCard(
                              'วันที่เริ่มขายกลยุทธ์',
                              '10/02/2023',
                              '',
                              grey40,
                              merkleBlueColor,
                              merkleBlueColor,
                            ),
                            textBelowCard(
                              'ยกเว้นค่าธรรมเนียม',
                              '',
                              '',
                              grey40,
                              merkleBlueColor,
                              merkleBlueColor,
                            ),
                          ])
                        ],
                      )),
                  getVerSpace(25.0),
                ],
              ),
            )),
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
              SingleChildScrollView(
                child: Column(
                  children: [
                    getVerSpace(FetchPixels.getPixelHeight(20.0)),
                    Row(
                      children: [
                        getCustomLinearGradientFont('เพิ่มทุนกลยุทธ์', 18, 2,
                            fontWeight: FontWeight.w700)
                      ],
                    ),
                    getVerSpace(FetchPixels.getPixelHeight(10.0)),
                    buttonBuyQr(
                        selectedDefault: selectedButton,
                        items: listButtonBuyQR,
                        onTap: (_) {
                          print("onTap value $_:");
                          setState(() {
                            selectedButton = _;
                          });
                        }),
                    getVerSpace(FetchPixels.getPixelHeight(20.0)),
                    currencyRow('จำนวน (บาท)', 'สกุลเงิน'),
                    getVerSpace(FetchPixels.getPixelHeight(10.0)),
                    Row(
                      children: [
                        getCustomFont('ค่าธรรมเนียมในการเพิ่มทุน: 1.50 %', 13,
                            Colors.black, 2,
                            fontWeight: FontWeight.w400),
                      ],
                    ),
                    getVerSpace(FetchPixels.getPixelHeight(20.0)),
                    Column(
                      children: [
                        Row(
                          children: [
                            getCustomFont(
                                'วิธีชำระเงิน', 18, merkleBlueColor, 2,
                                fontWeight: FontWeight.w700),
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(10.0)),
                        paymethodRadio(
                            selectedDefault: selectedPaymethod,
                            items: listPaymethod,
                            onTap: (_) {
                              print("onTap value $_:");
                              setState(() {
                                selectedPaymethod = _;
                              });
                            }),
                        getVerSpace(FetchPixels.getPixelHeight(16.0)),
                      ],
                    ),
                    if (selectedPaymethod == "0") ...[
                      qrCodeMethod()
                    ] else ...[
                      Column(
                        children: [
                          Row(
                            children: [
                              getCustomLinearGradientFont('การชำระเงิน', 16, 2,
                                  fontWeight: FontWeight.w600),
                            ],
                          ),
                          getVerSpace(FetchPixels.getPixelHeight(8.0)),
                          Row(
                            children: [
                              getAssetImage('merkle/scb_logo_buyslip.png'),
                              getHorSpace(FetchPixels.getPixelWidth(8)),
                              getCustomFont(
                                  'ธนาคารไทยพานิชย์ สาขาจตุรัสจามจุรี',
                                  15,
                                  Colors.black,
                                  2,
                                  fontWeight: FontWeight.w600)
                            ],
                          ),
                          getVerSpace(FetchPixels.getPixelHeight(24.0)),
                          getCustomRowfont(
                              'เลขที่บัญชี',
                              Colors.black,
                              15,
                              FontWeight.w400,
                              '437-096735-0',
                              merkleBlueColor,
                              15,
                              FontWeight.w400,
                              'merkle/copyBuySlip.svg'),
                          getCustomRowfont(
                              'ชื่อไทย',
                              Colors.black,
                              15,
                              FontWeight.w400,
                              'บริษัท เมอร์เคิล แคปปิตอล จำกัด',
                              merkleBlueColor,
                              15,
                              FontWeight.w400,
                              ''),
                          getCustomRowfont(
                              'ชื่ออังกฤษ',
                              Colors.black,
                              15,
                              FontWeight.w400,
                              'Merkle Capital Co., Ltd',
                              merkleBlueColor,
                              15,
                              FontWeight.w400,
                              ''),
                          getVerSpace(FetchPixels.getPixelHeight(8.0)),
                          Row(
                            children: [
                              getRichText(
                                  '*',
                                  Colors.red,
                                  FontWeight.w400,
                                  14,
                                  'หลักฐานการโอน',
                                  Colors.black,
                                  FontWeight.w400,
                                  14,
                                  ''),
                            ],
                          )
                        ],
                      ),
                    ],
                    getVerSpace(FetchPixels.getPixelHeight(16.0)),
                    getLinearGradientButton(context, 'ยืนยัน', Colors.white,
                        () {
                      ConfirmBuyQrBottomSheet()
                          .confirmBuyQrBottomSheetModal(context, () {});
                    }, 16,
                        weight: FontWeight.w600,
                        borderRadius: BorderRadius.circular(
                            FetchPixels.getPixelHeight(15)),
                        buttonHeight: FetchPixels.getPixelHeight(60),
                        isLinearGradient: true,
                        linearGradient: linearGradientBnt)
                  ],
                ),
              )),
        ));
  }

  Widget getCustomRowfont(
      String labelLeft,
      Color labelLeftColor,
      double labelLeftSize,
      FontWeight labelLeftfontWeight,
      String labelRight,
      Color labelRightColor,
      double labelRightSize,
      FontWeight labelRightfontWeight,
      String pathImage) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        getCustomFont(labelLeft, labelLeftSize, labelLeftColor, 2,
            fontWeight: labelLeftfontWeight),
        Row(
          children: [
            if (pathImage == "") ...[
              getCustomFont('', 15, Colors.black, 2),
            ] else ...[
              getSvgImage(pathImage),
            ],
            getHorSpace(FetchPixels.getPixelWidth(8.0)),
            getCustomFont(labelRight, labelRightSize, labelRightColor, 2,
                fontWeight: labelRightfontWeight),
          ],
        ),
      ],
    );
  }

  Widget qrCodeMethod() {
    return Column(
      children: [
        warningText(
            'คำเตือน',
            'ชื่อบัญชีกับบัตรประชาชนต้องตรงกันหากไม่ตรงบริษัทขอสงวนสิทธิ์ใน\nการปฎิเสธรายการ',
            merkleErrorColor),
        getVerSpace(FetchPixels.getPixelHeight(16.0)),
        warningText('หมายเหตุ', '1. หากท่านเพิ่ม/ลดทุนในช่วงก่อนเวลา 14.00 น.',
            HexColor('#595959'))
      ],
    );
  }

  Widget dropDown({
    required List<String> listData,
    required selectedDefault,
  }) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2<String>(
        isExpanded: true,
        hint: Row(
          children: [
            Expanded(
                child: getCustomFont('บาท', 16, HexColor('#6E768A'), 2,
                    fontWeight: FontWeight.w400)),
          ],
        ),
        items: listData
            .map((String item) => DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: HexColor('#6E768A'),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ))
            .toList(),
        value: selectedDefault,
        onChanged: (String? value) {
          setState(() {
            selectedDefault = value;
          });
        },
        buttonStyleData: ButtonStyleData(
          height: 50,
          width: 82,
          padding: const EdgeInsets.only(left: 14, right: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: HexColor('#F1F2F4'),
          ),
          elevation: 0,
        ),
        iconStyleData: const IconStyleData(
          icon: Icon(
            Icons.keyboard_arrow_down,
          ),
          iconSize: 14,
          iconEnabledColor: Colors.black,
          iconDisabledColor: Colors.grey,
        ),
        dropdownStyleData: DropdownStyleData(
          maxHeight: 200,
          width: 82,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: HexColor('#F1F2F4'),
          ),
          // offset: const Offset(-20, 0),
          scrollbarTheme: ScrollbarThemeData(
            radius: const Radius.circular(40),
            thickness: MaterialStateProperty.all<double>(6),
            thumbVisibility: MaterialStateProperty.all<bool>(true),
          ),
        ),
        menuItemStyleData: const MenuItemStyleData(
          height: 40,
          padding: EdgeInsets.only(left: 14, right: 14),
        ),
      ),
    );
  }

  Widget warningText(
      String firstLabel, String secondLabel, Color secondLabelColor) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            getCustomFont(firstLabel, 13, merkleBlueColor, 2),
          ],
        ),
        Row(
          children: [
            getMultilineCustomFont(secondLabel, 13, secondLabelColor,
                txtHeight: 1.5)
          ],
        )
      ],
    );
  }

  Widget paymethodRadio({
    title = "",
    required selectedDefault,
    required List<ItemPaymethod> items,
    required Function onTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: items.map((dataInList) {
        var paymethod = dataInList.paymethod;
        var value = dataInList.value;
        return GestureDetector(
          onTap: () => onTap(value),
          child: Container(
            width: FetchPixels.getPixelWidth(177),
            height: FetchPixels.getPixelHeight(56),
            decoration: BoxDecoration(
                border: Border.all(color: HexColor('#BEC4CD')),
                borderRadius: BorderRadius.all(Radius.circular(10.0))),
            padding: EdgeInsets.symmetric(horizontal: horspace),
            alignment: Alignment.centerLeft,
            margin: EdgeInsets.only(right: FetchPixels.getPixelHeight(10)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                getSvgImage(
                  selectedDefault == value
                      ? 'merkle/active_radio.svg'
                      : "inactive_radio.svg",
                  // 'merkle/active_radio.svg',
                  height: FetchPixels.getPixelHeight(24),
                  width: FetchPixels.getPixelHeight(24),
                ),
                getHorSpace(FetchPixels.getPixelHeight(10.0)),
                getCustomFont("$paymethod", 16, Colors.black, 2),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget buttonBuyQr({
    title = "",
    required selectedDefault,
    required List<ItemBuyQr> items,
    required Function onTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: listButtonBuyQR.map((dataInList) {
        var nameButton = dataInList.namebutton;
        var value = dataInList.value;
        return GestureDetector(
          onTap: () => onTap(value),
          child: Container(
            width: FetchPixels.getPixelWidth(120),
            height: FetchPixels.getPixelHeight(29),
            decoration: BoxDecoration(
              color: selectedDefault == value ? merkleBlueColor : Colors.white,
              border: Border.all(color: merkleBlueColor),
              borderRadius: BorderRadius.all(Radius.circular(7.0)),
            ),
            child: Center(
              child: getCustomFont('$nameButton', 15,
                  selectedDefault == value ? Colors.white : merkleBlueColor, 2,
                  fontWeight: FontWeight.w400),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget currencyRow(String amountLabel, String currencyLabel) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              getCustomFont(amountLabel, 15, Colors.black, 2,
                  fontWeight: FontWeight.w400),
              SizedBox(
                width: FetchPixels.getPixelWidth(273),
                child: getDefaultTextFiledWithLabel(
                    alignmentGeometry: Alignment.topRight,
                    context,
                    '0',
                    amountController,
                    isEnable: false),
              ),
            ],
          ),
        ),
        Column(
          children: [
            getCustomFont(currencyLabel, 15, Colors.black, 2,
                fontWeight: FontWeight.w400),
            SizedBox(
              width: FetchPixels.getPixelWidth(82),
              child: dropDown(listData: items, selectedDefault: selectedValue),
            ),
          ],
        ),
      ],
    );
  }

  Widget cardDetailOrder(String mainTitle, String subTitle, String percentage,
      List<Widget> belowText) {
    return Stack(
      children: [
        Column(
          children: [
            Container(
              padding:
                  EdgeInsets.only(bottom: FetchPixels.getPixelHeight(10.0)),
              width: FetchPixels.getPixelWidth(374),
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
              child: Column(
                children: [
                  getVerSpace(FetchPixels.getPixelHeight(20.0)),

                  //-----------------------------M-BLOCK------------------------
                  Container(
                    // padding: EdgeInsets.symmetric(vertical: 10.0),
                    margin: EdgeInsets.symmetric(horizontal: horspace),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            getVerSpace(FetchPixels.getPixelHeight(10.0)),
                            getCustomLinearGradientFont(mainTitle, 22, 2,
                                fontWeight: FontWeight.bold),
                          ],
                        ),
                      ],
                    ),
                  ),

                  getPaddingWidget(
                    EdgeInsets.symmetric(horizontal: horspace),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        getCustomFont(subTitle, 15, merkleTealColor, 2,
                            fontWeight: FontWeight.bold),
                        getCustomFont(percentage, 22, merkleTealColor, 2,
                            fontWeight: FontWeight.bold)
                      ],
                    ),
                  ),

                  //-----------------------------M-BLOCK------------------------

                  getVerSpace(FetchPixels.getPixelHeight(3.0)),

                  //-----------------------------FooterNav------------------------
                  getPaddingWidget(
                      EdgeInsets.symmetric(horizontal: horspace),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          getCustomLinearGradientFont('% NAV Change', 10, 2),
                        ],
                      )),
                  getVerSpace(FetchPixels.getPixelHeight(10.0)),
                  Column(
                    children: belowText,
                  ),

                  //-----------------------------FooterNav------------------------
                  getVerSpace(FetchPixels.getPixelHeight(20.0)),
                ],
              ),
            ),
          ],
        ),

        //---------------------Positionด้านบน---------------------
        Positioned(
          top: 0,
          right: 40.0,
          child: Container(
            padding: EdgeInsets.symmetric(
                horizontal: FetchPixels.getPixelWidth(5.0)),
            decoration: BoxDecoration(
                color: HexColor('#F0932B'),
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(8.0),
                    bottomRight: Radius.circular(8.0))),
            child: Row(
              children: [
                getSvgImage('merkle/bookmark.svg', width: 8, height: 8),
                getHorSpace(FetchPixels.getPixelWidth(5.0)),
                getCustomFont("แนะนำ", 10, Colors.white, 2),
              ],
            ),
          ),
        ),
        // Positioned(
        //   top: 0,
        //   right: 50.0,
        //   child: Container(
        //     padding: EdgeInsets.symmetric(
        //         horizontal: FetchPixels.getPixelWidth(5.0)),
        //     decoration: BoxDecoration(
        //         gradient: linearGradientBnt,
        //         color: HexColor('#F0932B'),
        //         borderRadius: BorderRadius.only(
        //             bottomLeft: Radius.circular(8.0),
        //             bottomRight: Radius.circular(8.0))),
        //     child: Row(
        //       children: [
        //         getSvgImage('merkle/bookmark.svg', width: 8, height: 8),
        //         getHorSpace(FetchPixels.getPixelWidth(5.0)),
        //         getCustomFont("มีกลยุทธ์นี้แล้ว", 10, Colors.white, 2),
        //       ],
        //     ),
        //   ),
        // ),
        Positioned(
            bottom: 0,
            right: 0,
            child:
                getSvgImage('merkle/CoinGraphic.svg', width: 100, height: 120)),
      ],
    );
  }

  Widget textBelowCard(String labelLeft, String labelRight, String currency,
      Color titleColor, Color labelRightColor, Color currencyColor,
      {FontWeight? labelfontWeight,
      FontWeight? labelRightfontWeight,
      FontWeight? currencyfontWeight,
      String? image}) {
    return getPaddingWidget(
        EdgeInsets.symmetric(horizontal: horspace),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            getCustomFont(
              labelLeft,
              13,
              titleColor,
              2,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                getCustomFont(labelRight, 13, labelRightColor, 2,
                    fontWeight: FontWeight.bold),
                getCustomFont(currency, 13, currencyColor, 2,
                    fontWeight: FontWeight.bold),
              ],
            ),
          ],
        ));
  }
}
