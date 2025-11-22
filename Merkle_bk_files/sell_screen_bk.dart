import 'dart:developer';

import 'package:Merkle/app/view/dialog/bottom_sheet/confirm_sell_bottom_sheet.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hexcolor/hexcolor.dart';

import '../../../../base/app/view/base_screen_chart.dart';
import '../../../../base/app/widget/textfield/text_field_widget.dart';
import '../../../../base/color_data.dart';
import '../../../../base/constant.dart';
import '../../../../base/helper/fund_deposit_verify_helper.dart';
import '../../../../base/helper/fund_helper.dart';
import '../../../../base/helper/thousand_helper.dart';
import '../../../../base/linear_gradient_data.dart';
import '../../../../base/resizer/fetch_pixels.dart';
import '../../../../base/widget_utils.dart';
import '../../../../gen/strings.g.dart';
import '../../../../services/api/bank/api_bank_threads.dart';
import '../../../../services/api/order/api_order_threads.dart';
import '../../../../services/api/shared/api_shared_threads.dart';
import '../../../../services/cubit/fetch_fund_cubit.dart';
import '../../../../services/cubit/fetch_order_cubit.dart';
import '../../../cubit/fund/cubit_fund_detail/fund_detail_cubit.dart';
import '../../../cubit/fund/order/cubit_calculate_with_draw_fund/calculate_with_draw_fund_cubit.dart';
import '../../../cubit/fund/order/cubit_with_draw/with_draw_cubit.dart';
import '../../../models/merkle/bank/model_get_bank.dart';
import '../../../models/merkle/fund/model_fund_detail.dart';
import '../../../models/merkle/order/model_calculate_with_draw_fund.dart';
import '../../../models/merkle/order/model_with_draw.dart';
import '../../../models/merkle/shared/model_shared_bank.dart';
import '../../appbar/appbar_widget.dart';
import '../../dialog/bottom_sheet/pad_number_sell_bottom_sheet.dart';

class SellScreen extends StatefulWidget {
  const SellScreen({super.key});

  @override
  State<SellScreen> createState() => _SellScreenState();
}

class _SellScreenState extends State<SellScreen> {
  var horspace = FetchPixels.getPixelWidth(20.0);
  int fundId = 0;
  double unitWithDraw = 0.0;

  final amountFieldKey = GlobalKey<FormFieldState>();
  FocusNode amountFocusNode = FocusNode();
  Color amountFocusNodeColorTextField = borderColor;

  int bankId = 0;
  var account = "";
  var bankName = "";
  var bankCode = "";
  var imgUrl = "";
  double unitWithDrawInit = 0.0;
  double getUnitWithDrawInit = 0.0;

  List<ModelBank> responseBankList = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Future.delayed(Duration.zero, () async {
      dynamic arg = (ModalRoute.of(context)?.settings.arguments ??
          <String, dynamic>{}) as Map;

      // isPurchasing = arg.containsKey("purchasing") ? arg["purchasing"] : "";
      fundId = arg.containsKey("fundId") ? arg["fundId"] : 0;
      // isMyFund = arg.containsKey("isMyFund") ? arg["isMyFund"] : false;

      // * depositVerify();
      FundDepositVerifyHelper().depositVerify(fundId: fundId);

      // * get Fund List
      FectFundCubit().getFundDetail(fundId: fundId);

      // * get Width Draw
      FectOrderCubit().getWithDraw(fundId: fundId);

      // * calculate With Draw Fund
      FectOrderCubit().calculateWithDrawFundCubit(
        fundId: fundId,
        unit: 0,
      );

      // * With Draw
      // ModelWithDraw responseWithDraw =
      //     await ApiOrderThreads().getWithDrawThreads(fundId: fundId);

      ModelgetBankAccount response =
          await ApiBankThreads().getBankAccountThreads();
      bankId = response.bankTransfer!.id ?? 0;
      account = response.bankTransfer!.account ?? "";
      bankName = response.bankTransfer!.name ?? "";
      bankCode = response.bankTransfer!.code ?? "";

      // * With Draw
      ModelWithDraw responsetWithDraw =
          await ApiOrderThreads().getWithDrawThreads(fundId: fundId);
      unitWithDrawInit = responsetWithDraw.unit ?? 0.0;

      setState(() {});

      responseBankList = await ApiSharedThreads().getBankThreads();

      for (ModelBank element in responseBankList) {
        // log(element.name);
        if (bankCode == element.code) {
          // if (bankName == "") {
          // bankName = element.name;

          imgUrl = element.icon ?? "";
          setState(() {});
        }
      }
    });
  }

  void backToPrev() {
    Constant.backToPrev(context);
  }

  TextEditingController amountController = TextEditingController();
  TextEditingController valueController = TextEditingController();
  TextEditingController bankController = TextEditingController();

  // var amountValue = "";
  double amountValue = 0.0;
  double amountUnitValue = 0.0;
  var valueAmountController = "";

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // * Hide key board
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus &&
            currentFocus.focusedChild != null) {
          FocusManager.instance.primaryFocus?.unfocus();
        }
      },
      child: BaseScreenChart(
          resizeToAvoidBottomInset: false,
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
              // ลดทุน
              title: getCustomFont(context.t.reduction, 22, Colors.white, 1,
                  fontWeight: FontWeight.w700, textAlign: TextAlign.center),

              //-------------------ส่วนงานChart---------------------
              bottom: PreferredSize(
                preferredSize:
                    Size.fromHeight(FetchPixels.getPixelHeight(290.0)),
                child: BlocBuilder<FundDetailCubit, FundDetailState>(
                  builder: (context, state) {
                    if (state is FundDetailLoaded) {
                      ModelFundDetail fundDetail = state.contents;
                      String title = fundDetail.title ?? "";
                      String subTitle = fundDetail.subTitle ?? "";
                      // String navRate = fundDetail.navRate ?? "";
                      // String navDate = fundDetail.navDate ?? "";
                      var navPercen = fundDetail.navPercen ?? 0.0;
                      // String saleDate = fundDetail.saleDate ?? "";

                      // String navRate = "";
                      // String navDate = "";
                      // double navPercen = 0.0;
                      // String saleDate = "";
                      // bool isShowRemark = fundDetail.isShowRemark ?? false;
                      // bool isShowRemark = true;
                      // String remark = fundDetail.remark ?? "";

                      // var profit = fundDetail.profit;
                      // String profit = "";
                      int profitType = fundDetail.profitType ?? 0;
                      log("navPercen cccccc : ${navPercen}");
                      log("navPercen profitType : ${profitType}");
                      String profitText = FundHelper().setProfitText(
                          profitType: profitType, profitText: navPercen);
                      Color profitColor =
                          FundHelper().setProfitColor(profitType: profitType);

                      // bool isActive = fundDetail.isActive ?? false;
                      bool isMyFundDetail = fundDetail.isMyFund ?? false;
                      bool isRecommend = fundDetail.isRecommend ?? false;
                      bool isFavorite = fundDetail.isFavorite ?? false;

                      var investmentPrice = fundDetail.investmentPrice;
                      var costPrice = fundDetail.costPrice;
                      var marketPrice = fundDetail.marketPrice;
                      var navPrice = fundDetail.navPrice;

                      var investmentPriceText = "";
                      var costPriceText = "";
                      var marketPriceText = "";
                      var navPriceText = "";

                      if (costPrice == null) {
                        investmentPriceText = "0.0000";
                      } else {
                        investmentPriceText = investmentPrice > 0
                            ? FundHelper().setPriceNumberFormatFourDigit(
                                price: investmentPrice ?? 0)
                            : "0.0000";
                      }

                      if (costPrice == null) {
                        costPriceText = "0.00";
                      } else {
                        costPriceText = investmentPrice > 0
                            ? FundHelper().setPriceNumberFormatTwoDigit(
                                price: costPrice ?? 0)
                            : "0.0000";
                      }

                      if (marketPrice == null) {
                        marketPriceText = "0.00";
                      } else {
                        marketPriceText = investmentPrice > 0
                            ? FundHelper().setPriceNumberFormatTwoDigit(
                                price: marketPrice ?? 0)
                            : "0.00";
                      }

                      if (navPrice == null) {
                        navPriceText = "0.0000";
                      } else {
                        navPriceText = investmentPrice > 0
                            ? FundHelper().setPriceNumberFormatFourDigit(
                                price: navPrice ?? 0)
                            : "0.0000";
                      }

                      return Column(
                        children: [
                          cardDetailOrder(
                            "$title",
                            "$subTitle",
                            '$profitText',
                            profitColor: profitColor,
                            [
                              textBelowCard(
                                  '${context.t.investmentAmount}',
                                  "$investmentPriceText",
                                  '${context.t.unit}',
                                  grey40,
                                  merkleBlueColor,
                                  grey40,
                                  isHorSpace: true,
                                  widthHorspace: 8.0),
                              getVerSpace(8.0),
                              textBelowCard(
                                  '${context.t.costValue}',
                                  "$costPriceText",
                                  '${context.t.thb}',
                                  grey40,
                                  merkleBlueColor,
                                  grey40,
                                  isHorSpace: true,
                                  widthHorspace: 8.0),
                              getVerSpace(8.0),
                              textBelowCard(
                                  '${context.t.presentvalue}',
                                  "$marketPriceText",
                                  '${context.t.baht}',
                                  grey40,
                                  merkleBlueColor,
                                  grey40,
                                  isHorSpace: true,
                                  widthHorspace: 8.0),
                              getVerSpace(8.0),
                              textBelowCard(
                                  '${context.t.currentNAVPrice}',
                                  "$navPriceText",
                                  '${context.t.baht}',
                                  grey40,
                                  merkleBlueColor,
                                  grey40,
                                  isHorSpace: true,
                                  widthHorspace: 8.0),
                              getVerSpace(8.0),
                              // if (isShowRemark) ...[
                              //   getPaddingWidget(
                              //       EdgeInsets.symmetric(horizontal: 0),
                              //       getCustomFont(
                              //         "$remark",
                              //         13,
                              //         merkleBlueColor,
                              //         3,
                              //         textAlign: TextAlign.left,
                              //       ))
                              //   // textBelowCard(remark, '', '', grey40,
                              //   // merkleBlueColor, grey40,
                              //   // isHorSpace: true, widthHorspace: 8.0),
                              // ],
                            ],
                            isFavorite: isFavorite,
                            isRecommend: isRecommend,
                            isMyFundDetail: isMyFundDetail,
                          ),
                          getVerSpace(25.0),
                        ],
                      );
                    }

                    return Column(
                      children: [
                        cardDetailOrder(
                          "",
                          "",
                          "",
                          [
                            textBelowCard(
                                '${context.t.investmentAmount}',
                                "",
                                '${context.t.unit}',
                                grey40,
                                merkleBlueColor,
                                grey40,
                                isHorSpace: true,
                                widthHorspace: 8.0),
                            getVerSpace(8.0),
                            textBelowCard(
                                '${context.t.costValue}',
                                "",
                                '${context.t.thb}',
                                grey40,
                                merkleBlueColor,
                                grey40,
                                isHorSpace: true,
                                widthHorspace: 8.0),
                            getVerSpace(8.0),
                            textBelowCard(
                                '${context.t.presentvalue}',
                                "",
                                '${context.t.baht}',
                                grey40,
                                merkleBlueColor,
                                grey40,
                                isHorSpace: true,
                                widthHorspace: 8.0),
                            getVerSpace(8.0),
                            textBelowCard(
                                '${context.t.currentNAVPrice}',
                                "",
                                '${context.t.baht}',
                                grey40,
                                merkleBlueColor,
                                grey40,
                                isHorSpace: true,
                                widthHorspace: 8.0),
                            getVerSpace(8.0),
                          ],
                          isFavorite: false,
                          isRecommend: false,
                          isMyFundDetail: false,
                        ),
                        getVerSpace(25.0),
                      ],
                    );
                  },
                ),
              )),
          body: SafeArea(
            child: Container(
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
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              getVerSpace(FetchPixels.getPixelHeight(24.0)),
                              Row(
                                children: [
                                  // ลดทุนกลยทุธ์
                                  getCustomLinearGradientFont(
                                      context.t.reduceStrategicCapital, 18, 2,
                                      fontWeight: FontWeight.w700)
                                ],
                              ),
                              getVerSpace(FetchPixels.getPixelHeight(8.0)),
                              BlocBuilder<WithDrawCubit, WithDrawState>(
                                builder: (context, state) {
                                  if (state is WithDrawLoaded) {
                                    ModelWithDraw withDraw = state.contents;
                                    double unit = withDraw.unit ?? 0.0;
                                    // unitWithDraw = unit;

                                    var unitWithDraw = FundHelper()
                                        .setPriceNumberFormatFourDigit(
                                            price: unit);

                                    amountUnitValue = unit;

                                    // return textBelowCardCustomFont(
                                    //     'ลงทุนอยู่ทั้งหมด (หน่วย)',
                                    //     15,
                                    //     '$unitWithDraw',
                                    //     15,
                                    //     '',
                                    //     0,
                                    //     Colors.black,
                                    //     merkleBlueColor,
                                    //     Colors.black,
                                    //     labelLeftfontWeight: FontWeight.w400,
                                    //     labelRightfontWeight: FontWeight.w700);

                                    return Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        getCustomFont(
                                          'ลงทุนอยู่ทั้งหมด (หน่วย)',
                                          15,
                                          Colors.black,
                                          fontWeight: FontWeight.w400,
                                          2,
                                        ),
                                        GestureDetector(
                                          onTap: () async {
                                            amountController.text =
                                                "$unitWithDraw";

                                            amountValue = unit;
                                            amountUnitValue = unit;
                                            await FectOrderCubit()
                                                .calculateWithDrawFundCubit(
                                                  fundId: fundId,
                                                  unit: unit,
                                                )
                                                .then(
                                                    (value) => setState(() {}));

                                            await Future.delayed(
                                                Duration(seconds: 2), () {
                                              setState(() {});
                                            });

                                            setState(() {});
                                          },
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              getCustomFont('$unitWithDraw', 15,
                                                  merkleBlueColor, 2,
                                                  fontWeight: FontWeight.w700),
                                            ],
                                          ),
                                        ),
                                      ],
                                    );
                                  }
                                  return textBelowCardCustomFont(
                                      'ลงทุนอยู่ทั้งหมด (หน่วย)',
                                      15,
                                      '',
                                      15,
                                      '',
                                      0,
                                      Colors.black,
                                      merkleBlueColor,
                                      Colors.black,
                                      labelLeftfontWeight: FontWeight.w400,
                                      labelRightfontWeight: FontWeight.w700);
                                },
                              ),
                              getVerSpace(FetchPixels.getPixelHeight(24.0)),
                              Row(
                                children: [
                                  getCustomFont(
                                      'ลดทุนจำนวน (หน่วย)', 15, Colors.black, 2,
                                      fontWeight: FontWeight.w400),
                                ],
                              ),
                              getVerSpace(FetchPixels.getPixelHeight(8.0)),
                              SizedBox(
                                // child: getDefaultTextFiledWithLabel(
                                //     alignmentGeometry: Alignment.topLeft,
                                //     context,
                                //     '0.0000',
                                //     amountController,
                                //     isEnable: false),

                                child: TextFieldWidget(
                                  keyText: amountFieldKey,
                                  hintText: "0.0000",
                                  textAlignRight: true,
                                  borderColor: borderColor,
                                  controller: amountController,
                                  focusNode: amountFocusNode,
                                  keyboardType: TextInputType.numberWithOptions(
                                      decimal: true),
                                  inputFormatters: [
                                    // ThousandSeparatorDecimalFormatter(
                                    //     decimalDigits: 4),
                                    // ThousandsFormatter(
                                    //   formatter: NumberFormat('#,###.####'),
                                    //   allowFraction: true,
                                    // ),
                                    ThousandSeparatorDecimalFormatterHelper(
                                        decimalDigits: 4),
                                    FilteringTextInputFormatter.allow(
                                        RegExp(r'^[0-9.,]+(\.[0-9.,]{0,4})?$')),
                                  ],
                                  onFocusChange: (hasFocus) {
                                    log("hasFocus : ${hasFocus}");
                                    FocusNode amountFocusNode = FocusNode();
                                    if (hasFocus) {
                                      setState(() {
                                        amountFocusNodeColorTextField =
                                            blueColor;
                                        amountFocusNode.canRequestFocus = true;
                                      });
                                    } else {
                                      log("amountValue : ${amountValue}");
                                      double amountControllerData =
                                          double.parse(amountController.text
                                              .replaceAll(",", ""));
                                      if (amountControllerData > 0) {
                                        double amountValueData = amountValue;

                                        log("amountControllerData : $amountControllerData");
                                        log("amountUnitValue : $amountUnitValue");
                                        log("amountValueData : $amountValueData");
                                        if (amountControllerData >
                                            amountUnitValue) {
                                          amountValue = amountUnitValue;
                                        }
                                        var newFormat = FundHelper()
                                            .setPriceNumberFormatFourDigit(
                                                price: amountValue);

                                        log("investAmountSum newFormat: ${newFormat.toString()}");
                                        var valuePrice = newFormat;
                                        amountController.text = valuePrice;

                                        FectOrderCubit()
                                            .calculateWithDrawFundCubit(
                                          fundId: fundId,
                                          unit: amountValue,
                                        );
                                        // }
                                      } else {
                                        FectOrderCubit()
                                            .calculateWithDrawFundCubit(
                                          fundId: fundId,
                                          unit: 0,
                                        );
                                      }

                                      setState(() {
                                        amountFocusNodeColorTextField =
                                            borderColor;
                                        amountFocusNode.canRequestFocus = false;
                                      });
                                    }
                                  },
                                  onChangedFunction: (value) async {
                                    if (value != "") {
                                      amountValue = double.parse(
                                          value.replaceAll(",", ""));
                                    } else {
                                      FectOrderCubit()
                                          .calculateWithDrawFundCubit(
                                        fundId: fundId,
                                        unit: 0,
                                      );
                                    }

                                    setState(() {});
                                  },
                                ),
                              ),
                              getVerSpace(FetchPixels.getPixelHeight(16.0)),
                              Row(
                                children: [
                                  getCustomFont(
                                      'จำนวนมูลค่า', 15, Colors.black, 2,
                                      fontWeight: FontWeight.w400),
                                ],
                              ),
                              getVerSpace(FetchPixels.getPixelHeight(8.0)),
                              SizedBox(
                                child: BlocBuilder<CalculateWithDrawFundCubit,
                                    CalculateWithDrawFundState>(
                                  builder: (context, state) {
                                    if (state is CalculateWithDrawFundLoaded) {
                                      ModelCalculateWithDrawFund
                                          calculateWithDraw = state.contents;
                                      double value =
                                          calculateWithDraw.value ?? 0.00;
                                      // valueController = valueController.value;

                                      // valueController.text =
                                      //     value == 0.0 ? "0.00" : value;

                                      // ignore: unnecessary_null_comparison
                                      if (value == null) {
                                        valueController.text = "0.00";
                                      } else {
                                        if (value > 0) {
                                          valueController.text = FundHelper()
                                              .setPriceNumberFormatFourDigit(
                                                  price: value);
                                        } else {
                                          valueController.text = "0.00";
                                        }
                                      }
                                      return getDefaultTextFiledWithLabel(
                                        height: FetchPixels.getPixelHeight(50),
                                        alignmentGeometry:
                                            Alignment.centerRight,
                                        textAlignRight: true,
                                        context,
                                        '$value',
                                        valueController,
                                        isEnable: true,
                                        isBackgroundColor: true,
                                        bgColor: HexColor('#F1F2F4'),
                                        // inputFormatters: [
                                        //   ThousandSeparatorDecimalFormatter(),
                                        //   FilteringTextInputFormatter.allow(RegExp(
                                        //       r'^[0-9.,]+(\.[0-9.,]{0,4})?$')),
                                        // ],
                                      );
                                    }
                                    return getDefaultTextFiledWithLabel(
                                      alignmentGeometry: Alignment.centerRight,
                                      textAlignRight: true,
                                      context,
                                      '0.00',
                                      valueController,
                                      isEnable: true,
                                      isBackgroundColor: true,
                                      bgColor: HexColor('#F1F2F4'),
                                    );
                                  },
                                ),
                              ),
                              getVerSpace(FetchPixels.getPixelHeight(16.0)),
                              Row(
                                children: [
                                  // โอนไปยังธนาคาร
                                  getCustomFont(context.t.transfertoBank, 15,
                                      Colors.black, 2,
                                      fontWeight: FontWeight.w700),
                                ],
                              ),
                              getVerSpace(FetchPixels.getPixelHeight(8.0)),
                              Container(
                                padding: EdgeInsets.all(16.0),
                                decoration: BoxDecoration(
                                    color: HexColor('#F1F2F4'),
                                    borderRadius: BorderRadius.circular(10.0)),
                                child: Row(
                                  children: [
                                    // * logo
                                    if (imgUrl.contains("svg")) ...[
                                      SvgPicture.network(
                                        '${imgUrl}',
                                        width: FetchPixels.getPixelHeight(24.0),
                                        height:
                                            FetchPixels.getPixelHeight(24.0),
                                        placeholderBuilder:
                                            (BuildContext context) =>
                                                const SizedBox(),
                                      )
                                    ] else ...[
                                      CachedNetworkImage(
                                        // imageUrl: "http://via.placeholder.com/50x50",
                                        imageUrl: imgUrl,
                                        width: FetchPixels.getPixelHeight(24.0),
                                        height:
                                            FetchPixels.getPixelHeight(24.0),
                                        errorWidget: (context, url, error) =>
                                            getSvgImage(
                                                "merkle/defaults/bank_default.svg",
                                                width:
                                                    FetchPixels.getPixelHeight(
                                                        24)),
                                      ),
                                    ],
                                    // getAssetImage('merkle/kbank.png'),
                                    getHorSpace(FetchPixels.getPixelWidth(8)),
                                    getCustomFont('$bankName $account', 16,
                                        Colors.black, 2,
                                        fontWeight: FontWeight.w400)
                                  ],
                                ),
                              ),
                              getVerSpace(FetchPixels.getPixelHeight(16.0)),
                              Row(
                                children: [
                                  getCustomFont(
                                      'ค่าธรรมเนียมในการลดทุน:  ไม่มี',
                                      13,
                                      Colors.black,
                                      2,
                                      fontWeight: FontWeight.w400),
                                ],
                              ),
                              getVerSpace(FetchPixels.getPixelHeight(16.0)),
                            ],
                          ),
                        ),
                      ),
                      getLinearGradientButton(
                        context,
                        context.t.confirm,
                        Colors.white,
                        () {
                          if (unitWithDrawInit > 0) {
                            if (amountController.text != "" &&
                                amountController.text != "0" &&
                                double.parse(amountController.text
                                        .replaceAll(",", "")) >
                                    0) {
                              var request = {
                                "unit": amountValue,
                                "bankId": bankId,
                                "amount":
                                    valueController.text.replaceAll(",", "")
                              };
                              String formatAmountPrice = FundHelper()
                                  .setPriceNumberFormatFourDigit(
                                      price: double.parse(amountController.text
                                          .replaceAll(",", "")));
                              ConfirmSellButtomSheet()
                                  .confirmSellBottomSheetModal(context, () {
                                Constant.backToPrev(context);
                                padNumberSellBottomSheet(context,
                                    params: request, fundId: fundId);
                                // Constant.sendToNext(
                                //   context,
                                //   Routes.sellScreenStepperRoute,
                                // );
                              }, formatAmountPrice);
                            }
                          }
                        },
                        16,
                        weight: FontWeight.w600,
                        borderRadius: BorderRadius.circular(
                            FetchPixels.getPixelHeight(15)),
                        buttonHeight: FetchPixels.getPixelHeight(60),
                        isLinearGradient: true,
                        linearGradient: (unitWithDrawInit > 0 &&
                                amountController.text != "" &&
                                amountController.text != "0" &&
                                double.parse(amountController.text
                                        .replaceAll(",", "")) >
                                    0)
                            ? linearGradientBnt
                            : linearDisableGradientBnt,
                      ),
                      getVerSpace(FetchPixels.getPixelHeight(16)),
                    ],
                  )),
            ),
          )),
    );
  }

  Widget textBelowCard(String labelLeft, String labelRight, String currency,
      Color titleColor, Color labelRightColor, Color currencyColor,
      {FontWeight? labelfontWeight,
      FontWeight? labelRightfontWeight,
      FontWeight? currencyfontWeight,
      String? image,
      isHorSpace = false,
      double? widthHorspace}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        getCustomFont(
          labelLeft,
          13,
          titleColor,
          4,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            getCustomFont(labelRight, 13, labelRightColor, 2,
                fontWeight: FontWeight.bold),
            isHorSpace
                ? getHorSpace(FetchPixels.getPixelWidth(widthHorspace!))
                : getHorSpace(FetchPixels.getPixelWidth(0.0)),
            getCustomFont(currency, 13, currencyColor, 2,
                fontWeight: FontWeight.bold),
          ],
        ),
      ],
    );
  }

  Widget textBelowCardCustomFont(
      String labelLeft,
      double fontSizeLeft,
      String labelRight,
      double fontSizeRight,
      String currency,
      double fontSizeSpan,
      Color titleColor,
      Color labelRightColor,
      Color currencyColor,
      {FontWeight? labelLeftfontWeight = FontWeight.bold,
      FontWeight? labelRightfontWeight = FontWeight.bold,
      FontWeight? currencyfontWeight = FontWeight.bold,
      String? image,
      isHorSpace = false,
      double? widthHorspace}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        getCustomFont(
          labelLeft,
          fontSizeLeft,
          titleColor,
          fontWeight: labelLeftfontWeight!,
          2,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            getCustomFont(labelRight, fontSizeRight, labelRightColor, 2,
                fontWeight: labelRightfontWeight!),
            isHorSpace
                ? getHorSpace(FetchPixels.getPixelWidth(widthHorspace!))
                : getHorSpace(FetchPixels.getPixelWidth(0.0)),
            getCustomFont(currency, fontSizeSpan, currencyColor, 2,
                fontWeight: currencyfontWeight!),
          ],
        ),
      ],
    );
  }

  Widget cardDetailOrder(
    String mainTitle,
    String subTitle,
    String percentage,
    List<Widget> belowText, {
    bool isFavorite = false,
    bool isRecommend = false,
    bool isMyFundDetail = false,
    profitColor = Colors.grey,
  }) {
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
              child: getPaddingWidget(
                  EdgeInsets.symmetric(horizontal: horspace),
                  Column(
                    children: [
                      getVerSpace(FetchPixels.getPixelHeight(20.0)),

                      //-----------------------------M-BLOCK------------------------
                      Container(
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

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          getCustomFont(subTitle, 15, merkleTealColor, 2,
                              fontWeight: FontWeight.bold),
                          getCustomFont(percentage, 22, profitColor, 2,
                              fontWeight: FontWeight.bold)
                        ],
                      ),

                      //-----------------------------M-BLOCK------------------------

                      getVerSpace(FetchPixels.getPixelHeight(3.0)),

                      //-----------------------------FooterNav------------------------
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          getCustomLinearGradientFont('% NAV Change', 10, 2),
                        ],
                      ),
                      getVerSpace(FetchPixels.getPixelHeight(10.0)),
                      Column(
                        children: belowText,
                      ),

                      //-----------------------------FooterNav------------------------
                      // getVerSpace(FetchPixels.getPixelHeight(.0)),
                    ],
                  )),
            ),
          ],
        ),

        //---------------------Positionด้านบน---------------------
        Positioned(
          top: 0,
          right: 40.0,
          child: Row(
            children: [
              if (isRecommend) ...[
                Container(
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
                      // แนะนำ
                      getCustomFont(context.t.recommend, 10, Colors.white, 2),
                    ],
                  ),
                ),
              ],
              getHorSpace(FetchPixels.getPixelHeight(4.0)),
              if (isMyFundDetail) ...[
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: FetchPixels.getPixelWidth(5.0)),
                  decoration: BoxDecoration(
                      gradient: linearGradientBnt,
                      color: HexColor('#F0932B'),
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8.0),
                          bottomRight: Radius.circular(8.0))),
                  child: Row(
                    children: [
                      getSvgImage('merkle/bookmark.svg', width: 8, height: 8),
                      getHorSpace(FetchPixels.getPixelWidth(5.0)),
                      // มีกลยุทธ์นี้แล้ว
                      getCustomFont(
                          context.t.thereThisStrategy, 10, Colors.white, 2),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        // Positioned(
        //   top: 5,
        //   right: 10.0,
        //   child: isFavorite
        //       ? GestureDetector(
        //           onTap: () async {
        //             // * Load fund list
        //             // await FectHomeCubit().getFundRecomendList();
        //             // * Update fund favorite
        //             // bool resUpdated =
        //             //     await ApiSharedThreads().updateFundFavoriteThreads();
        //             // setState(() {
        //             //   isFavoriteFund = resUpdated;
        //             //   isFavorite = resUpdated;
        //             // });
        //           },
        //           child: getSvgImage(
        //             'merkle/star.svg',
        //           ),
        //         )
        //       : GestureDetector(
        //           onTap: () async {
        //             // * Load fund list
        //             // await FectHomeCubit().getFundRecomendList();
        //             // * Update fund favorite
        //             // bool resUpdated =
        //             //     await ApiSharedThreads().updateFundFavoriteThreads();
        //             // setState(() {
        //             //   isFavoriteFund = resUpdated;
        //             //   isFavorite = resUpdated;
        //             // });
        //           },
        //           child: getSvgImage(
        //             'merkle/star.svg',
        //             color: merkleGrey30Color,
        //           ),
        //         ),
        // ),

        // Positioned(
        //   bottom: 0,
        //   right: 0,
        //   child: getSvgImage(
        //     'merkle/CoinGraphic.svg',
        //     width: FetchPixels.getPixelWidth(100.0),
        //     height: FetchPixels.getPixelWidth(120.0),
        //   ),
        // ),
        Positioned.fill(
          child: Align(
            alignment: Alignment.bottomRight,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(FetchPixels.getPixelHeight(10))),
              // borderRadius: BorderRadius.circular(
              //   FetchPixels.getPixelHeight(24),
              // ),
              child: getSvgImage(
                "merkle/circle_layout.svg",
                width: FetchPixels.getPixelHeight(100),
                height: FetchPixels.getPixelHeight(120),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
