import 'dart:async';
import 'dart:developer';

import 'package:Merkle/app/view/dialog/bottom_sheet/confirm_switching_bottom_sheet.dart';
import 'package:Merkle/base/app/widget/loading/loading_widget.dart';
import 'package:Merkle/repo/repository.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:intl/intl.dart';
import 'package:pattern_formatter/pattern_formatter.dart';
import 'package:textfield_pattern_formatter/formatters/thousand_separator_decimal_formatter.dart';

import '../../../../base/app/view/base_screen.dart';
import '../../../../base/app/widget/textfield/text_field_widget.dart';
import '../../../../base/color_data.dart';
import '../../../../base/constant.dart';
import '../../../../base/helper/fund_deposit_verify_helper.dart';
import '../../../../base/helper/fund_helper.dart';
import '../../../../base/helper/thousand_helper.dart';
import '../../../../base/linear_gradient_data.dart';
import '../../../../base/resizer/fetch_pixels.dart';
import '../../../../base/service_locator.dart';
import '../../../../base/widget_utils.dart';
import '../../../../gen/strings.g.dart';
import '../../../../services/api/order/api_order_threads.dart';
import '../../../../services/cubit/fetch_fund_cubit.dart';
import '../../../../services/cubit/fetch_order_cubit.dart';
import '../../../../services/cubit/fetch_port_cubit.dart';
import '../../../cubit/fund/cubit_fund_detail/fund_detail_cubit.dart';
import '../../../cubit/fund/order/cubit_get_switch_fund/get_switch_fund_cubit.dart';
import '../../../cubit/fund/order/cubit_order_fund_list/order_fund_list_cubit.dart';
import '../../../cubit/fund/order/cubit_review_switch_fund/review_switch_fund_cubit.dart';
import '../../../models/merkle/fund/model_fund_detail.dart';
import '../../../models/merkle/fund/model_fund_list.dart';
import '../../../models/merkle/order/model_get_switch_fund.dart';
import '../../../models/merkle/order/model_review_switch_fund.dart';
import '../../../routes/app_routes.dart';
import '../../../view_models/view_models.dart';
import '../../appbar/appbar_widget.dart';
import '../../dialog/bottom_sheet/general_bottom_sheet.dart';
import '../../dialog/bottom_sheet/pad_number_switch_bottom_sheet.dart';

class SwitchingFunds extends StatefulWidget {
  const SwitchingFunds({super.key});

  @override
  State<SwitchingFunds> createState() => _SwitchingFundsState();
}

class _SwitchingFundsState extends State<SwitchingFunds> {
  var horspace = FetchPixels.getPixelHeight(20);
  void backToPrev() {
    Constant.backToPrev(context);
  }

  TextEditingController amountController = TextEditingController();
  final amountFieldKey = GlobalKey<FormFieldState>();
  FocusNode amountFocusNode = FocusNode();
  Color amountFocusNodeColorTextField = borderColor;

  int fundId = 0;
  // String selectedFundTitle = "เลือกกลยุทธ์";
  // int selectedFundId = 00000;
  String? selectedFundTitle;
  // String selectedFundTitle = "";
  int selectedFundId = 00000;

  String unitTotal = "";
  double unitTotalValue = 0.0;

  double minUnitFund = 0.0;
  double maxUnitFund = 0.0;
  double amountValue = 0.0;
  double amountUnitValue = 0.0;
  final vm = NavigationService.navigatorKey.currentContext!.watch<ViewModel>();
  List<FundList> fundListDefaultSelected = [
    FundList(
      id: 00000,
      title: "เลือกกลยุทธ์",
      subTitle: "เลือกกลยุทธ์",
    )
  ];

  Timer _timer = Timer(const Duration(seconds: 1), () => print('xxx'));

  bool onChangeData = false;
  List<FundList>? fundListData = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // ModelFundDetail fundDetailData = BlocProvider.of<FundDetailCubit>(
    //         NavigationService.navigatorKey.currentContext!,
    //         listen: false)
    //     .fundDetail;
    // fundId = fundDetailData.id ?? 0;
    // log("fundDetailData : $fundDetailData");

    Future.delayed(Duration.zero, () async {
      final arg = (ModalRoute.of(context)?.settings.arguments ??
          <String, dynamic>{}) as Map;
      fundId = arg.containsKey("fundId") ? arg["fundId"] : 0;

      // * depositVerify();
      FundDepositVerifyHelper().depositVerify(fundId: fundId);

      await FectOrderCubit().resetReviewSwitchFund();

      log("fundId : $fundId");
      // * Get my fund list
      await FectPortCubit().getMyFundList();

      // * get Fund List
      await FectFundCubit().getFundDetail(fundId: fundId);

      // * get Switch Fund
      await FectOrderCubit().getSwitchFund(fundId: fundId);

      // * get Order Fund
      await FectFundCubit().getFundList().then((value) {
        fundListData = BlocProvider.of<OrderFundListCubit>(
                NavigationService.navigatorKey.currentContext!,
                listen: false)
            .fundList
            .fundList;
        log("fundListData Order Fund : ${fundListData?.first.title}");

        // selectedFundTitle = fundListData!.first.title ?? "";
        log("selectedFundTitle : $selectedFundTitle");
        // selectedFundTitle = fundListData!.first.title ?? "";
        setState(() {});
      });

      setState(() {});
    });

    Future.delayed(Duration(milliseconds: 1500), () async {
      // * Fetch APIs.
      ModelGetSwitchFund response =
          await ApiOrderThreads().getSwitchFundThreads(fundId: fundId);
      log("Check SwitchFund reponse : ${modelGetSwitchFundToJson(response)}");
      double fundMaxUnit = response.maxUnit ?? 0.0;
      log("fundMaxUnit : $fundMaxUnit");
      if (fundMaxUnit <= 0) {
        ConfirmSwitching().checkUnitBottomSheetModal("0", context, () async {
          for (var i = 0; i < 2; i++) {
            Constant.backToPrev(context);
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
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
          // รายละเอียดกองทุน
          title: getCustomFont(context.t.fundDetails, 22, Colors.white, 1,
              fontWeight: FontWeight.w700, textAlign: TextAlign.center),
        ),
        // appBar: appBar(context),
        body: Container(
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
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          getVerSpace(FetchPixels.getPixelHeight(40.0)),
                          Row(
                            children: [
                              vm.isDark
                                  ? getCustomFont(context.t.strategyChangeOut,
                                      16, font_Green, 2,
                                      fontWeight: FontWeight.w600)
                                  : getCustomLinearGradientFont(
                                      // กลยุทธเปลี่ยนออก
                                      context.t.strategyChangeOut,
                                      16,
                                      2,
                                      fontWeight: FontWeight.bold)
                            ],
                          ),
                          getVerSpace(FetchPixels.getPixelHeight(16.0)),
                          cardFund(),
                          getVerSpace(FetchPixels.getPixelHeight(16.0)),
                          BlocBuilder<GetSwitchFundCubit, GetSwitchFundState>(
                            builder: (context, state) {
                              if (state is GetSwitchFundLoaded) {
                                ModelGetSwitchFund getSwitchFund =
                                    state.contents;
                                double minUnit = getSwitchFund.minUnit ?? 0.0;
                                double maxUnit = getSwitchFund.maxUnit ?? 0.0;

                                minUnitFund = minUnit;
                                maxUnitFund = maxUnit;

                                String minUnitText = FundHelper()
                                    .setPriceNumberFormatFourDigit(
                                        price: minUnit);
                                String maxUnitText = FundHelper()
                                    .setPriceNumberFormatFourDigit(
                                        price: maxUnit);

                                return Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        var newFormat = FundHelper()
                                            .setPriceNumberFormatFourDigit(
                                                price: minUnit);
                                        var valuePrice = newFormat;
                                        amountController.text = valuePrice;
                                        unitTotal = "$minUnit";
                                        unitTotalValue = minUnit;
                                        amountValue = minUnit;
                                        selectedFundTitle = null;
                                        setState(() {});

                                        if (amountController.text.isNotEmpty &&
                                            selectedFundId != 00000) {
                                          var params = {
                                            "fundIdForm": fundId,
                                            "fundIdTo": selectedFundId,
                                            "unit": unitTotalValue
                                          };

                                          FectOrderCubit().getReviewSwitchFund(
                                              params: params);
                                        }
                                      },
                                      child: Row(
                                        children: [
                                          getRichTextCustomFont(
                                              context.t.minimum,
                                              13,
                                              Repository.darkPlatinumBlackColor(
                                                  context),
                                              2,
                                              fontWeight: FontWeight.w400),
                                          getHorSpace(
                                              FetchPixels.getPixelWidth(8)),
                                          getRichTextCustomFont("$minUnitText",
                                              14, merkleTealColor, 2,
                                              fontWeight: FontWeight.w600),
                                          getHorSpace(
                                              FetchPixels.getPixelWidth(8)),
                                          getRichTextCustomFont(
                                              context.t.unit,
                                              13,
                                              Repository.darkPlatinumBlackColor(
                                                  context),
                                              2,
                                              fontWeight: FontWeight.w400),
                                        ],
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        var newFormat = FundHelper()
                                            .setPriceNumberFormatFourDigit(
                                                price: maxUnit);
                                        var valuePrice = newFormat;
                                        amountController.text = valuePrice;
                                        unitTotal = "$maxUnit";
                                        unitTotalValue = maxUnit;
                                        amountValue = maxUnit;
                                        selectedFundTitle = null;
                                        setState(() {});

                                        if (amountController.text.isNotEmpty &&
                                            selectedFundId != 00000) {
                                          var params = {
                                            "fundIdForm": fundId,
                                            "fundIdTo": selectedFundId,
                                            "unit": unitTotalValue
                                          };

                                          FectOrderCubit().getReviewSwitchFund(
                                              params: params);
                                        }
                                      },
                                      child: Row(
                                        children: [
                                          getRichTextCustomFont(
                                              context.t.maximum,
                                              13,
                                              Repository.darkPlatinumBlackColor(
                                                  context),
                                              2,
                                              fontWeight: FontWeight.w400),
                                          getHorSpace(
                                              FetchPixels.getPixelWidth(8)),
                                          getRichTextCustomFont(maxUnitText, 14,
                                              merkleTealColor, 2,
                                              fontWeight: FontWeight.w600),
                                          getHorSpace(
                                              FetchPixels.getPixelWidth(8)),
                                          getRichTextCustomFont(
                                              context.t.unit,
                                              13,
                                              Repository.darkPlatinumBlackColor(
                                                  context),
                                              2,
                                              fontWeight: FontWeight.w400),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              }
                              return const SizedBox();
                            },
                          ),
                          getVerSpace(FetchPixels.getPixelHeight(8.0)),

                          // totalUnitWidget(
                          //     minUnitFund: minUnitFund,
                          //     maxUnitFund: maxUnitFund),
                          Column(
                            children: [
                              Row(
                                children: [
                                  getCustomFont(
                                      context.t.numberofunits,
                                      15,
                                      Repository.darkPlatinumBlackColor(
                                          context),
                                      2,
                                      fontWeight: FontWeight.w400),
                                ],
                              ),
                              getVerSpace(FetchPixels.getPixelHeight(8.0)),
                              SizedBox(
                                child: TextFieldWidget(
                                  keyText: amountFieldKey,
                                  hintText: "0.0000",
                                  textAlignRight: true,
                                  borderColor: borderColor,
                                  controller: amountController,
                                  focusNode: amountFocusNode,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                          decimal: true),
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                        RegExp(r'^[0-9.,]+(\.[0-9.,]{0,4})?$')),
                                    // ThousandSeparatorDecimalFormatter(
                                    //     decimalDigits: 4),
                                    ThousandSeparatorDecimalFormatterHelper(
                                        decimalDigits: 4),
                                    // ThousandsFormatter(
                                    //   formatter: NumberFormat('#,###.####'),
                                    //   allowFraction: true,
                                    // ),
                                  ],
                                  onFocusChange: (hasFocus) {
                                    print("hasFocus : ${hasFocus}");
                                    if (hasFocus) {
                                      setState(() {
                                        amountFocusNodeColorTextField =
                                            blueColor;
                                        amountFocusNode.canRequestFocus = true;
                                      });
                                    } else {
                                      log("minUnitFund : $minUnitFund , maxUnitFund : $maxUnitFund");
                                      log("amountController : ${amountController.text}");

                                      if (amountController.text.isNotEmpty &&
                                          selectedFundId != 00000) {
                                        double amountData = double.parse(
                                            amountController.text
                                                .replaceAll(",", ""));

                                        log("amountData : $amountData ");

                                        if (amountData > maxUnitFund) {
                                          var newFormat = FundHelper()
                                              .setPriceNumberFormatFourDigit(
                                                  price: maxUnitFund);
                                          var valuePrice = newFormat;

                                          unitTotal = "$maxUnitFund";
                                          unitTotalValue = maxUnitFund;
                                          amountController.text = valuePrice;
                                        }

                                        var params = {
                                          "fundIdForm": fundId,
                                          "fundIdTo": selectedFundId,
                                          "unit": unitTotalValue
                                        };

                                        FectOrderCubit().getReviewSwitchFund(
                                            params: params);
                                      }

                                      setState(() {
                                        amountFocusNodeColorTextField =
                                            borderColor;
                                        amountFocusNode.canRequestFocus = false;
                                      });
                                    }
                                  },
                                  onChangedFunction: (value) async {
                                    log("fundId : $fundId");
                                    log("value : $value");

                                    // if (value == "") {
                                    //   log("zzzzzzz");
                                    //   await FectOrderCubit()
                                    //       .resetReviewSwitchFund();
                                    // }

                                    setState(() {
                                      onChangeData = true;
                                    });

                                    if (value == "") {
                                      amountController.text = "";
                                      unitTotal = "0.0";
                                      unitTotalValue = 0.0;
                                      selectedFundId = 00000;
                                      // selectedFundTitle = "เลือกกลยุทธ์";
                                      // selectedFundTitle = "";
                                      selectedFundTitle =
                                          fundListData!.first.title ?? "";
                                      setState(() {});

                                      // _timer.cancel();

                                      await Future.delayed(
                                          Duration(milliseconds: 4000));

                                      await FectOrderCubit()
                                          .resetReviewSwitchFund();
                                    } else {
                                      unitTotal = value.replaceAll(",", "");
                                      unitTotalValue = double.parse(unitTotal);

                                      if (unitTotalValue > minUnitFund) {
                                        if (amountController.text.isNotEmpty &&
                                            selectedFundId != 00000) {
                                          double amountData = double.parse(
                                              amountController.text
                                                  .replaceAll(",", ""));

                                          log("amountData : $amountData ");

                                          if (amountData > maxUnitFund) {
                                            var newFormat = FundHelper()
                                                .setPriceNumberFormatFourDigit(
                                                    price: maxUnitFund);
                                            var valuePrice = newFormat;

                                            unitTotal = "$maxUnitFund";
                                            unitTotalValue = maxUnitFund;
                                            amountController.text = valuePrice;
                                          }

                                          var params = {
                                            "fundIdForm": fundId,
                                            "fundIdTo": selectedFundId,
                                            "unit": unitTotalValue
                                          };

                                          FectOrderCubit().getReviewSwitchFund(
                                              params: params);
                                        }
                                      } else {
                                        // amountController.text = "";
                                        // unitTotal = "0.0";
                                        // unitTotalValue = 0.0;
                                        // selectedFundId = 00000;
                                        // selectedFundTitle = "เลือกกลยุทธ์";
                                        setState(() {});
                                        await Future.delayed(
                                            Duration(milliseconds: 200));

                                        await FectOrderCubit()
                                            .resetReviewSwitchFund();
                                      }
                                    }

                                    setState(() {});
                                  },
                                ),
                              ),
                            ],
                          ),

                          getVerSpace(FetchPixels.getPixelHeight(24.0)),
                          Row(
                            children: [
                              // กลยุทธ์เปลี่ยนเข้า
                              vm.isDark
                                  ? getCustomFont(context.t.strategyChangeInto,
                                      16, font_Green, 2,
                                      fontWeight: FontWeight.w600)
                                  : getCustomLinearGradientFont(
                                      context.t.strategyChangeInto, 16, 2,
                                      fontWeight: FontWeight.w600),
                            ],
                          ),
                          getVerSpace(FetchPixels.getPixelHeight(8.0)),

                          //  Dropdown
                          unitTotalValue > 0
                              ? Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: FetchPixels.getPixelHeight(8)),
                                  child: BlocBuilder<OrderFundListCubit,
                                      OrderFundListState>(
                                    builder: (context, state) {
                                      if (state is OrderFundListLoading) {
                                        return Stack(
                                          children: [
                                            dropdownDisableWidget(),
                                            Positioned.fill(
                                              child: Align(
                                                alignment: Alignment.center,
                                                child:
                                                    loadingProcessSystemWidget(),
                                              ),
                                            ),
                                          ],
                                        );
                                      }
                                      if (state is OrderFundListLoaded) {
                                        ModelFundList getFundList =
                                            state.contents;
                                        List<FundList> fundList =
                                            getFundList.fundList ?? [];
                                        List<FundList> _fundList = [];
                                        // _fundList.add(FundList(
                                        //   id: 00000,
                                        //   title: "เลือกกลยุทธ์",
                                        //   subTitle: "เลือกกลยุทธ์",
                                        // ));
                                        for (FundList element in fundList) {
                                          if (element.id != fundId) {
                                            _fundList.add(element);
                                          }
                                        }
                                        return Row(
                                          children: [
                                            Expanded(
                                              child: Container(
                                                height:
                                                    FetchPixels.getPixelHeight(
                                                        70),
                                                decoration: BoxDecoration(
                                                  boxShadow: [
                                                    BoxShadow(
                                                        color: shadowColor,
                                                        blurRadius: 3,
                                                        offset:
                                                            const Offset(0, 0))
                                                  ],
                                                  color:
                                                      Repository.darkCardColor(
                                                          context),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10.0),
                                                ),
                                                child: getPaddingWidget(
                                                  EdgeInsets.symmetric(
                                                    horizontal: horspace,
                                                  ),
                                                  dropDown(
                                                      listData: _fundList,
                                                      selectedDefault:
                                                          selectedFundTitle,
                                                      // selectedDefault:
                                                      //     selectedFundTitle,
                                                      unitTotal:
                                                          amountController.text,
                                                      onChanged: (value) {
                                                        for (FundList element
                                                            in _fundList) {
                                                          if (element.title ==
                                                              value) {
                                                            selectedFundId =
                                                                element.id ?? 0;
                                                            selectedFundTitle =
                                                                element.title ??
                                                                    "";
                                                            // unitTotal =
                                                            //     amountController.text;

                                                            // unitTotalValue =
                                                            //     double.parse(
                                                            //         amountController
                                                            //             .text
                                                            //             .replaceAll(
                                                            //                 ",", ""));

                                                            var params = {
                                                              "fundIdForm":
                                                                  fundId,
                                                              "fundIdTo":
                                                                  selectedFundId,
                                                              "unit":
                                                                  unitTotalValue
                                                            };

                                                            log("params : $params");

                                                            FectOrderCubit()
                                                                .getReviewSwitchFund(
                                                                    params:
                                                                        params);
                                                          }
                                                        }

                                                        setState(() {
                                                          selectedFundTitle =
                                                              value;
                                                        });
                                                      }),
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      }
                                      return dropdownDisableWidget();
                                    },
                                  ),
                                )
                              : dropdownDisableWidget(),
                          getVerSpace(FetchPixels.getPixelHeight(16.0)),
                          Row(
                            children: [
                              // กลยุทธเปลี่ยนเข้า
                              // getCustomLinearGradientFont(
                              //     context.t.strategyChangeOut, 16, 2,
                              //     fontWeight: FontWeight.w600),
                            ],
                          ),
                          strategyOutCard(),
                          getVerSpace(FetchPixels.getPixelHeight(16.0)),
                          Row(
                            children: [
                              // กลยุทธเปลี่ยนเข้า
                              // getCustomLinearGradientFont(
                              //     context.t.strategyChangeInto, 16, 2,
                              //     fontWeight: FontWeight.w600),
                            ],
                          ),
                          strategyInCard(),
                        ],
                      ),
                    ),
                  ),
                  getVerSpace(FetchPixels.getPixelHeight(16.0)),
                  vm.isDark
                      ? getButton(
                          context, font_Green,
                          context.t.next,
                          Colors.black,
                          () async {
                            if (unitTotal != "" && selectedFundId != 00000) {
                              if (unitTotalValue < minUnitFund) {
                                await GeneralBottomSheet().failedBottomSheet(
                                    NavigationService
                                        .navigatorKey.currentContext!, () {
                                  Navigator.pop(NavigationService
                                      .navigatorKey.currentContext!);
                                },
                                    tiltle: "Failed",
                                    detail:
                                        "จำนวนหน่วยน้อยกว่าขั้นต่ำ").then(
                                    (value) {});

                                return;
                              }

                              if (unitTotalValue > maxUnitFund) {
                                await GeneralBottomSheet().failedBottomSheet(
                                    NavigationService
                                        .navigatorKey.currentContext!, () {
                                  Navigator.pop(NavigationService
                                      .navigatorKey.currentContext!);
                                },
                                    tiltle: context.t.failed,
                                    detail: context.t
                                        .unitsExceedsMaximum).then((value) {});

                                return;
                              }
                              ConfirmSwitching().switchingBottomSheetModal(
                                context,
                                () async {
                                  if (amountController.text != "") {
                                    // incorrect minimum deposit
                                    log("switching submit unitTotalValue : $unitTotalValue");
                                    log("switching submit minUnitFund : $minUnitFund");

                                    var request = {
                                      "fundIdForm": fundId,
                                      "fundIdTo": selectedFundId,
                                      "unit": unitTotalValue
                                    };
                                    log("request : $request");
                                    padNumberSwitchBottomSheet(
                                      context,
                                      params: request,
                                    );
                                  }
                                  // Constant.sendToNext(
                                  //     context, Routes.switchingStepperScreenRoute);
                                },
                                strategyOutCard(),
                                strategyInCard(),
                              );
                            }
                          },
                          16,
                          isBorder: true,
                          borderColor: merklefontGreen,
                          borderWidth: 1.5,
                          weight: FontWeight.w600,
                          buttonHeight: FetchPixels.getPixelHeight(60),
                          borderRadius: BorderRadius.circular(
                              FetchPixels.getPixelHeight(15)),
                          // buttonHeight: FetchPixels.getPixelHeight(60)
                        )
                      : getLinearGradientButton(
                          context,
                          context.t.next,
                          Colors.white,
                          () async {
                            if (unitTotal != "" && selectedFundId != 00000) {
                              if (unitTotalValue < minUnitFund) {
                                await GeneralBottomSheet().failedBottomSheet(
                                    NavigationService
                                        .navigatorKey.currentContext!, () {
                                  Navigator.pop(NavigationService
                                      .navigatorKey.currentContext!);
                                },
                                    tiltle: "Failed",
                                    detail:
                                        "จำนวนหน่วยน้อยกว่าขั้นต่ำ").then(
                                    (value) {});

                                return;
                              }

                              if (unitTotalValue > maxUnitFund) {
                                await GeneralBottomSheet().failedBottomSheet(
                                    NavigationService
                                        .navigatorKey.currentContext!, () {
                                  Navigator.pop(NavigationService
                                      .navigatorKey.currentContext!);
                                },
                                    tiltle: context.t.failed,
                                    detail: context.t
                                        .unitsExceedsMaximum).then((value) {});

                                return;
                              }
                              ConfirmSwitching().switchingBottomSheetModal(
                                context,
                                () async {
                                  if (amountController.text != "") {
                                    // incorrect minimum deposit
                                    log("switching submit unitTotalValue : $unitTotalValue");
                                    log("switching submit minUnitFund : $minUnitFund");

                                    var request = {
                                      "fundIdForm": fundId,
                                      "fundIdTo": selectedFundId,
                                      "unit": unitTotalValue
                                    };
                                    log("request : $request");
                                    padNumberSwitchBottomSheet(
                                      context,
                                      params: request,
                                    );
                                  }
                                  // Constant.sendToNext(
                                  //     context, Routes.switchingStepperScreenRoute);
                                },
                                strategyOutCard(),
                                strategyInCard(),
                              );
                            }
                          },
                          16,
                          weight: FontWeight.w600,
                          borderRadius: BorderRadius.circular(
                              FetchPixels.getPixelHeight(15)),
                          buttonHeight: FetchPixels.getPixelHeight(60),
                          isLinearGradient: true,
                          linearGradient:
                              unitTotal != "" && selectedFundId != 00000
                                  ? linearGradientBnt
                                  : linearDisableGradientBnt,
                        ),
                  getVerSpace(FetchPixels.getPixelHeight(24.0)),
                ],
              )),
        ));
  }

  Widget dropdownDisableWidget() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: FetchPixels.getPixelHeight(8)),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: FetchPixels.getPixelHeight(60),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                      color: shadowColor,
                      blurRadius: 0,
                      offset: const Offset(0, 0))
                ],
                color: merkleGrey20Color,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: getPaddingWidget(
                EdgeInsets.symmetric(
                  horizontal: horspace,
                ),
                dropDisableDown(
                    listData: fundListDefaultSelected,
                    selectedDefault: selectedFundTitle,
                    unitTotal: amountController.text,
                    onChanged: (value) {}),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget cardFundDefaultWidget({flag = "in"}) {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(boxShadow: [
              BoxShadow(
                  color: shadowColor,
                  blurRadius: 23,
                  offset: const Offset(0, 7))
            ], color: Colors.white, borderRadius: BorderRadius.circular(20.0)),
            child: Stack(
              children: [
                Container(
                  child: getPaddingWidget(
                      EdgeInsets.symmetric(
                          horizontal: horspace,
                          vertical: FetchPixels.getPixelHeight(20)),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (flag == "in") ...[
                            Center(
                              child: getCustomFont(
                                "${context.t.strategyChangeInto}",
                                16,
                                success,
                                1,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                          if (flag == "out") ...[
                            Center(
                              child: getCustomFont(
                                "${context.t.strategyChangeOut}",
                                16,
                                merkleErrorColor,
                                1,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],

                          // กลยุทธ์
                          getCustomFont(
                            context.t.strategy,
                            14,
                            grey40,
                            2,
                            fontWeight: FontWeight.w400,
                          ),
                          getVerSpace(FetchPixels.getPixelHeight(8.0)),
                          getCustomFont(
                            "",
                            16,
                            HexColor('#30313D'),
                            2,
                            fontWeight: FontWeight.w600,
                          ),
                          getCustomFont(
                              '--------------------------------------------------------------',
                              16,
                              grey40.withOpacity(0.3),
                              1,
                              overflow: TextOverflow.clip,
                              fontWeight: FontWeight.w600),
                          textBelowCard(
                              context.t.numberofunits,
                              grey40,
                              14.0,
                              FontWeight.w400,
                              context.t.unitprice,
                              grey40,
                              14.0,
                              FontWeight.w400),
                          getVerSpace(FetchPixels.getPixelHeight(8.0)),
                          textBelowCard(
                              "",
                              merkleErrorColor,
                              16.0,
                              FontWeight.w600,
                              "",
                              Colors.black,
                              16.0,
                              FontWeight.w600),
                          getVerSpace(FetchPixels.getPixelHeight(16.0)),
                          textBelowCard(
                              '${context.t.performanceFee}*',
                              grey40,
                              14.0,
                              FontWeight.w400,
                              '${context.t.switchInFee}*',
                              grey40,
                              14.0,
                              FontWeight.w400),
                          getVerSpace(FetchPixels.getPixelHeight(16.0)),
                          textBelowCard(
                            '',
                            grey40,
                            14.0,
                            FontWeight.w400,
                            'มูลค่าสุทธิ*',
                            grey40,
                            14.0,
                            FontWeight.w400,
                          ),
                          getVerSpace(
                            FetchPixels.getPixelHeight(8.0),
                          ),
                          textBelowCard("", Colors.black, 16.0, FontWeight.w600,
                              "", Colors.black, 16.0, FontWeight.w600),
                        ],
                      )),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: getSvgImage(
                    'merkle/circle_layout.svg',
                    width: FetchPixels.getPixelWidth(200),
                    height: FetchPixels.getPixelHeight(150),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget strategyOutCard() {
    return selectedFundTitle == null
        ? Container(
            decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                      color: shadowColor,
                      blurRadius: 23,
                      offset: const Offset(0, 7))
                ],
                color: Repository.darkCardColor(context),
                borderRadius: BorderRadius.circular(20.0)),
            child: Stack(
              children: [
                Container(
                  child: getPaddingWidget(
                      EdgeInsets.symmetric(
                          horizontal: horspace,
                          vertical: FetchPixels.getPixelHeight(20)),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: getCustomFont(
                              "${context.t.strategyChangeOut}",
                              16,
                              merkleErrorColor,
                              1,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          // กลยุทธ์
                          getCustomFont(
                            context.t.strategy,
                            14,
                            grey40,
                            2,
                            fontWeight: FontWeight.w400,
                          ),
                          getVerSpace(FetchPixels.getPixelHeight(8.0)),
                          getCustomFont(
                            "",
                            16,
                            HexColor('#30313D'),
                            2,
                            fontWeight: FontWeight.w600,
                          ),
                          getCustomFont(
                              '--------------------------------------------------------------',
                              16,
                              grey40.withOpacity(0.3),
                              1,
                              overflow: TextOverflow.clip,
                              fontWeight: FontWeight.w600),
                          textBelowCard(
                              context.t.numberofunits,
                              grey40,
                              14.0,
                              FontWeight.w400,
                              context.t.unitprice,
                              grey40,
                              14.0,
                              FontWeight.w400),
                          getVerSpace(FetchPixels.getPixelHeight(8.0)),
                          textBelowCard(
                              "",
                              merkleErrorColor,
                              16.0,
                              FontWeight.w600,
                              "",
                              Colors.black,
                              16.0,
                              FontWeight.w600),
                          getVerSpace(FetchPixels.getPixelHeight(16.0)),
                          textBelowCard(
                              '${context.t.performanceFee}*',
                              grey40,
                              14.0,
                              FontWeight.w400,
                              '${context.t.switchInFee}*',
                              grey40,
                              14.0,
                              FontWeight.w400),
                          getVerSpace(FetchPixels.getPixelHeight(8.0)),
                          textBelowCard("", Colors.black, 16.0, FontWeight.w600,
                              "", Colors.black, 16.0, FontWeight.w600),

                          getVerSpace(FetchPixels.getPixelHeight(16.0)),
                          textBelowCard('', grey40, 14.0, FontWeight.w400,
                              'มูลค่าสุทธิ*', grey40, 14.0, FontWeight.w400),
                          getVerSpace(FetchPixels.getPixelHeight(8.0)),

                          textBelowCard("", Colors.black, 16.0, FontWeight.w600,
                              "", Colors.black, 16.0, FontWeight.w600),
                        ],
                      )),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: getSvgImage(
                    'merkle/circle_layout.svg',
                    width: FetchPixels.getPixelWidth(200),
                    height: FetchPixels.getPixelHeight(150),
                  ),
                ),
              ],
            ),
          )
        : BlocBuilder<ReviewSwitchFundCubit, ReviewSwitchFundState>(
            builder: (context, state) {
              if (state is ReviewSwitchLoading) {
                return Container(
                  height: FetchPixels.getPixelHeight(370),
                  decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                            color: shadowColor,
                            blurRadius: 23,
                            offset: const Offset(0, 7))
                      ],
                      color: Repository.darkCardColor(context),
                      borderRadius: BorderRadius.circular(20.0)),
                  child: Stack(
                    children: [
                      Container(
                        child: getPaddingWidget(
                            EdgeInsets.symmetric(
                                horizontal: horspace,
                                vertical: FetchPixels.getPixelHeight(20)),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Center(
                                  child: getCustomFont(
                                    "${context.t.strategyChangeOut}",
                                    16,
                                    merkleErrorColor,
                                    1,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                // กลยุทธ์
                                getCustomFont(
                                  context.t.strategy,
                                  14,
                                  grey40,
                                  2,
                                  fontWeight: FontWeight.w400,
                                ),
                                getVerSpace(FetchPixels.getPixelHeight(8.0)),
                                loadingProcessSystemWidget(),
                                getCustomFont(
                                    '--------------------------------------------------------------',
                                    16,
                                    grey40.withOpacity(0.3),
                                    1,
                                    overflow: TextOverflow.clip,
                                    fontWeight: FontWeight.w600),
                                textBelowCard(
                                    context.t.numberofunits,
                                    grey40,
                                    14.0,
                                    FontWeight.w400,
                                    context.t.unitprice,
                                    grey40,
                                    14.0,
                                    FontWeight.w400),
                                getVerSpace(FetchPixels.getPixelHeight(8.0)),
                                loadingProcessSystemWidget(),
                                getVerSpace(FetchPixels.getPixelHeight(16.0)),
                                textBelowCard(
                                    '${context.t.performanceFee}*',
                                    grey40,
                                    14.0,
                                    FontWeight.w400,
                                    '${context.t.switchInFee}*',
                                    grey40,
                                    14.0,
                                    FontWeight.w400),
                                getVerSpace(FetchPixels.getPixelHeight(8.0)),
                                loadingProcessSystemWidget(),

                                getVerSpace(FetchPixels.getPixelHeight(16.0)),
                                textBelowCard(
                                    '',
                                    grey40,
                                    14.0,
                                    FontWeight.w400,
                                    'มูลค่าสุทธิ*',
                                    grey40,
                                    14.0,
                                    FontWeight.w400),
                                getVerSpace(FetchPixels.getPixelHeight(8.0)),

                                // loadingProcessSystemWidget(),
                              ],
                            )),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: getSvgImage(
                          'merkle/circle_layout.svg',
                          width: FetchPixels.getPixelWidth(200),
                          height: FetchPixels.getPixelHeight(150),
                        ),
                      ),
                    ],
                  ),
                );
              }
              if (state is ReviewSwitchLoaded) {
                ModelReviewSwitchFund reviewSwitchFund = state.contents;
                var titleText = "";
                var unitSwText = "";
                var pricePerUnitText = "";
                var feeText = "";
                var changeFeeText = "";
                var totalText = "";
                String feePercent = "";
                String changFeePercent = "";
                if (reviewSwitchFund.switchingOut != null) {
                  var title = reviewSwitchFund.switchingOut?.title ?? "";
                  var unitSw = reviewSwitchFund.switchingOut?.unit ?? "";
                  var pricePerUnit =
                      reviewSwitchFund.switchingOut?.pricePerUnit ?? "";
                  var fee = reviewSwitchFund.switchingOut?.fee ?? "";
                  var changeFee =
                      reviewSwitchFund.switchingOut?.changeFee ?? "";
                  var total = reviewSwitchFund.switchingOut?.total ?? "";
                  var changeFeeCheck =
                      reviewSwitchFund.switchingOut?.changeFee ?? 0;
                  var feeCheck = reviewSwitchFund.switchingOut?.fee ?? 0;

                  unitSw = FundHelper()
                      .setPriceNumberFormatFourDigit(price: unitSw ?? 0);
                  pricePerUnit = FundHelper()
                      .setPriceNumberFormatFourDigit(price: pricePerUnit ?? 0);
                  changeFee = FundHelper()
                      .setPriceNumberFormatTwoDigit(price: changeFee ?? 0);
                  fee = FundHelper()
                      .setPriceNumberFormatTwoDigit(price: fee ?? 0);
                  total = FundHelper()
                      .setPriceNumberFormatTwoDigit(price: total ?? 0);

                  titleText = "$title";
                  unitSwText = "$unitSw";
                  pricePerUnitText = "$pricePerUnit";
                  feeText = "$fee";
                  changeFeeText = "$changeFee";

                  if (feeCheck > 0) {
                    // feeText += " %";
                    double checkFeeValue = feeCheck / 100;
                    feePercent = checkFeeValue.toString();
                  } else {
                    feePercent = '0.00';
                  }
                  if (changeFeeCheck > 0) {
                    // changeFeeText += " %";
                    double changeFeeValue = changeFeeCheck / 100;
                    changFeePercent = changeFeeValue.toString();
                  } else {
                    changFeePercent = "0.00";
                  }

                  totalText = "$total";
                }

                return Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                  color: shadowColor,
                                  blurRadius: 23,
                                  offset: const Offset(0, 7))
                            ],
                            color: Repository.darkCardColor(context),
                            borderRadius: BorderRadius.circular(20.0)),
                        child: Stack(
                          children: [
                            Container(
                              child: getPaddingWidget(
                                  EdgeInsets.symmetric(
                                      horizontal: horspace,
                                      vertical: FetchPixels.getPixelHeight(20)),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Center(
                                        child: getCustomFont(
                                          "${context.t.strategyChangeOut}",
                                          16,
                                          merkleErrorColor,
                                          1,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      // กลยุทธ์
                                      getCustomFont(
                                        context.t.strategy,
                                        14,
                                        grey40,
                                        2,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      getVerSpace(
                                          FetchPixels.getPixelHeight(8.0)),
                                      getCustomFont(
                                        "$titleText",
                                        16,
                                        Repository.darkPlatinumBlackColor(
                                            context),
                                        2,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      getCustomFont(
                                          '--------------------------------------------------------------',
                                          16,
                                          grey40.withOpacity(0.3),
                                          1,
                                          overflow: TextOverflow.clip,
                                          fontWeight: FontWeight.w600),
                                      textBelowCard(
                                          context.t.numberofunits,
                                          grey40,
                                          14.0,
                                          FontWeight.w400,
                                          context.t.unitprice,
                                          grey40,
                                          14.0,
                                          FontWeight.w400),
                                      getVerSpace(
                                          FetchPixels.getPixelHeight(8.0)),
                                      textBelowCard(
                                          "$unitSwText หน่วย",
                                          merkleErrorColor,
                                          16.0,
                                          FontWeight.w600,
                                          "$pricePerUnitText บาท",
                                          Repository.darkPlatinumBlackColor(
                                              context),
                                          16.0,
                                          FontWeight.w600),
                                      getVerSpace(
                                          FetchPixels.getPixelHeight(16.0)),
                                      textBelowCard(
                                          '${context.t.performanceFee}*',
                                          grey40,
                                          14.0,
                                          FontWeight.w400,
                                          '${context.t.switchInFee}*',
                                          grey40,
                                          14.0,
                                          FontWeight.w400),
                                      getVerSpace(
                                          FetchPixels.getPixelHeight(8.0)),
                                      textBelowCard(
                                          "$feeText($feePercent%PL)",
                                          Repository.darkPlatinumBlackColor(
                                              context),
                                          16.0,
                                          FontWeight.w600,
                                          "$changeFeeText($changFeePercent%)",
                                          Repository.darkPlatinumBlackColor(
                                              context),
                                          16.0,
                                          FontWeight.w600),

                                      getVerSpace(
                                          FetchPixels.getPixelHeight(16.0)),
                                      textBelowCard(
                                          '',
                                          grey40,
                                          14.0,
                                          FontWeight.w400,
                                          'มูลค่าสุทธิ*',
                                          grey40,
                                          14.0,
                                          FontWeight.w400),
                                      getVerSpace(
                                          FetchPixels.getPixelHeight(8.0)),

                                      textBelowCard(
                                          "",
                                          Colors.black,
                                          16.0,
                                          FontWeight.w600,
                                          "$totalText บาท",
                                          Repository.darkPlatinumBlackColor(
                                              context),
                                          16.0,
                                          FontWeight.w600),
                                    ],
                                  )),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: getSvgImage(
                                'merkle/circle_layout.svg',
                                width: FetchPixels.getPixelWidth(200),
                                height: FetchPixels.getPixelHeight(150),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }
              return cardFundDefaultWidget(flag: "out");
            },
          );
  }

  Widget strategyInCard() {
    return BlocBuilder<ReviewSwitchFundCubit, ReviewSwitchFundState>(
      builder: (context, state) {
        if (state is ReviewSwitchLoaded) {
          ModelReviewSwitchFund reviewSwitchFund = state.contents;
          var titleText = "";
          var unitSwInText = "";
          var pricePerUnitText = "";
          var feeText = "";
          var changeFeeText = "";
          var totalText = "";
          String feePercent = "";
          String changFeePercent = "";
          if (reviewSwitchFund.switchingOut != null) {
            String title = reviewSwitchFund.switchingIn?.title ?? "";
            var unitSwIn = reviewSwitchFund.switchingIn?.unit ?? 0;
            var pricePerUnit = reviewSwitchFund.switchingIn?.pricePerUnit ?? 0;
            var changeFee = reviewSwitchFund.switchingIn?.changeFee ?? 0;
            var changeFeeCheck = reviewSwitchFund.switchingIn?.changeFee ?? 0;
            var fee = reviewSwitchFund.switchingIn?.fee ?? 0;
            // var feeCheck = 150;
            var feeCheck = reviewSwitchFund.switchingIn?.fee ?? 0;
            var total = reviewSwitchFund.switchingIn?.total ?? 0;

            unitSwIn = FundHelper()
                .setPriceNumberFormatFourDigit(price: unitSwIn ?? 0);
            pricePerUnit = FundHelper()
                .setPriceNumberFormatFourDigit(price: pricePerUnit ?? 0);
            changeFee = FundHelper()
                .setPriceNumberFormatTwoDigit(price: changeFee ?? 0);
            // fee = FundHelper().setPriceNumberFormatTwoDigit(price: 150 ?? 0);
            fee = FundHelper().setPriceNumberFormatTwoDigit(price: fee ?? 0);
            total =
                FundHelper().setPriceNumberFormatTwoDigit(price: total ?? 0);

            titleText = "$title";
            unitSwInText = "$unitSwIn";
            pricePerUnitText = "$pricePerUnit";
            feeText = "$fee";
            changeFeeText = "$changeFee";
            log("changeFeeText : ${changeFeeCheck}");
            if (feeCheck > 0) {
              // feeText += " %";
              double checkFeeValue = feeCheck / 100;
              feePercent = checkFeeValue.toString();
            } else {
              feePercent = '0.00';
            }
            if (changeFeeCheck > 0) {
              // changeFeeText += " %";
              double changeFeeValue = changeFeeCheck / 100;
              changFeePercent = changeFeeValue.toString();
            } else {
              changFeePercent = "0.00";
            }
            totalText = "$total";
          }

          return Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                            color: shadowColor,
                            blurRadius: 23,
                            offset: const Offset(0, 7))
                      ],
                      color: Repository.darkCardColor(context),
                      borderRadius: BorderRadius.circular(20.0)),
                  child: Stack(
                    children: [
                      Container(
                        child: getPaddingWidget(
                            EdgeInsets.symmetric(
                                horizontal: horspace,
                                vertical: FetchPixels.getPixelHeight(20)),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Center(
                                  child: getCustomFont(
                                    "${context.t.strategyChangeInto}",
                                    16,
                                    success,
                                    1,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                // กลยุทธ์
                                getCustomFont(context.t.strategy, 14, grey40, 2,
                                    fontWeight: FontWeight.w400),
                                getVerSpace(FetchPixels.getPixelHeight(8.0)),
                                getCustomFont(
                                    "$titleText",
                                    16,
                                    Repository.darkPlatinumBlackColor(context),
                                    2,
                                    fontWeight: FontWeight.w600),
                                getCustomFont(
                                    '--------------------------------------------------------------',
                                    overflow: TextOverflow.clip,
                                    16,
                                    grey40.withOpacity(0.3),
                                    1,
                                    fontWeight: FontWeight.w600),
                                textBelowCard(
                                    context.t.numberofunits,
                                    grey40,
                                    14.0,
                                    FontWeight.w400,
                                    context.t.unitprice,
                                    grey40,
                                    14.0,
                                    FontWeight.w400),
                                getVerSpace(FetchPixels.getPixelHeight(8.0)),
                                textBelowCard(
                                    "$unitSwInText หน่วย",
                                    success,
                                    16.0,
                                    FontWeight.w600,
                                    "$pricePerUnitText บาท",
                                    Repository.darkPlatinumBlackColor(context),
                                    16.0,
                                    FontWeight.w600),
                                getVerSpace(FetchPixels.getPixelHeight(16.0)),
                                textBelowCard(
                                    '${context.t.performanceFee}*',
                                    grey40,
                                    14.0,
                                    FontWeight.w400,
                                    '${context.t.switchInFee}*',
                                    grey40,
                                    14.0,
                                    FontWeight.w400),
                                getVerSpace(FetchPixels.getPixelHeight(8.0)),
                                textBelowCard(
                                    "$feeText($feePercent%PL)",
                                    Repository.darkPlatinumBlackColor(context),
                                    16.0,
                                    FontWeight.w600,
                                    "$changeFeeText($changeFeeText%)",
                                    Repository.darkPlatinumBlackColor(context),
                                    16.0,
                                    FontWeight.w600),

                                getVerSpace(FetchPixels.getPixelHeight(16.0)),
                                textBelowCard(
                                    '',
                                    grey40,
                                    14.0,
                                    FontWeight.w400,
                                    'มูลค่าสุทธิ*',
                                    grey40,
                                    14.0,
                                    FontWeight.w400),
                                getVerSpace(FetchPixels.getPixelHeight(8.0)),
                                textBelowCard(
                                  "",
                                  Colors.black,
                                  16.0,
                                  FontWeight.w600,
                                  "$totalText บาท",
                                  Repository.darkPlatinumBlackColor(context),
                                  16.0,
                                  FontWeight.w600,
                                ),
                              ],
                            )),
                      ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: getSvgImage(
                          'merkle/increase_capital_mark.svg',
                          width: FetchPixels.getPixelWidth(262),
                          height: FetchPixels.getPixelHeight(180),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }

        return cardFundDefaultWidget(flag: "in");
      },
    );
  }

  Widget textBelowCard(
    dynamic labelLeft,
    Color labelLeftColor,
    double labelLeftSize,
    FontWeight labelLeftfontWeight,
    dynamic labelRight,
    Color labelRightColor,
    double labelRightSize,
    FontWeight labelRightfontWeight,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        getCustomFont("$labelLeft", labelLeftSize, labelLeftColor, 2,
            fontWeight: labelLeftfontWeight),
        getCustomFont("$labelRight", labelRightSize, labelRightColor, 2,
            fontWeight: labelRightfontWeight),
      ],
    );
  }

  Widget totalUnitWidget({minUnitFund = 0.0, maxUnitFund = 0.0}) {
    return Column(
      children: [
        Row(
          children: [
            getCustomFont('จำนวนหน่วย', 15, Colors.black, 2,
                fontWeight: FontWeight.w400),
          ],
        ),
        getVerSpace(FetchPixels.getPixelHeight(8.0)),
        SizedBox(
          child: TextFieldWidget(
            keyText: amountFieldKey,
            hintText: "0.0",
            textAlignRight: true,
            borderColor: borderColor,
            controller: amountController,
            focusNode: amountFocusNode,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.allow(RegExp(r'^(\d+)?\.?\d{0,4}'))
            ],
            onFocusChange: (hasFocus) {
              print("hasFocus : ${hasFocus}");
              if (hasFocus) {
                setState(() {
                  amountFocusNodeColorTextField = blueColor;
                  amountFocusNode.canRequestFocus = true;
                });
              } else {
                log("minUnitFund : $minUnitFund , maxUnitFund : $maxUnitFund");

                if (amountController.text.isNotEmpty) {
                  //   double amountValueData = double.parse(amountValue);

                  //   if (amountValueData > unitWithDrawInit) {
                  //     amountValue = unitWithDrawInit.toString();
                  //     amountController.text = amountValue;
                  //   }
                  //   FectOrderCubit().calculateWithDrawFundCubit(
                  //     fundId: fundId,
                  //     unit: amountValue,
                  //   );
                  // } else {
                  //   FectOrderCubit().calculateWithDrawFundCubit(
                  //     fundId: fundId,
                  //     unit: 0,
                  //   );
                }

                setState(() {
                  amountFocusNodeColorTextField = borderColor;
                  amountFocusNode.canRequestFocus = false;
                });
              }
            },
            onChangedFunction: (value) async {
              log("fundId : $fundId");
              log("value : $value");
              unitTotal = value;
              // var params = {
              //   "fundIdForm": fundId,
              //   "fundIdTo": selectedFundId,
              //   "unit": unitTotal
              // };

              // FectOrderCubit().getReviewSwitchFund(params: params);
              // FectOrderCubit().calculateWithDrawFundCubit(
              //   fundId: fundId,
              //   unit: value,
              // );

              setState(() {});
            },
          ),
        ),
      ],
    );
  }

  Widget cardFund() {
    return BlocBuilder<FundDetailCubit, FundDetailState>(
      builder: (context, state) {
        if (state is FundDetailLoaded) {
          ModelFundDetail fundDetail = state.contents;
          int id = fundDetail.id ?? 0;
          fundId = id;
          String title = fundDetail.title ?? "";
          String subTitle = fundDetail.subTitle ?? "";
          bool isActive = fundDetail.isActive ?? false;
          bool isSpecial = fundDetail.isSpecial ?? false;
          // bool isMyFundDetail = fundDetail.isMyFund ?? false;
          // bool isRecommend = fundDetail.isRecommend ?? false;
          // bool isFavorite = fundDetail.isFavorite ?? false;

          bool isMyFundDetail = false;
          bool isRecommend = false;
          bool isFavorite = false;
          // bool isSpecial = true;
          bool isShowOverview = fundDetail.isShowOverview ?? false;
          bool isShowRatio = fundDetail.isShowRatio ?? false;
          bool isShowRisk = fundDetail.isShowRisk ?? false;
          bool isShowFee = fundDetail.isShowFee ?? false;
          // String description = fundDetail.description ?? "";
          // String subDescription = fundDetail.subDescription ?? "";

          String description = "";
          String subDescription = "";
          return Stack(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: FetchPixels.getPixelHeight(81),
                      decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                                color: shadowColor,
                                blurRadius: 23,
                                offset: const Offset(0, 4))
                          ],
                          color: Repository.darkCardColor(context),
                          borderRadius: BorderRadius.circular(10.0)),
                      child: getPaddingWidget(
                          EdgeInsets.symmetric(horizontal: horspace),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              vm.isDark
                                  ? getCustomFont(
                                      subTitle,
                                      22,
                                      StylesDark.merkleblue_dark,
                                      2,
                                      fontWeight: FontWeight.w700,
                                    )
                                  : getCustomLinearGradientFont(
                                      title,
                                      22,
                                      2,
                                      fontWeight: FontWeight.w700,
                                    ),
                              getCustomFont(
                                subTitle,
                                15,
                                Repository.darkPlatinumTealColor(context),
                                2,
                                fontWeight: FontWeight.w400,
                              )
                            ],
                          )),
                    ),
                  ),
                ],
              ),
              Positioned(
                right: 0,
                // child: getSvgImage(
                //   'merkle/coin_graphic_right.svg',
                //   height: FetchPixels.getPixelHeight(81),
                // ),
                child: getAssetImage('merkle/coin_graphic_right.png'),
              )
            ],
          );
        }
        return SizedBox();
      },
    );
  }

  Widget dropDown({
    required List<FundList> listData,
    required selectedDefault,
    required unitTotal,
    required onChanged,
  }) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2<String>(
        isExpanded: true,
        hint: Row(
          children: [
            Expanded(
              child: getCustomFont('เลือกกลยุทธ์', 16, HexColor('#6E768A'), 2,
                  fontWeight: FontWeight.w400),
            ),
          ],
        ),
        items: listData
            .map((FundList item) => DropdownMenuItem<String>(
                  value: item.title,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      vm.isDark
                          ? getCustomFont(
                              item.title ?? "",
                              16,
                              StylesDark.merkleblue_dark,
                              2,
                              fontWeight: FontWeight.w700,
                            )
                          : getCustomLinearGradientFont(item.title ?? "", 16, 2,
                              fontWeight: FontWeight.w700),
                      getCustomFont(item.subTitle ?? "", 14,
                          Repository.darkPlatinumTealColor(context), 2,
                          fontWeight: FontWeight.w400),
                      getVerSpace(FetchPixels.getPixelHeight(8.0)),
                    ],
                  ),
                ))
            .toList(),
        // value: '',
        value: selectedDefault,
        onChanged: onChanged,
        buttonStyleData: ButtonStyleData(
          height: FetchPixels.getPixelHeight(60),
          width: FetchPixels.getPixelHeight(80),
          // padding: const EdgeInsets.only(left: 14, right: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Repository.darkCardColor(context),
          ),
          elevation: 0,
        ),
        iconStyleData: IconStyleData(
          icon: Icon(
            Icons.keyboard_arrow_down,
          ),
          iconSize: 14,
          iconEnabledColor: Repository.darkPlatinumBlackColor(context),
          iconDisabledColor: Colors.grey,
        ),
        dropdownStyleData: DropdownStyleData(
          // padding: EdgeInsets.symmetric(horizontal: horspace),
          maxHeight: FetchPixels.getPixelHeight(320),
          width: FetchPixels.getPixelHeight(360),
          // width: FetchPixels.getPixelHeight(double.infinity),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Repository.darkCardColor(context),
          ),
          offset: const Offset(-20, 0),
          scrollbarTheme: ScrollbarThemeData(
            radius: const Radius.circular(40),
            thickness: MaterialStateProperty.all<double>(6),
            thumbVisibility: MaterialStateProperty.all<bool>(true),
          ),
        ),
        menuItemStyleData: MenuItemStyleData(
          height: FetchPixels.getPixelHeight(64),
          padding: EdgeInsets.only(left: 14, right: 14),
        ),
      ),
    );
  }

  Widget dropDisableDown({
    required List<FundList> listData,
    required selectedDefault,
    required unitTotal,
    required onChanged,
  }) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2<String>(
        isExpanded: true,
        hint: Row(
          children: [
            Expanded(
              child: getCustomFont('เลือกกลยุทธ์', 16, HexColor('#6E768A'), 2,
                  fontWeight: FontWeight.w400),
            ),
          ],
        ),
        items: [],
        value: "",
        onChanged: onChanged,
        buttonStyleData: ButtonStyleData(
          height: FetchPixels.getPixelHeight(50),
          width: FetchPixels.getPixelHeight(80),
          // padding: const EdgeInsets.only(left: 14, right: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: merkleGrey20Color,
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
          // padding: EdgeInsets.symmetric(horizontal: horspace),
          maxHeight: FetchPixels.getPixelHeight(320),
          width: FetchPixels.getPixelHeight(360),
          // width: FetchPixels.getPixelHeight(double.infinity),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.white,
          ),
          offset: const Offset(-20, 0),
          scrollbarTheme: ScrollbarThemeData(
            radius: const Radius.circular(40),
            thickness: MaterialStateProperty.all<double>(6),
            thumbVisibility: MaterialStateProperty.all<bool>(true),
          ),
        ),
        menuItemStyleData: MenuItemStyleData(
          height: FetchPixels.getPixelHeight(80),
          padding: EdgeInsets.only(left: 14, right: 14),
        ),
      ),
    );
  }
}
