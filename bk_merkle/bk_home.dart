import 'dart:async';
import 'dart:developer';
import 'dart:ui';

import 'package:Merkle/app/data/data_json_2.dart';
import 'package:Merkle/app/models/merkle/model_period.dart';
import 'package:Merkle/app/models/model_bitcoinAddictNews.dart';
import 'package:Merkle/app/models/model_cryptomind.dart';
import 'package:Merkle/app/models/model_reddit.dart';
import 'package:Merkle/app/view/chart/chartType/line_chart2.dart';
import 'package:Merkle/base/app/view/base_screen.dart';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:stepper_a/stepper_a.dart';

import '../../../../base/color_data.dart';
import '../../../../base/constant.dart';
import '../../../../base/linear_gradient_data.dart';
import '../../../../base/pref_data.dart';
import '../../../../base/resizer/fetch_pixels.dart';
import '../../../../base/widget_utils.dart';
import '../../../../gen/strings.g.dart';
import '../../../../repo/repository.dart';
import '../../../../services/api/shared/api_shared_threads.dart';
import '../../../../services/cubit/tools/fetch_api_cubit.dart';
import '../../../../services/maintenance/maintenance_service.dart';
import '../../../cubit/cubit_kyc_verify/kyc_verify_cubit.dart';
import '../../../data/data_file.dart';
import '../../../models/merkle/model_verify_kyc.dart';
import '../../../models/merkle/shared/model_profile.dart';
import '../../../models/merkle/shared/model_shared_app_setting.dart';
import '../../../models/model_news.dart';
import '../../../models/model_portfolio.dart';
import '../../../models/model_trend.dart';
import '../../../routes/app_routes.dart';
import '../../appbar/appbar_home_widget.dart';
import '../../appbar/appbar_widget.dart';
import '../../chart/chartType/line_chart.dart';
import '../detail_screen.dart';
import 'customize_screen/customize_screen.dart';

class TabHome extends StatefulWidget {
  const TabHome({Key? key}) : super(key: key);

  @override
  State<TabHome> createState() => _TabHomeState();
}

class _TabHomeState extends State<TabHome> {
  var horspace = FetchPixels.getPixelHeight(20);
  ValueNotifier selectedPage = ValueNotifier(0);
  ValueNotifier selectedPageCoin = ValueNotifier(0);
  final _controller = PageController();
  List<ModelPortfolio> portfolioLists = DataFile.portfolioList;
  List<ModelTrend> trendLists = DataFile.trendList;
  List<ModelNews> newsLists = DataFile.newsList;
  List<ModelCryptomindNews> cryptoMindList = DataFile.cryptoMind;
  List<ModelbitcoinNews> bitcoinNews = DataFile.bitcoinAddictNews;
  List<Color> gradientColors = [graphCard1.withOpacity(0.1), graphCard2];
  List<ItemPeriod> periodList = [];
  String selectedPeriod = "0";

  List<ModelReddit> redditNewscard = DataFile.redditNews;
  List<String> _keys = ['0', '1', '2', '3', '4', '5'];

  Map<String, dynamic> getOrderData(String key) {
    final defaultMap = {'id': '0', 'name': 'Option 0', 'done': false};
    final listOfData = [
      {'id': '0', 'name': coinCard(), 'done': false},
      {'id': '1', 'name': newsMerkle(), 'done': false},
      {'id': '2', 'name': strategyRecommendation(), 'done': false},
      {'id': '3', 'name': hotKeys(), 'done': false},
      {
        'id': '4',
        'name': getPaddingWidget(
          EdgeInsets.symmetric(horizontal: horspace),
          marketTrendList(),
        ),
        'done': false
      },
      {'id': '5', 'name': customScreenButton(), 'done': false},
    ];
    // log('check listOfData : $listOfData');
    return listOfData.firstWhere((data) => data['id'] == key,
        orElse: () => defaultMap);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arg = (ModalRoute.of(context)?.settings.arguments ??
        <String, dynamic>{}) as Map;
    _keys = arg.containsKey("key") ? arg["key"] as List<String> : _keys;

    log("arguments arg : $arg");
    // log("_keys in AnotherScreen didChangeDependencies: $_keys");
  }

  @override
  void initState() {
    // TODO: implement initState

    super.initState();

    PeroidModel periodItems = PeroidModel.fromJson(DataJson2.Period);
    periodList = periodItems.items ?? [];

    print("Period Items : ${periodList[0].peroid}");

    // * get verify kyc คือ จำนวน total step
    FetchApi().fetchVerifyKycCubit();

    Future.delayed(Duration(microseconds: 100), () async {
      // * Check maintenance service
      await MaintenanceService().checkSetting();

      // * Check update consent
      ModelProfile itemProfile = await ApiSharedThreads().getProfileThreads();
      print("itemProfile : ${itemProfile.toJson()}");
      bool isCHeckedPrivacy =
          itemProfile.privacyConsentGivenAt != null ? true : false;
      if (isCHeckedPrivacy) {
        // Constant.sendToNext(context, Routes.consentRoute,
        //     arguments: {"tabHome": true});
      }
    });
  }

  Future<bool> checkLogin() async {
    bool isLogin = await PrefData.isLogIn();
    log('ss');
    return isLogin;
  }

  @override
  Widget build(BuildContext context) {
    FetchPixels(context);
    return BaseScreen(
      appBar: appBarHomeWidget(context),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(0),
            topRight: Radius.circular(0),
          ),
          color: Repository.primaryScreenColor(context),
        ),
        child: SafeArea(
            child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _keys.length,
                itemBuilder: (context, index) {
                  final key = _keys[index];
                  final data = getOrderData(key);
                  // log('check key in List $key');
                  // log('check data in List $data');
                  return Column(
                    children: [
                      getVerSpace(FetchPixels.getPixelHeight(19)),
                      data['name'],
                    ],
                  );
                },
              ),
            ),
            getVerSpace(FetchPixels.getPixelHeight(16.0)),
            // Expanded(
            //   child: SingleChildScrollView(
            //     child: AnimationLimiter(
            //       child: Column(
            //         children: AnimationConfiguration.toStaggeredList(
            //           duration: const Duration(milliseconds: 200),
            //           childAnimationBuilder: (widget) => SlideAnimation(
            //             verticalOffset: 44.0,
            //             child: FadeInAnimation(child: widget),
            //           ),
            //           children: [
            //             // //-------------Titleเมนู--------------
            //             // Container(
            //             //   margin: EdgeInsets.only(
            //             //       // top: FetchPixels.getPixelHeight(10),
            //             //       // left: FetchPixels.getPixelHeight(15),
            //             //       // bottom: FetchPixels.getPixelHeight(10),
            //             //       ),
            //             //   padding: EdgeInsets.symmetric(
            //             //     horizontal: horspace,
            //             //     vertical: FetchPixels.getPixelHeight(10),
            //             //   ),
            //             //   child: Row(
            //             //     mainAxisAlignment: MainAxisAlignment.start,
            //             //     children: [
            //             //       // * เมนูลัด
            //             //       getCustomFont(context.t.quickMenu, 15,
            //             //           Repository.textColor(context), 2,
            //             //           fontWeight: FontWeight.w700)
            //             //     ],
            //             //   ),
            //             // ),
            //             // //-------------Titleเมนู--------------
            //             // //-------------เมนูลัด--------------
            //             // hotKeys(),
            //             // //-------------เมนูลัด--------------
            //             // // getVerSpace(FetchPixels.getPixelHeight(19)),
            //             // // Ourstrategy(),
            //             // // getVerSpace(FetchPixels.getPixelHeight(19)),
            //             // //-------------กลยุทธ์แนะนำ--------------
            //             // strategyRecommendation(),
            //             // //-------------กลยุทธ์แนะนำ--------------
            //             // // getVerSpace(FetchPixels.getPixelHeight(24)),
            //             // //-------------การ์ดคริปโต--------------
            //             // coinCard(),
            //             // //-------------การ์ดคริปโต--------------

            //             // //-------------บทความMerkle--------------
            //             // newsMerkle(),
            //             // //-------------บทความMerkle--------------

            //             // getVerSpace(FetchPixels.getPixelHeight(12)),

            //             // //---------------------Title บทความ by cryptomind---------------------
            //             // // portfolioList(),

            //             // getVerSpace(FetchPixels.getPixelHeight(12)),
            //             // //-------------titleบทความ byBitcoint addict--------------
            //             // getPaddingWidget(
            //             //   EdgeInsets.symmetric(horizontal: horspace),
            //             //   Row(
            //             //     children: [
            //             //       getCustomFont(
            //             //           //* titleบทความ byBitcoint addict บทความ  by
            //             //           context.t.articlesBy,
            //             //           15,
            //             //           Repository.titleNewsColor(context),
            //             //           1,
            //             //           fontWeight: FontWeight.w600),
            //             //       getHorSpace(FetchPixels.getPixelWidth(8)),
            //             //       getSvgImage(Repository.btcAddictColor(context)),
            //             //     ],
            //             //   ),
            //             // ),

            //             // getVerSpace(FetchPixels.getPixelHeight(12)),
            //             // //-------------titleบทความ byBitcoint addict--------------

            //             // //-------------บทความ byBitcoint addict--------------
            //             // getPaddingWidget(
            //             //   EdgeInsets.symmetric(horizontal: horspace),
            //             //   bitcoinAddict(),
            //             // ),
            //             // //-------------บทความ byBitcoint addict--------------

            //             // //-------------footerดูทั้งหมด--------------
            //             // getVerSpace(FetchPixels.getPixelHeight(8)),
            //             // getPaddingWidget(
            //             //   EdgeInsets.symmetric(horizontal: horspace),
            //             //   Row(
            //             //     mainAxisAlignment: MainAxisAlignment.end,
            //             //     children: [
            //             //       GestureDetector(
            //             //         onTap: () {
            //             //           Constant.sendToNext(context,
            //             //               Routes.newsBitcoinAddictScreenRoute);
            //             //         },
            //             //         child: getCustomFont(
            //             //           //* ดูทั้งหมด (footerดูทั้งหมด)
            //             //           context.t.viewAll,
            //             //           15,
            //             //           merkleTealColor,
            //             //           1,
            //             //         ),
            //             //       )
            //             //     ],
            //             //   ),
            //             // ),
            //             // //-------------footerดูทั้งหมด--------------

            //             // //---------------------Title บทความ by cryptomind---------------------
            //             // getVerSpace(FetchPixels.getPixelHeight(12)),
            //             // getPaddingWidget(
            //             //   EdgeInsets.symmetric(horizontal: horspace),
            //             //   Row(
            //             //     children: [
            //             //       getCustomFont(
            //             //           //*บทความ  by
            //             //           context.t.articlesBy,
            //             //           15,
            //             //           Repository.titleNewsColor(context),
            //             //           1,
            //             //           fontWeight: FontWeight.w600),
            //             //       getHorSpace(FetchPixels.getPixelWidth(8)),
            //             //       getSvgImage(Repository.cryptomindColor(context)),
            //             //     ],
            //             //   ),
            //             // ),
            //             // //---------------------Title บทความ by cryptomind---------------------
            //             // getVerSpace(FetchPixels.getPixelHeight(12)),

            //             // //-------------บทความตลาด--------------
            //             // getPaddingWidget(
            //             //   EdgeInsets.symmetric(horizontal: horspace),
            //             //   marketTrendList(),
            //             // ),

            //             // //-------------บทความตลาด--------------

            //             // getVerSpace(FetchPixels.getPixelHeight(4)),

            //             // //-------------footerดูทั้งหมด--------------
            //             // getVerSpace(FetchPixels.getPixelHeight(8)),
            //             // getPaddingWidget(
            //             //   EdgeInsets.symmetric(horizontal: horspace),
            //             //   Row(
            //             //     mainAxisAlignment: MainAxisAlignment.end,
            //             //     children: [
            //             //       GestureDetector(
            //             //         onTap: () {
            //             //           Constant.sendToNext(
            //             //               context, Routes.newsCryptoMindScreenRoute);
            //             //         },
            //             //         child: getCustomFont(
            //             //           //* footerดูทั้งหมด (ดูทั้งหมด)
            //             //           context.t.viewAll,
            //             //           15,
            //             //           merkleTealColor,
            //             //           1,
            //             //         ),
            //             //       )
            //             //     ],
            //             //   ),
            //             // ),
            //             // //-------------footerดูทั้งหมด--------------

            //             // //-------------ปฎิทินกิจกรรม--------------
            //             // activityCalendar(),
            //             // //-------------ปฎิทินกิจกรรม--------------
            //             // getVerSpace(FetchPixels.getPixelHeight(16.0)),

            //             // //-------------ข่าวสารcrypto Title--------------
            //             // getPaddingWidget(
            //             //     EdgeInsets.symmetric(
            //             //         horizontal: FetchPixels.getPixelWidth(horspace)),
            //             //     Row(
            //             //       children: [
            //             //         //*ข่าวสาร Crypto จากทั่วโลก
            //             //         getCustomFont(
            //             //             context.t.cryptoNewsFromAroundTheWorld,
            //             //             15,
            //             //             Repository.titleNewsColor(context),
            //             //             2,
            //             //             fontWeight: FontWeight.bold),
            //             //       ],
            //             //     )),
            //             // //-------------ข่าวสารcrypto Title--------------

            //             // //-------------Reddit--------------
            //             // getPaddingWidget(
            //             //     EdgeInsets.symmetric(
            //             //         horizontal: FetchPixels.getPixelWidth(horspace)),
            //             //     redditNewsList()),
            //             // //-------------Reddit--------------

            //             // //-------------Crypto Coffee Title--------------
            //             // getPaddingWidget(
            //             //     EdgeInsets.symmetric(horizontal: horspace),
            //             //     Row(
            //             //       children: [
            //             //         //*Crypto Coffee
            //             //         getCustomFont(context.t.cryptoCoffee, 15,
            //             //             Repository.titleNewsColor(context), 2,
            //             //             fontWeight: FontWeight.bold),
            //             //       ],
            //             //     )),
            //             // //-------------Crypto Coffee Title--------------

            //             // //-------------CryptocoffeeList--------------
            //             // getPaddingWidget(
            //             //     EdgeInsets.symmetric(horizontal: horspace),
            //             //     cryptocoffeeList()),
            //             //-------------CryptocoffeeList--------------
            //             getVerSpace(FetchPixels.getPixelHeight(16.0)),
            //             Row(
            //               mainAxisAlignment: MainAxisAlignment.center,
            //               children: [
            //                 Container(
            //                   width: FetchPixels.getPixelWidth(177),
            //                   height: FetchPixels.getPixelHeight(60),
            //                   child: getBorderLinearGradientButton(
            //                     context,
            //                     Colors.white,
            //                     "ปรับแต่งหน้าแรก",
            //                     () {
            //                       Constant.sendToNext(
            //                           context, Routes.customizeScreenRoute);
            //                     },
            //                     16,
            //                     weight: FontWeight.w600,
            //                     borderRadius: BorderRadius.circular(
            //                         FetchPixels.getPixelHeight(24)),
            //                     buttonHeight: FetchPixels.getPixelHeight(60),
            //                     buttonWidth: FetchPixels.getPixelWidth(177),
            //                     isBorder: true,
            //                     borderColor: Colors.white,
            //                     borderWidth: FetchPixels.getPixelHeight(2),
            //                     linearGradient: linearGradientBnt,
            //                   ),
            //                 ),
            //               ],
            //             ),
            //             getVerSpace(FetchPixels.getPixelHeight(16.0))
            //           ],
            //         ),
            //       ),
            //     ),
            //   ),
            // ),
            groupBtnInvestAndKyc(),
            getVerSpace(FetchPixels.getPixelHeight(16)),
          ],
        )

            // Stack(
            //   children: [
            //     ,
            //     Positioned(
            //       bottom: FetchPixels.getPixelHeight(16),
            //       left: 0,
            //       right: 0,
            //       child: groupBtnInvestAndKyc(),
            //     ),
            //     // kYCVerificationButtonWidget(),
            //   ],
            // ),
            ),
      ),
    );
  }

  Widget customScreenButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: FetchPixels.getPixelWidth(177),
          height: FetchPixels.getPixelHeight(60),
          child: getBorderLinearGradientButton(
            context,
            Colors.white,
            "ปรับแต่งหน้าแรก",
            () {
              Constant.sendToNext(context, Routes.customizeScreenRoute);
            },
            16,
            weight: FontWeight.w600,
            borderRadius: BorderRadius.circular(FetchPixels.getPixelHeight(24)),
            buttonHeight: FetchPixels.getPixelHeight(60),
            buttonWidth: FetchPixels.getPixelWidth(177),
            isBorder: true,
            borderColor: Colors.white,
            borderWidth: FetchPixels.getPixelHeight(2),
            linearGradient: linearGradientBnt,
          ),
        ),
      ],
    );
  }

  Widget groupBtnInvestAndKyc() {
    return Column(
      children: [
        // // * KYC / Verification
        kYCVerificationButtonWidget(),

        // getVerSpace(FetchPixels.getPixelHeight(10)),

        // // * เริ่มลงทุนกับเรา
        startInvestingUsButtonWidget(),
      ],
    );
  }

  //----------------------------------------------------------------------------------------------------------//
  // Hotkeys Fucntion
  Widget hotKeys() {
    return Container(
      height: FetchPixels.getPixelHeight(100),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(
          FetchPixels.getPixelHeight(14),
        ),
      ),
      // margin: EdgeInsets.symmetric(horizontal: horspace),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //ลงทุนกับ Merkle
          Expanded(
              // width: 50,
              // width: FetchPixels.getPixelHeight(80),
              child: Column(
            children: [
              getSvgImage(
                Repository.darkHotkeys1Color(context),
                width: FetchPixels.getPixelHeight(32.0),
                height: FetchPixels.getPixelHeight(32.0),
              ),
              getVerSpace(FetchPixels.getPixelHeight(10)),
              Container(
                child: getCustomFont(
                    //*ลงทุนกับ Merkle
                    context.t.investmentWithMerkle,
                    13.0,
                    Repository.textColor(context),
                    3,
                    textAlign: TextAlign.center),
              )
            ],
          )),

          //เปรียบเทียบ กลยุทธ
          Expanded(
              // width: 70,
              // width: FetchPixels.getPixelHeight(80),
              child: Column(
            children: [
              Container(
                  child: getSvgImage(
                Repository.darkHotkeys2Color(context),
                width: FetchPixels.getPixelHeight(32.0),
                height: FetchPixels.getPixelHeight(32.0),
              )),
              getVerSpace(FetchPixels.getPixelHeight(10)),
              Container(
                child: getCustomFont(
                    //*เปรียบเทียบ กลยุทธ
                    context.t.compareStrategies,
                    13.0,
                    Repository.textColor(context),
                    2,
                    textAlign: TextAlign.center),
              )
            ],
          )),

          //ข่าวสาร ของเรา
          Expanded(
              // width: FetchPixels.getPixelHeight(80),
              child: Column(
            children: [
              Container(
                  child: getSvgImage(
                Repository.darkHotkeys3Color(context),
                width: FetchPixels.getPixelHeight(32.0),
                height: FetchPixels.getPixelHeight(32.0),
              )),
              getVerSpace(FetchPixels.getPixelHeight(10)),
              Container(
                child: getCustomFont(
                    //*ข่าวสาร ของเรา
                    context.t.ourNews,
                    13.0,
                    Repository.textColor(context),
                    2,
                    textAlign: TextAlign.center),
              )
            ],
          )),

          //บทความ Merkle
          Expanded(
              // width: 50,
              // width: FetchPixels.getPixelHeight(50),
              child: Column(
            children: [
              Container(
                  child: getSvgImage(
                Repository.darkHotkeys4Color(context),
                width: FetchPixels.getPixelHeight(32.0),
                height: FetchPixels.getPixelHeight(32.0),
              )),
              getVerSpace(FetchPixels.getPixelHeight(10)),
              Container(
                child: getCustomFont(
                    //*บทความ Merkle
                    context.t.merkleArticles,
                    13.0,
                    Repository.textColor(context),
                    2,
                    textAlign: TextAlign.center),
              )
            ],
          )),

          //ติดต่อ สอบถาม
          Expanded(
              // width: 50,
              // width: FetchPixels.getPixelHeight(80),
              child: Column(
            children: [
              Container(
                  child: getSvgImage(
                Repository.darkHotkeys5Color(context),
                width: FetchPixels.getPixelHeight(32.0),
                height: FetchPixels.getPixelHeight(32.0),
              )),
              getVerSpace(FetchPixels.getPixelHeight(10)),
              Container(
                child: getCustomFont(
                    //*ติดต่อ สอบถาม
                    context.t.contactForInformation,
                    13.0,
                    Repository.textColor(context),
                    2,
                    textAlign: TextAlign.center),
              )
            ],
          )),
        ],
      ),
    );
  }

  Widget customFontsIncard(
      {required String label1,
      required String label2,
      required double fontSizeFN,
      required Color colorText1,
      required Color colorText2}) {
    return getPaddingWidget(
      EdgeInsets.symmetric(horizontal: horspace),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          getCustomFont(
            label1,
            fontSizeFN,
            colorText1,
            1,
          ),
          GestureDetector(
            // onTap: () {
            //   Constant.sendToNext(context, Routes.portfolioRoute);
            // },
            child: getCustomFont(
              label2,
              fontSizeFN,
              colorText2,
              1,
            ),
          )
        ],
      ),
    );
  }

  //------------CarouselSlidercardStrategy------------
  CarouselSlider OurcardSlider() {
    return CarouselSlider.builder(
        itemCount: 3,
        itemBuilder: (context, index, realIndex) {
          return TextOurcardStrategy();
        },
        options: CarouselOptions(
          // height: 230,
          height: FetchPixels.getPixelHeight(390),
          aspectRatio: 1.0,
          enlargeCenterPage: true,
          onPageChanged: (value, reason) {
            setState(() {
              selectedPage.value = value;
            });
          },
        ));
  }
  //------------CarouselSlidercardStrategy------------

  //---------------------รายละเอียดcardกลยุทธแนะนำ---------------------
  Widget TextOurcardStrategy() {
    return Column(
      children: [
        //---------------------cardด้านล่าง---------------------
        Stack(
          children: [
            Container(
              // padding: EdgeInsets.symmetric(vertical: 10.0),
              padding:
                  EdgeInsets.only(bottom: FetchPixels.getPixelHeight(10.0)),

              width: 376,
              // padding: EdgeInsets.only(left: FetchPixels.getPixelHeight(21), right:  FetchPixels.getPixelHeight(21)),
              // margin: EdgeInsets.symmetric(horizontal: horspace),
              decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(10.0))),
              child: Column(
                children: [
                  //-----------------------------M-BLOCK------------------------
                  Container(
                    // padding: EdgeInsets.symmetric(vertical: 10.0),
                    margin: EdgeInsets.symmetric(
                        horizontal: FetchPixels.getPixelWidth(20.0)),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            getVerSpace(FetchPixels.getPixelHeight(10.0)),
                            getCustomLinearGradientFont('M-BLOCK', 15, 2,
                                fontWeight: FontWeight.bold),
                            getVerSpace(FetchPixels.getPixelHeight(10.0)),
                            getCustomFont(
                                'Blockchain Infrastructure ', 13, grey40, 2,
                                fontWeight: FontWeight.bold),
                          ],
                        ),
                      ],
                    ),
                  ),
                  //-----------------------------M-BLOCK------------------------
                  getVerSpace(FetchPixels.getPixelHeight(3.0)),
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: FetchPixels.getPixelWidth(20.0)),
                    child: Row(
                      children: [
                        Expanded(
                          child: getCustomLinearGradientFont(
                              'กลยุทธ์จัดการเงินทุนนี้มีนโยบายเน้นลงทุนในสินทรัพย์ดิจิทัลที่เกี่ยวข้องกับเทคโนโลยี',
                              10,
                              2),
                        )
                      ],
                    ),
                  ),
                  getVerSpace(FetchPixels.getPixelHeight(10.0)),
                  //------------------------กราฟ-------------------------------
                  // Container(
                  //   width: 150,
                  //   height: 30,
                  //   decoration: BoxDecoration(
                  //       shape: BoxShape.rectangle, color: Colors.black),
                  //   child: Container(),
                  // ),
                  // LineChart2(),
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: FetchPixels.getPixelWidth(15.0)),
                    child: LineChart2(),
                  ),

                  getVerSpace(FetchPixels.getPixelHeight(10.0)),
                  customFontsIncard(
                      label1: 'NAV ปัจจุบัน',
                      label2: '12.000  บาท',
                      fontSizeFN: 11,
                      colorText1: merkleBlueColor,
                      colorText2: merkleBlueColor),
                  customFontsIncard(
                      label1: 'มูลค่า ณ วันที่',
                      label2: '17/03/2024',
                      fontSizeFN: 11,
                      colorText1: merkleBlueColor,
                      colorText2: merkleBlueColor),
                  customFontsIncard(
                      label1: 'ผลกำไรตั้งแต่ต้น',
                      label2: '56.00 %',
                      fontSizeFN: 11,
                      colorText1: merkleBlueColor,
                      colorText2: merkleTealColor),
                ],
              ),
            ),

            //---------------------cardด้านล่าง---------------------
            Positioned(
              left: 250.0,
              child: Container(
                padding: EdgeInsets.symmetric(
                    horizontal: FetchPixels.getPixelWidth(10.0)),
                decoration: BoxDecoration(
                    color: platinumColor,
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(10.0),
                        bottomRight: Radius.circular(10.0))),
                child: Column(
                  children: [
                    getCustomFont("4", 24, merkleBlueColor, 2,
                        fontWeight: FontWeight.bold),
                    getCustomFont("Risk", 15, merkleTealColor, 2)
                  ],
                ),
              ),
            )
          ],
        )
      ],
    );
  }
  //---------------------รายละเอียดcardกลยุทธแนะนำ---------------------

  Widget Ourstrategy() {
    return Container(
      // height: 260,
      height: FetchPixels.getPixelHeight(340),
      decoration: BoxDecoration(color: bgColor),
      child: Column(
        children: [
          //--------------------Header กุลยุทธ์แนะนำ------------------
          Container(
            margin: EdgeInsets.only(top: 5.0, bottom: 5.0),
            //*กลยุทธ์ของเรา
            child: rowItem(() {},
                label: context.t.ourStrategy, label2: "", fontSizeFN: 15),
          ),
          getVerSpace(FetchPixels.getPixelHeight(12)),
          //--------------------Header กุลยุทธ์แนะนำ------------------

          //--------------------ตัว Card------------------
          SizedBox(
            height: FetchPixels.getPixelHeight(270),
            child: Container(child: OurcardSlider()),
          ),
          //--------------------ตัว Card------------------

          //--------------------จุดสไลด์ใต้card------------------
          indicator(),
          //--------------------จุดสไลด์ใต้card------------------
        ],
      ),
    );
  }

  //----------------------------------------------------------------------------------------------------------//

  Widget strategyRecommendation() {
    return Container(
      // height: 260,
      // height: FetchPixels.getPixelHeight(330),
      decoration: BoxDecoration(color: Repository.strategyColor(context)),
      child: Column(
        children: [
          getVerSpace(FetchPixels.getPixelHeight(16)),
          //--------------------Header กุลยุทธ์แนะนำ------------------
          rowItem(() {},
              //*กลยุทธ์แนะนำ
              //*ดูทั้งหมด (กลยุทธ์แนะนำ)
              label: context.t.recommendedStrategy,
              label2: context.t.viewAll,
              fontSizeFN: 15),
          getVerSpace(FetchPixels.getPixelHeight(12)),
          //--------------------Header กุลยุทธ์แนะนำ------------------

          //--------------------ตัว Card------------------
          SizedBox(
            height: FetchPixels.getPixelHeight(230),
            child: Container(child: cardSlider()),
          ),
          //--------------------ตัว Card------------------
          getVerSpace(FetchPixels.getPixelHeight(16)),
          //--------------------จุดสไลด์ใต้card------------------
          indicator(),
          //--------------------จุดสไลด์ใต้card------------------
          getVerSpace(FetchPixels.getPixelHeight(8))
        ],
      ),
    );
  }

//-------------การ์ดเหรียญ--------------
  Widget coinCard() {
    return Container(
      decoration: BoxDecoration(color: Colors.transparent),
      child: Column(
        children: [
          getVerSpace(FetchPixels.getPixelHeight(24)),
          //-------------Titleราคาเหรียญ--------------
          getPaddingWidget(
            EdgeInsets.symmetric(horizontal: horspace),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //*ราคาเหรียญ
                getCustomFont(
                    context.t.coinPrice, 15, Repository.textColor(context), 1,
                    fontWeight: FontWeight.w700),
                // GestureDetector(
                //   onTap: () {
                //     Constant.sendToNext(context, Routes.portfolioRoute);
                //   },
                //   //*ดูทั้งหมด (ราคาเหรียญ)
                //   child: getCustomFont(
                //       context.t.viewAll, 13, merkleTealColor, 1,
                //       fontWeight: FontWeight.w400),
                // )
              ],
            ),
          ),
          //-------------Titleราคาเหรียญ--------------

          //-------------coinCard--------------
          SizedBox(
              height: FetchPixels.getPixelHeight(138), child: coinSlider()),
          //-------------coinCard--------------

          //-------------ตัวสไลด์ด้านล่าง--------------
          coinIndicator(),
          //-------------ตัวสไลด์ด้านล่าง--------------

          SizedBox(
            height: FetchPixels.getPixelHeight(10.0),
          )
        ],
      ),
    );
  }
  //-------------การ์ดเหรียญ--------------

  Widget cryptocoffeeList() {
    return SizedBox(
      width: double.infinity,
      height: FetchPixels.getPixelHeight(282),
      child: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: FetchPixels.getPixelHeight(10)),
        primary: false,
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: 4,
        itemBuilder: (context, index) {
          ModelPortfolio modelPortfolio = portfolioLists[index];
          return Container(
            decoration: BoxDecoration(
                color: Repository.cardHomeScreenColor(context),
                boxShadow: [
                  BoxShadow(
                      color: shadowColor,
                      blurRadius: 23,
                      offset: const Offset(0, 7))
                ],
                borderRadius: BorderRadius.all(Radius.circular(8.0))),
            margin: EdgeInsets.only(
              // top: 20,
              top: FetchPixels.getPixelHeight(0),
              right: FetchPixels.getPixelHeight(10),
              // left: index == 0 ? FetchPixels.getPixelHeight(10) : 0,
            ),
            // width: FetchPixels.getPixelHeight(180),
            // padding: EdgeInsets.symmetric(
            //     horizontal: FetchPixels.getPixelHeight(1)),
            child: Padding(
              padding: EdgeInsets.all(FetchPixels.getPixelHeight(8.0)),
              child: Column(
                children: [
                  //-------------รูปข่าวด้านบน---------------
                  ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(14),
                      topRight: Radius.circular(14),
                    ),
                    child: getAssetImage(
                      'merkle/cryptoCoffee.png',
                      // width: 160,
                      width: FetchPixels.getPixelHeight(300),
                      // height: FetchPixels.getPixelHeight(156),
                    ),
                  ),
                  //-------------รูปข่าวด้านบน---------------

                  //-------------detailsด้านล่าง---------------
                  Expanded(
                    child: Container(
                      // width: 160,
                      width: FetchPixels.getPixelHeight(300),
                      // padding: EdgeInsets.all(FetchPixels.getPixelHeight(15)),
                      margin:
                          EdgeInsets.only(top: FetchPixels.getPixelHeight(10)),
                      decoration: BoxDecoration(
                          color: Repository.cardHomeScreenColor(context),
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(12),
                              bottomLeft: Radius.circular(12))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // getCustomFont(
                          //     'Merkle Weekly Snapshot 11th - 15th March 2024',
                          //     11,
                          //     merkleBlueColor,
                          //     2),
                          Row(
                            children: [
                              Expanded(
                                child: getCustomFont(
                                    "ข่าวคริปโต | สรุปดราม่า!! Ledger ถูกโจมตี Hardware Wallet ยังเสี่ยงหรือไม่?? | Metamask ยังปลอดภัย",
                                    10,
                                    grey40,
                                    3),
                              ),
                              getHorSpace(FetchPixels.getPixelWidth(20.0)),
                              getSvgImage('merkle/Menu 3 dot.svg')
                            ],
                          ),

                          getVerSpace(FetchPixels.getPixelHeight(1)),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              getCustomFont('Cryptomind Group', 10,
                                  HexColor('#BEC5D3'), 2),
                              getVerSpace(FetchPixels.getPixelHeight(1)),
                              getCustomFont('367 views 3 months ago', 10,
                                  HexColor('#BEC5D3'), 2),
                            ],
                          )
                        ],
                      ),
                    ),
                  )
                  //-------------detailsด้านล่าง---------------
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget redditNewsList() {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: redditNewscard.length,
      primary: false,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        ModelReddit dataReddit = redditNewscard[index];

        return Container(
          margin: EdgeInsets.only(
              top: FetchPixels.getPixelHeight(5),
              // left: horspace,
              // right: horspace,
              bottom: FetchPixels.getPixelHeight(20)),
          padding: EdgeInsets.only(
              left: FetchPixels.getPixelHeight(16),
              right: FetchPixels.getPixelHeight(16),
              top: FetchPixels.getPixelHeight(16),
              bottom: FetchPixels.getPixelHeight(18)),
          decoration: BoxDecoration(
              color: Repository.cardHomeScreenColor(context),
              boxShadow: [
                BoxShadow(
                    color: shadowColor,
                    blurRadius: 10,
                    offset: const Offset(0, 10))
              ],
              borderRadius:
                  BorderRadius.circular(FetchPixels.getPixelHeight(14))),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  getSvgImage('merkle/redditLogosmall.svg'),
                  getHorSpace(FetchPixels.getPixelWidth(10.0)),
                  getCustomFont('RDDT', 13, Repository.textColor(context), 2),
                  getHorSpace(FetchPixels.getPixelWidth(10.0)),
                  getCustomFont('${dataReddit.date}', 13, grey40, 2),
                ],
              ),
              getVerSpace(FetchPixels.getPixelHeight(10)),
              Row(
                children: [
                  Expanded(
                      child: getCustomFont('${dataReddit.mainContent}', 16,
                          Repository.textColor(context), 3,
                          fontWeight: FontWeight.bold)),
                  getAssetImage('merkle/redditLogobigPNG.png')
                ],
              ),
              getVerSpace(FetchPixels.getPixelHeight(10)),
              Row(
                children: [
                  Expanded(
                    child: getCustomFont(
                        '${dataReddit.subContent}', 13, grey40, 3),
                  )
                ],
              )
            ],
          ),
        );
      },
    );
  }

  Widget activityCalendar() {
    return Column(
      children: [
        getPaddingWidget(
            EdgeInsets.symmetric(horizontal: horspace),
            Row(
              children: [
                getCustomFont(
                    //*ปฎิทินกิจกรรม
                    context.t.activityCalendar,
                    15,
                    Repository.titleNewsColor(context),
                    2,
                    fontWeight: FontWeight.bold)
              ],
            )),
        getVerSpace(FetchPixels.getPixelHeight(16.0)),
        Container(
          width: FetchPixels.getPixelWidth(374),
          height: FetchPixels.getPixelHeight(160),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Repository.cardHomeScreenColor(context),
            boxShadow: [
              BoxShadow(
                  color: shadowColor,
                  blurRadius: 23,
                  offset: const Offset(0, 7))
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              getAssetImage('merkle/doc_merkle1.png'),
              //*ยังไม่มีกิจกรรม
              getVerSpace(FetchPixels.getPixelHeight(8.0)),
              getCustomFont(context.t.noActivity, 15,
                  Repository.titleNewsColor(context), 2,
                  fontWeight: FontWeight.bold),
              getVerSpace(FetchPixels.getPixelHeight(8.0)),
              getCustomFont(
                  //*เรากำลังอัพเดตปฎิทินกิจกรรม เพื่อให้คุณได้เข้าถึงในไม่ช้า
                  context.t.weAreUpdatingOurCalendarOfEventsForYouToAccessSoon,
                  10,
                  grey40,
                  2),
            ],
          ),
        ),
      ],
    );
  }

  SizedBox newsList() {
    return SizedBox(
      height: FetchPixels.getPixelHeight(235),
      child: ListView.builder(
        itemCount: newsLists.length,
        primary: false,
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          ModelNews modelNews = newsLists[index];
          return Container(
            margin: EdgeInsets.only(
                right: FetchPixels.getPixelHeight(16),
                left: index == 0 ? FetchPixels.getPixelHeight(20) : 0),
            child: Column(
              children: [
                getAssetImage(modelNews.image ?? "",
                    width: FetchPixels.getPixelHeight(295),
                    height: FetchPixels.getPixelHeight(158)),
                Container(
                  width: FetchPixels.getPixelHeight(295),
                  padding: EdgeInsets.only(
                      left: FetchPixels.getPixelHeight(14),
                      top: FetchPixels.getPixelHeight(14),
                      bottom: FetchPixels.getPixelHeight(18)),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                            color: shadowColor,
                            blurRadius: 23,
                            offset: const Offset(0, 7))
                      ],
                      borderRadius: BorderRadius.vertical(
                          bottom:
                              Radius.circular(FetchPixels.getPixelHeight(14)))),
                  child: getCustomFont(
                      modelNews.name ?? "", 14, Colors.black, 1,
                      fontWeight: FontWeight.w600),
                )
              ],
            ),
          );
        },
      ),
    );
  }

  ListView bitcoinAddict() {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: bitcoinNews.length,
      primary: false,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        ModelbitcoinNews modelAddict = bitcoinNews[index];
        return Container(
          // width: FetchPixels.getPixelHeight(100),
          height: FetchPixels.getPixelHeight(100),
          padding: EdgeInsets.symmetric(
            // horizontal: FetchPixels.getPixelHeight(20.0),
            vertical: FetchPixels.getPixelHeight(5),
          ),
          child: GestureDetector(
              onTap: () {
                // PrefData.setTrendName(modelTrend.name ?? "");
                // PrefData.setTrendImage(modelTrend.image ?? "");
                // PrefData.setTrendCurrency(modelTrend.currency ?? "");
                // PrefData.setTrendPrice(modelTrend.price ?? 0.00);
                // PrefData.setTrendProfit(modelTrend.profit ?? "");
                Constant.sendToNext(context, Routes.newsPageScreenRoute,
                    arguments: {
                      'urlKey':
                          'https://api.flutter.dev/flutter/material/CircularProgressIndicator-class.html'
                    });
              },
              child: Card(
                color: Repository.cardHomeScreenColor(context), // Add this line
                surfaceTintColor: Colors.transparent,
                elevation: 5,
                shadowColor: shadowColor,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //-------------รูปข่าวด้านซ้าย---------------
                    ClipRRect(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          bottomLeft: Radius.circular(10)),
                      child: getAssetImage('${modelAddict.image}',
                          boxFit: BoxFit.cover, width: 78, height: 80),
                    ),
                    //-------------รูปข่าวด้านซ้าย---------------

                    //-------------detailsด้านขวา---------------
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: horspace),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: getCustomFont(
                                      '${modelAddict.title}',
                                      fontWeight: FontWeight.w400,
                                      13,
                                      Repository.textColor(context),
                                      2),
                                )
                              ],
                            ),
                            getVerSpace(FetchPixels.getPixelHeight(11)),
                            getCustomFont(
                                '${modelAddict.date}',
                                13,
                                fontWeight: FontWeight.w400,
                                subText,
                                2),
                          ],
                        ),
                      ),
                    ),
                    //-------------detailsด้านขวา---------------
                    Container(
                      margin: EdgeInsets.only(right: horspace),
                      child: getSvgImage(Repository.arrowInCardColor(context),
                          width: 24, height: 24),
                    )
                  ],
                ),
              )),
        );
      },
    );
  }

  ListView marketTrendList() {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: cryptoMindList.length,
      primary: false,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        ModelCryptomindNews modelAddict = cryptoMindList[index];
        return Container(
          // width: FetchPixels.getPixelHeight(100),
          height: FetchPixels.getPixelHeight(100),
          padding: EdgeInsets.symmetric(
            // horizontal: FetchPixels.getPixelHeight(20.0),
            vertical: FetchPixels.getPixelHeight(5),
          ),
          child: GestureDetector(
              onTap: () {
                // PrefData.setTrendName(modelTrend.name ?? "");
                // PrefData.setTrendImage(modelTrend.image ?? "");
                // PrefData.setTrendCurrency(modelTrend.currency ?? "");
                // PrefData.setTrendPrice(modelTrend.price ?? 0.00);
                // PrefData.setTrendProfit(modelTrend.profit ?? "");
                Constant.sendToNext(context, Routes.newsPageScreenRoute);
              },
              child: Card(
                color: Repository.cardHomeScreenColor(context), // Add this line
                surfaceTintColor: Colors.transparent,
                elevation: 5,
                shadowColor: shadowColor,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //-------------รูปข่าวด้านซ้าย---------------
                    ClipRRect(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          bottomLeft: Radius.circular(10)),
                      child: getAssetImage('${modelAddict.image}',
                          boxFit: BoxFit.cover, width: 78, height: 80),
                    ),
                    //-------------รูปข่าวด้านซ้าย---------------

                    //-------------detailsด้านขวา---------------
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: horspace),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: getCustomFont(
                                      '${modelAddict.title}',
                                      fontWeight: FontWeight.w400,
                                      13,
                                      Repository.textColor(context),
                                      2),
                                )
                              ],
                            ),
                            getVerSpace(FetchPixels.getPixelHeight(11)),
                            getCustomFont(
                                '${modelAddict.date}',
                                13,
                                fontWeight: FontWeight.w400,
                                subText,
                                2),
                          ],
                        ),
                      ),
                    ),
                    //-------------detailsด้านขวา---------------
                    Container(
                      margin: EdgeInsets.only(right: horspace),
                      child: getSvgImage(Repository.arrowInCardColor(context),
                          width: 24, height: 24),
                    )
                  ],
                ),
              )),
        );
      },
    );
  }

  ListView marketTrendListOld() {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: 4,
      primary: false,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        ModelTrend modelTrend = trendLists[index];
        return Container(
          // width: FetchPixels.getPixelHeight(100),
          height: FetchPixels.getPixelHeight(100),
          padding: EdgeInsets.symmetric(
            // horizontal: FetchPixels.getPixelHeight(20.0),
            vertical: FetchPixels.getPixelHeight(5),
          ),
          child: GestureDetector(
              onTap: () {
                // PrefData.setTrendName(modelTrend.name ?? "");
                // PrefData.setTrendImage(modelTrend.image ?? "");
                // PrefData.setTrendCurrency(modelTrend.currency ?? "");
                // PrefData.setTrendPrice(modelTrend.price ?? 0.00);
                // PrefData.setTrendProfit(modelTrend.profit ?? "");
                Constant.sendToNext(context, Routes.detailRoute);
              },
              child: Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //-------------รูปข่าวด้านซ้าย---------------
                    ClipRRect(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(14),
                          bottomLeft: Radius.circular(14)),
                      child: getAssetImage('news.png',
                          height: FetchPixels.getPixelHeight(90)),
                    ),
                    //-------------รูปข่าวด้านซ้าย---------------

                    //-------------detailsด้านขวา---------------
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(FetchPixels.getPixelHeight(15)),
                        // margin: EdgeInsets.symmetric(horizontal: horspace),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                              topRight: Radius.circular(14),
                              bottomRight: Radius.circular(14)),
                          boxShadow: [
                            BoxShadow(
                              // color: Colors.black,
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 12,
                              offset: Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: FetchPixels.getPixelWidth(160),
                                  child: getCustomFont(
                                      'Merkle Weekly Snapshot 11th - 15th March 2024',
                                      11,
                                      merkleBlueColor,
                                      2),
                                ),
                                getVerSpace(FetchPixels.getPixelHeight(11)),
                                getCustomFont('13/3/2024', 9, subText, 2),
                              ],
                            ),
                            getSvgImage('arrow_right.svg')
                          ],
                        ),
                      ),
                    ),
                    //-------------detailsด้านขวา---------------
                  ],
                ),
              )),
        );
      },
    );
  }

  ListView marketTrendListBackup() {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: 4,
      primary: false,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        ModelTrend modelTrend = trendLists[index];
        return GestureDetector(
          onTap: () {
            PrefData.setTrendName(modelTrend.name ?? "");
            PrefData.setTrendImage(modelTrend.image ?? "");
            PrefData.setTrendCurrency(modelTrend.currency ?? "");
            PrefData.setTrendPrice(modelTrend.price ?? 0.00);
            PrefData.setTrendProfit(modelTrend.profit ?? "");
            Constant.sendToNext(context, Routes.detailRoute);
          },
          child: Container(
            margin: EdgeInsets.only(
                left: horspace,
                right: horspace,
                bottom: FetchPixels.getPixelHeight(20)),
            padding: EdgeInsets.only(
                left: FetchPixels.getPixelHeight(16),
                right: FetchPixels.getPixelHeight(16),
                top: FetchPixels.getPixelHeight(16),
                bottom: FetchPixels.getPixelHeight(18)),
            decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      color: shadowColor,
                      blurRadius: 23,
                      offset: const Offset(0, 10))
                ],
                borderRadius:
                    BorderRadius.circular(FetchPixels.getPixelHeight(14))),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    getSvgImage(modelTrend.image ?? "",
                        height: FetchPixels.getPixelHeight(50),
                        width: FetchPixels.getPixelHeight(50)),
                    getHorSpace(FetchPixels.getPixelHeight(12)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        getCustomFont(
                            modelTrend.name ?? "", 15, Colors.black, 1,
                            fontWeight: FontWeight.w600),
                        getVerSpace(FetchPixels.getPixelHeight(3)),
                        getCustomFont(
                            modelTrend.currency ?? "", 15, subtextColor, 1,
                            fontWeight: FontWeight.w400)
                      ],
                    )
                  ],
                ),
                Column(
                  children: [
                    getCustomFont("\$${modelTrend.price}", 15, Colors.black, 1,
                        fontWeight: FontWeight.w600),
                    getVerSpace(FetchPixels.getPixelHeight(5)),
                    Wrap(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              color: modelTrend.profit![0] == "-"
                                  ? errorbg
                                  : successBg,
                              borderRadius: BorderRadius.circular(
                                  FetchPixels.getPixelHeight(21))),
                          padding: EdgeInsets.symmetric(
                              horizontal: FetchPixels.getPixelHeight(6),
                              vertical: FetchPixels.getPixelHeight(1)),
                          child: Row(
                            children: [
                              getSvgImage(modelTrend.profit![0] == "-"
                                  ? "error_icon.svg"
                                  : 'success_icon.svg'),
                              getHorSpace(FetchPixels.getPixelHeight(4)),
                              getCustomFont(
                                  modelTrend.profit ?? '',
                                  13,
                                  modelTrend.profit![0] == "-"
                                      ? errorColor
                                      : successColor,
                                  1,
                                  fontWeight: FontWeight.w400)
                            ],
                          ),
                        )
                      ],
                    )
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  PageView portfolioListTest() {
    PageController _controller = PageController();

    return PageView.builder(
      controller: _controller,
      onPageChanged: (value) {
        setState(() {
          selectedPage.value = value;
        });
      },
      itemCount: portfolioLists.length,
      itemBuilder: (context, index) {
        ModelPortfolio modelPortfolio = portfolioLists[index];
        return Container(
          margin: EdgeInsets.only(
              bottom: FetchPixels.getPixelHeight(25),
              right: FetchPixels.getPixelHeight(25),
              left: index == 0 ? FetchPixels.getPixelHeight(20) : 0),
          padding: EdgeInsets.only(
              left: FetchPixels.getPixelHeight(16),
              top: FetchPixels.getPixelHeight(16),
              right: FetchPixels.getPixelHeight(32)),
          decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                    color: shadowColor,
                    blurRadius: 15,
                    offset: const Offset(0, 10))
              ],
              borderRadius:
                  BorderRadius.circular(FetchPixels.getPixelHeight(14))),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              getSvgImage(modelPortfolio.image ?? "",
                  height: FetchPixels.getPixelHeight(50),
                  width: FetchPixels.getPixelHeight(50)),
              getHorSpace(FetchPixels.getPixelHeight(14)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  getCustomFont(modelPortfolio.name ?? "", 15, Colors.black, 1,
                      fontWeight: FontWeight.w600),
                  getVerSpace(FetchPixels.getPixelHeight(4)),
                  getCustomFont(
                      modelPortfolio.profit ?? "",
                      15,
                      modelPortfolio.profit![0] == "-"
                          ? errorColor
                          : successColor,
                      1,
                      fontWeight: FontWeight.w400),
                  getVerSpace(FetchPixels.getPixelHeight(6)),
                  getCustomFont(
                      "\$${modelPortfolio.price}", 18, Colors.black, 1,
                      fontWeight: FontWeight.w600),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  CarouselSlider coinSlider() {
    return CarouselSlider.builder(
        itemCount: portfolioLists.length,
        itemBuilder: (context, index, realIndex) {
          ModelPortfolio modelPortfolio = portfolioLists[index];
          return Container(
            margin: EdgeInsets.only(
                bottom: FetchPixels.getPixelHeight(25),
                top: FetchPixels.getPixelHeight(25),
                right: FetchPixels.getPixelHeight(25),
                left: index == 0 ? FetchPixels.getPixelHeight(25) : 0),
            padding: EdgeInsets.only(
                left: FetchPixels.getPixelHeight(16),
                // top: FetchPixels.getPixelHeight(16),
                right: FetchPixels.getPixelHeight(16)),
            decoration: BoxDecoration(
                color: Repository.coinCardColor(context),
                boxShadow: [
                  BoxShadow(
                      color: shadowColor,
                      blurRadius: 15,
                      offset: const Offset(0, 10))
                ],
                borderRadius:
                    BorderRadius.circular(FetchPixels.getPixelHeight(14))),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                getSvgImage(modelPortfolio.image ?? "",
                    height: FetchPixels.getPixelHeight(50),
                    width: FetchPixels.getPixelHeight(50)),
                getHorSpace(FetchPixels.getPixelHeight(14)),
                Expanded(
                  // width: FetchPixels.getPixelHeight(180),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: getCustomFont(modelPortfolio.name ?? "", 15,
                                Repository.textProfileColor(context), 2,
                                fontWeight: FontWeight.w600),
                          ),
                          getVerSpace(FetchPixels.getPixelHeight(4)),
                          getCustomFont("\$${modelPortfolio.price}", 13,
                              Repository.textProfileColor(context), 1,
                              fontWeight: FontWeight.w600),
                        ],
                      ),
                      getVerSpace(FetchPixels.getPixelHeight(6)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          getCustomFont("${modelPortfolio.currency}", 13,
                              Repository.textcoinCardColor(context), 1,
                              fontWeight: FontWeight.w600),
                          getCustomFont(
                              modelPortfolio.profit ?? "",
                              15,
                              modelPortfolio.profit![0] == "-"
                                  ? errorColor
                                  : successColor,
                              1,
                              fontWeight: FontWeight.w400),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
          ;
        },
        options: CarouselOptions(
          scrollDirection: Axis.horizontal,
          height: 230,
          aspectRatio: 1.0,
          enlargeCenterPage: true,
          onPageChanged: (value, reason) {
            setState(() {
              selectedPageCoin.value = value;
            });
          },
        ));
  }

  SizedBox portfolioListCarousel() {
    return SizedBox(
      height: FetchPixels.getPixelHeight(138),
      child: ListView.builder(
        padding: EdgeInsets.zero,
        primary: false,
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: 4,
        itemBuilder: (context, index) {
          ModelPortfolio modelPortfolio = portfolioLists[index];
          return Container(
            margin: EdgeInsets.only(
                bottom: FetchPixels.getPixelHeight(25),
                top: FetchPixels.getPixelHeight(25),
                right: FetchPixels.getPixelHeight(25),
                left: index == 0 ? FetchPixels.getPixelHeight(20) : 0),
            padding: EdgeInsets.only(
                left: FetchPixels.getPixelHeight(16),
                // top: FetchPixels.getPixelHeight(16),
                right: FetchPixels.getPixelHeight(16)),
            decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      color: shadowColor,
                      blurRadius: 15,
                      offset: const Offset(0, 10))
                ],
                borderRadius:
                    BorderRadius.circular(FetchPixels.getPixelHeight(14))),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                getSvgImage(modelPortfolio.image ?? "",
                    height: FetchPixels.getPixelHeight(50),
                    width: FetchPixels.getPixelHeight(50)),
                getHorSpace(FetchPixels.getPixelHeight(14)),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 150,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: getCustomFont(
                                modelPortfolio.name ?? "", 15, Colors.black, 2,
                                fontWeight: FontWeight.w600),
                          ),
                          getVerSpace(FetchPixels.getPixelHeight(4)),
                          getCustomFont(
                              "\$${modelPortfolio.price}", 18, Colors.black, 1,
                              fontWeight: FontWeight.w600),
                        ],
                      ),
                    ),
                    getVerSpace(FetchPixels.getPixelHeight(6)),
                    Container(
                      width: 150,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          getCustomFont("${modelPortfolio.currency}", 13,
                              Color(000000).withOpacity(0.6), 1,
                              fontWeight: FontWeight.w600),
                          getCustomFont(
                              modelPortfolio.profit ?? "",
                              15,
                              modelPortfolio.profit![0] == "-"
                                  ? errorColor
                                  : successColor,
                              1,
                              fontWeight: FontWeight.w400),
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }

  SizedBox portfolioList() {
    return SizedBox(
      height: FetchPixels.getPixelHeight(138),
      child: ListView.builder(
        padding: EdgeInsets.zero,
        primary: false,
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: 4,
        itemBuilder: (context, index) {
          ModelPortfolio modelPortfolio = portfolioLists[index];
          return Container(
            margin: EdgeInsets.only(
                bottom: FetchPixels.getPixelHeight(25),
                top: FetchPixels.getPixelHeight(25),
                right: FetchPixels.getPixelHeight(25),
                left: index == 0 ? FetchPixels.getPixelHeight(20) : 0),
            padding: EdgeInsets.only(
                left: FetchPixels.getPixelHeight(16),
                // top: FetchPixels.getPixelHeight(16),
                right: FetchPixels.getPixelHeight(16)),
            decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      color: shadowColor,
                      blurRadius: 15,
                      offset: const Offset(0, 10))
                ],
                borderRadius:
                    BorderRadius.circular(FetchPixels.getPixelHeight(14))),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                getSvgImage(modelPortfolio.image ?? "",
                    height: FetchPixels.getPixelHeight(50),
                    width: FetchPixels.getPixelHeight(50)),
                getHorSpace(FetchPixels.getPixelHeight(14)),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 150,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: getCustomFont(
                                modelPortfolio.name ?? "", 15, Colors.black, 2,
                                fontWeight: FontWeight.w600),
                          ),
                          getVerSpace(FetchPixels.getPixelHeight(4)),
                          getCustomFont(
                              "\$${modelPortfolio.price}", 18, Colors.black, 1,
                              fontWeight: FontWeight.w600),
                        ],
                      ),
                    ),
                    getVerSpace(FetchPixels.getPixelHeight(6)),
                    Container(
                      width: 150,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          getCustomFont("${modelPortfolio.currency}", 13,
                              Color(000000).withOpacity(0.6), 1,
                              fontWeight: FontWeight.w600),
                          getCustomFont(
                              modelPortfolio.profit ?? "",
                              15,
                              modelPortfolio.profit![0] == "-"
                                  ? errorColor
                                  : successColor,
                              1,
                              fontWeight: FontWeight.w400),
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }

  Row indicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        3,
        (position) {
          return getPaddingWidget(
              EdgeInsets.symmetric(horizontal: FetchPixels.getPixelHeight(5)),
              getSvgImage(position == selectedPage.value
                  ? Repository.iconIndicatorColor(context)
                  : "merkle/greyDot.svg"));
        },
      ),
    );
  }

  Row coinIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        portfolioLists.length,
        (position) {
          return getPaddingWidget(
              EdgeInsets.symmetric(horizontal: FetchPixels.getPixelHeight(5)),
              getSvgImage(position == selectedPageCoin.value
                  ? Repository.iconIndicatorColor(context)
                  : "merkle/greyDot.svg"));
        },
      ),
    );
  }

  PageView buildPageViewBackup() {
    return PageView.builder(
      controller: _controller,
      onPageChanged: (value) {
        setState(() {
          selectedPage.value = value;
        });
      },
      itemCount: 3,
      itemBuilder: (context, index) {
        return Stack(
          alignment: Alignment.centerRight,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(left: FetchPixels.getPixelHeight(21)),
              margin: EdgeInsets.symmetric(horizontal: horspace),
              decoration: BoxDecoration(
                  gradient: linearGradientBnt,
                  borderRadius:
                      BorderRadius.circular(FetchPixels.getPixelHeight(14))),
              child: SizedBox(
                width: FetchPixels.getPixelHeight(217),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    getVerSpace(FetchPixels.getPixelHeight(22)),
                    SizedBox(
                      width: FetchPixels.getPixelWidth(149),
                      child: getMultilineCustomFont(
                          "Safe & Secure Crypto", 18, Colors.black,
                          fontWeight: FontWeight.w700,
                          txtHeight: FetchPixels.getPixelHeight(1.3)),
                    ),
                    getVerSpace(FetchPixels.getPixelHeight(11)),
                    getMultilineCustomFont(
                        "Safe & Secure Crypto Currency", 13, Colors.black,
                        fontWeight: FontWeight.w400,
                        txtHeight: FetchPixels.getPixelHeight(1.3)),
                    getVerSpace(FetchPixels.getPixelHeight(11)),
                    Row(
                      children: [
                        getCustomFont("Refer Now", 14, blueColor, 1,
                            fontWeight: FontWeight.w600),
                        getHorSpace(FetchPixels.getPixelHeight(4)),
                        getSvgImage("right_arrow.svg"),
                      ],
                    ),
                    getVerSpace(FetchPixels.getPixelHeight(19)),
                  ],
                ),
              ),
            ),
            Positioned(
                top: 50,
                right: 200,
                child: Container(
                  decoration: BoxDecoration(color: Colors.white),
                  child: Text('hi'),
                ))
            // Positioned(
            //     child: SizedBox(
            //         height: FetchPixels.getPixelHeight(160),
            //         width: FetchPixels.getPixelHeight(286),
            //         child: getAssetImage("slider_image.png")))
          ],
        );
      },
    );
  }

  Widget rowItem(Function onTap,
      {required String label,
      required String label2,
      required double fontSizeFN}) {
    return getPaddingWidget(
      EdgeInsets.symmetric(horizontal: horspace),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          getCustomFont(label, fontSizeFN, Repository.textColor(context), 1,
              fontWeight: FontWeight.w700),
          GestureDetector(
            onTap: () {
              onTap();
            },
            child: getCustomFont(label2, fontSizeFN, merkleTealColor, 1,
                fontWeight: FontWeight.w400),
          )
        ],
      ),
    );
  }

//-------------ข่าวWidget--------------
  Widget newsMerkle() {
    return Container(
      // height: 250,
      // height: FetchPixels.getPixelHeight(250),
      decoration: BoxDecoration(color: Colors.transparent),
      child: Column(
        children: [
          getVerSpace(FetchPixels.getPixelHeight(8)),

          //-------------Titleบทความ--------------
          Container(
              margin: EdgeInsets.only(top: 5.0),
              child: rowItem(() {
                Constant.sendToNext(context, Routes.newsDetailsAllScreenRoute);
              },
                  //*Titleบทความ บทความ  Merkle
                  //* ดูทั้งหมด(Titleบทความ บทความ  Merkle)
                  label: context.t.merkleArticles,
                  label2: context.t.viewAll,
                  fontSizeFN: 15)),
          getVerSpace(FetchPixels.getPixelHeight(8)),
          //-------------Titleบทความ--------------

          //-------------ตัวCard--------------
          SizedBox(
            width: double.infinity,
            height: FetchPixels.getPixelHeight(200),
            child: ListView.builder(
              padding: EdgeInsets.symmetric(
                  vertical: FetchPixels.getPixelHeight(10)),
              primary: false,
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              itemBuilder: (context, index) {
                ModelPortfolio modelPortfolio = portfolioLists[index];
                return Container(
                  // margin: EdgeInsets.only(
                  //     // top: 20,
                  //     top: FetchPixels.getPixelHeight(0),
                  //     right: FetchPixels.getPixelHeight(0),
                  //     left: index == 0 ? FetchPixels.getPixelHeight(10) : 0),
                  width: FetchPixels.getPixelHeight(180),
                  padding: EdgeInsets.symmetric(
                      horizontal: FetchPixels.getPixelHeight(10)),
                  child: Column(
                    children: [
                      //-------------รูปข่าวด้านบน---------------
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                            border: Border.all(color: HexColor('#DEE0E5')),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(14),
                              topRight: Radius.circular(14),
                            )),
                        child: ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(14),
                            topRight: Radius.circular(14),
                          ),
                          child: getAssetImage(
                            'news.png',
                            // width: 160,
                            width: FetchPixels.getPixelHeight(180),
                          ),
                        ),
                      ),
                      //-------------รูปข่าวด้านบน---------------

                      //-------------detailsด้านล่าง---------------
                      Container(
                        // width: 160,
                        // width: FetchPixels.getPixelHeight(180),
                        padding: EdgeInsets.all(FetchPixels.getPixelHeight(12)),
                        // margin: EdgeInsets.symmetric(horizontal: horspace),
                        decoration: BoxDecoration(
                            color: Repository.primaryScreenColor(context),
                            border: Border.all(color: HexColor('#DEE0E5')),
                            borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(14),
                                bottomLeft: Radius.circular(14))),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // getCustomFont(
                            //     'Merkle Weekly Snapshot 11th - 15th March 2024',
                            //     11,
                            //     merkleBlueColor,
                            //     2),
                            getMultilineCustomFont(
                                "Merkle Weekly Snapshot 11th - 15th March 2024",
                                11,
                                Repository.titleNewsColor(context),
                                fontWeight: FontWeight.w400,
                                textAlign: TextAlign.start,
                                txtHeight: FetchPixels.getPixelHeight(1.3)),
                            getVerSpace(FetchPixels.getPixelHeight(11)),
                            getCustomFont('13/3/2024', 9, subText, 2)
                          ],
                        ),
                      )
                      //-------------detailsด้านล่าง---------------
                    ],
                  ),
                );
              },
            ),
          ),
          //-------------ตัวCard--------------
          // indicator(),
          getVerSpace(FetchPixels.getPixelHeight(11))
        ],
      ),
    );
  }

//-------------ข่าวWidget--------------
  Widget graphinCard() {
    return SizedBox(
      width: FetchPixels.getPixelWidth(121),
      // height: FetchPixels.getPixelHeight(242),
      height: FetchPixels.getPixelHeight(40),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: false,
            drawVerticalLine: true,
            horizontalInterval: 1,
            verticalInterval: 1,
            getDrawingHorizontalLine: (value) {
              return const FlLine(
                color: AppColors.mainGridLineColor,
                strokeWidth: 1,
              );
            },
            getDrawingVerticalLine: (value) {
              return const FlLine(
                color: AppColors.mainGridLineColor,
                strokeWidth: 1,
              );
            },
          ),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: false,
                reservedSize: 30,
                interval: 1,
                getTitlesWidget: bottomTitleWidgets,
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: false,
                reservedSize: 30,
                interval: 1,
                getTitlesWidget: bottomTitleWidgets,
              ),
            ),
            // * แสดงแกน Y
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: false,
                interval: 1,
                getTitlesWidget: leftTitleWidgets,
                reservedSize: 42,
              ),
            ),
          ),
          borderData: FlBorderData(
            show: false,
            border: Border.all(color: const Color(0xff37434d)),
          ),
          minX: 0,
          maxX: 16,
          minY: 0,
          maxY: 6,
          lineBarsData: [
            LineChartBarData(
              spots: const [
                FlSpot(0, 0),
                FlSpot(1, 2),
                FlSpot(2, 5),
                FlSpot(3, 3.1),
                FlSpot(4, 4),
                FlSpot(5, 3),
                FlSpot(6, 4),
                FlSpot(7, 4),
                FlSpot(8, 3),
                FlSpot(9, 2),
                FlSpot(10, 5),
                FlSpot(11, 3.1),
                FlSpot(12, 4),
                FlSpot(13, 3),
                FlSpot(14, 4),
                FlSpot(15, 4),
                // FlSpot(16, 2),
                // FlSpot(17, 5),
                // FlSpot(18, 3.1),
                // FlSpot(19, 4),
                // FlSpot(20, 3),
                // FlSpot(21, 4),
                // FlSpot(22, 4),
                // FlSpot(23, 3),
                // FlSpot(24, 2),
                // FlSpot(25, 5),
                // FlSpot(26, 3.1),
                // FlSpot(27, 4),
                // FlSpot(28, 3),
                // FlSpot(29, 4),
                // FlSpot(30, 4),
                // FlSpot(31, 1),
              ],
              isCurved: false,
              color: merkleGreenColor,
              // gradient: LinearGradient(
              //   // colors: gradientColors,
              //   colors: [
              //     Color(0xff283251),
              //     Color(0xff283251),
              //   ],
              // ),
              barWidth: 1,
              isStrokeCapRound: true,
              dotData: const FlDotData(
                show: false,
              ),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment(0.0, 1.0),
                  colors: [
                    HexColor('#162A79').withOpacity(0.3),
                    HexColor('#5096FF').withOpacity(0)
                  ],
                  // colors: gradientColors
                  //     .map((color) => color.withOpacity(0.3))
                  //     .toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget dateBox({required String label}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: periodList.map((dataInList) {
        var period = dataInList.peroid;
        var value = dataInList.value;
        return GestureDetector(
          onTap: () {
            selectedPeriod = '$value';
          },
          child: Container(
            // width: FetchPixels.getPixelWidth(),
            height: FetchPixels.getPixelHeight(29),
            decoration: BoxDecoration(
              color: selectedPeriod == value ? merkleBlueColor : Colors.white,
              border: Border.all(color: merkleBlueColor),
              borderRadius: BorderRadius.all(Radius.circular(7.0)),
            ),
            child: Center(
              child: getCustomFont('$period', 15,
                  selectedPeriod == value ? Colors.white : merkleBlueColor, 2,
                  fontWeight: FontWeight.w400),
            ),
          ),
        );
      }).toList(),
    );
  }

  //---------------------รายละเอียดcardกลยุทธแนะนำ---------------------
  Widget cardStrategy() {
    return Column(
      children: [
        //---------------------cardด้านบน---------------------
        Stack(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: horspace),
              // margin: EdgeInsets.symmetric(horizontal: horspace),
              height: FetchPixels.getPixelHeight(100),
              decoration: BoxDecoration(
                  gradient: Repository.darkcardChart(context),
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(14),
                      topRight: Radius.circular(14))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  getVerSpace(FetchPixels.getPixelHeight(22)),
                  SizedBox(
                    height: FetchPixels.getPixelHeight(60),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            getCustomFont("M-T3", 24, Colors.white, 2,
                                fontWeight: FontWeight.bold),
                            getVerSpace(FetchPixels.getPixelHeight(8)),
                            Expanded(
                              child: getCustomFont(
                                "Trigger 3 (M-T3)",
                                13,
                                Colors.white,
                                2,
                              ),
                            )
                          ],
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                                // margin: EdgeInsets.symmetric(
                                //     horizontal:
                                //         FetchPixels.getPixelWidth(20.0)),
                                child: graphinCard()),
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 0,
              right: 50.0,
              child: Container(
                padding: EdgeInsets.symmetric(
                    horizontal: FetchPixels.getPixelWidth(3.0)),
                decoration: BoxDecoration(
                    color: HexColor('#F0932B'),
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(5.0),
                        bottomRight: Radius.circular(5.0))),
                child: Column(
                  children: [
                    getVerSpace(FetchPixels.getPixelHeight(5)),
                    Row(
                      children: [
                        getSvgImage('merkle/bookmark.svg', width: 8, height: 8),
                        getHorSpace(FetchPixels.getPixelWidth(3.0)),
                        getCustomFont("แนะนำ", 10, Colors.white, 2),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 10,
              right: 20.0,
              child: getSvgImage('merkle/heart.svg'),
            )
          ],
        ),
        //---------------------cardด้านบน---------------------

        //---------------------cardด้านล่าง---------------------
        Container(
          // padding: EdgeInsets.symmetric(vertical: 10.0),
          // padding:
          //     EdgeInsets.symmetric(vertical: FetchPixels.getPixelHeight(10.0)),

          width: double.infinity,
          // padding: EdgeInsets.only(left: FetchPixels.getPixelHeight(21), right:  FetchPixels.getPixelHeight(21)),
          // margin: EdgeInsets.symmetric(horizontal: horspace),
          decoration: BoxDecoration(
              color: Repository.strategybelowcardColor(context),
              borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(12),
                  bottomLeft: Radius.circular(12))),
          child: Column(
            children: [
              getVerSpace(FetchPixels.getPixelHeight(10.0)),
              getPaddingWidget(
                EdgeInsets.symmetric(horizontal: horspace),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    getCustomFont(
                      'ราคา NAV ปัจจุบัน',
                      13,
                      grey40,
                      1,
                    ),
                    getCustomFont('12.000 บาท', 14, merkleBlueColor, 1,
                        fontWeight: FontWeight.bold),
                  ],
                ),
              ),
              getVerSpace(FetchPixels.getPixelHeight(5.0)),
              getPaddingWidget(
                EdgeInsets.symmetric(horizontal: horspace),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    getCustomFont(
                      'ผลกำไรตั้งแต่ต้น',
                      13,
                      grey40,
                      1,
                    ),
                    getCustomFont(
                      '56.00 %',
                      14,
                      merkleTealColor,
                      1,
                      fontWeight: FontWeight.bold,
                    ),
                  ],
                ),
              ),
              getVerSpace(FetchPixels.getPixelHeight(5.0)),
              getPaddingWidget(
                EdgeInsets.symmetric(horizontal: horspace),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    getCustomFont(
                      'หมายเหตุ',
                      13,
                      grey40,
                      1,
                    ),
                  ],
                ),
              ),
              getVerSpace(FetchPixels.getPixelHeight(10.0)),
              getPaddingWidget(
                EdgeInsets.symmetric(horizontal: horspace),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: periodList.map((dataInList) {
                    var period = dataInList.peroid;
                    var value = dataInList.value;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedPeriod = '$value';
                        });
                      },
                      child: Container(
                        width: FetchPixels.getPixelWidth(38),
                        height: FetchPixels.getPixelHeight(28),
                        decoration: BoxDecoration(
                          color: selectedPeriod == value
                              ? merkleBlueColor
                              : Colors.white,
                          border: Border.all(color: merkleBlueColor),
                          borderRadius: BorderRadius.all(Radius.circular(8.0)),
                        ),
                        child: Center(
                          child: getCustomFont(
                              '$period',
                              10,
                              selectedPeriod == value
                                  ? Colors.white
                                  : merkleBlueColor,
                              2,
                              fontWeight: FontWeight.w400),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              getVerSpace(FetchPixels.getPixelHeight(10.0)),
            ],
          ),
        )
        //---------------------cardด้านล่าง---------------------
      ],
    );
  }
  //---------------------รายละเอียดcardกลยุทธแนะนำ---------------------

  //------------CarouselSlidercardStrategy------------
  CarouselSlider cardSlider() {
    return CarouselSlider.builder(
        itemCount: 3,
        itemBuilder: (context, index, realIndex) {
          return cardStrategy();
        },
        options: CarouselOptions(
          // height: 230,
          height: FetchPixels.getPixelHeight(300),
          // aspectRatio: 1.0,
          enlargeCenterPage: true,
          onPageChanged: (value, reason) {
            setState(() {
              selectedPage.value = value;
            });
          },
        ));
  }
  //------------CarouselSlidercardStrategy------------

  PageView buildPageViewBackupLate() {
    return PageView.builder(
      controller: _controller,
      onPageChanged: (value) {
        setState(() {
          selectedPage.value = value;
        });
      },
      itemCount: 3,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.only(
              right: FetchPixels.getPixelHeight(16),
              left: index == 0 ? FetchPixels.getPixelHeight(20) : 0),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.only(left: FetchPixels.getPixelHeight(21)),
                margin: EdgeInsets.symmetric(horizontal: horspace),
                decoration: BoxDecoration(
                    gradient: linearGradientBnt,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(14),
                        topRight: Radius.circular(14))
                    // borderRadius:
                    //     BorderRadius.circular(FetchPixels.getPixelHeight(14))
                    ),
                child: SizedBox(
                  width: FetchPixels.getPixelHeight(217),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      getVerSpace(FetchPixels.getPixelHeight(22)),
                      SizedBox(
                        width: FetchPixels.getPixelWidth(149),
                        child: getMultilineCustomFont("M-T3", 18, Colors.white,
                            fontWeight: FontWeight.w700,
                            txtHeight: FetchPixels.getPixelHeight(1.3)),
                      ),
                      getVerSpace(FetchPixels.getPixelHeight(11)),
                      getMultilineCustomFont(
                          "Trigger 3 (M-T3)", 13, Colors.white,
                          fontWeight: FontWeight.w400,
                          txtHeight: FetchPixels.getPixelHeight(1.3)),
                      getVerSpace(FetchPixels.getPixelHeight(11)),
                      Container(
                        padding: EdgeInsets.only(right: 80),
                        child: getMultilineCustomFont(
                            "กลยุทธิ์จัดการเงินทุน Trigger 3 (“M-T3”) คือกลยุทธิ์จัดการเงินทุนประเภท Trigger",
                            13,
                            Colors.white,
                            fontWeight: FontWeight.w400,
                            txtHeight: FetchPixels.getPixelHeight(1.3)),
                      ),
                      getVerSpace(FetchPixels.getPixelHeight(11)),
                    ],
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 10.0),
                width: double.infinity,
                // padding: EdgeInsets.only(left: FetchPixels.getPixelHeight(21), right:  FetchPixels.getPixelHeight(21)),
                margin: EdgeInsets.symmetric(horizontal: horspace),
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(12),
                        bottomLeft: Radius.circular(12))),
                child: Column(
                  children: [
                    rowItem(() {},
                        label: 'ราคา NAV ปัจจุบัน',
                        label2: '12.000 บาท',
                        fontSizeFN: 16),
                    rowItem(() {},
                        label: 'ผลกำไรตั้งแต่ต้น',
                        label2: '56.00 %',
                        fontSizeFN: 16)
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Widget appBar(BuildContext context) {
    return getPaddingWidget(
      const EdgeInsets.symmetric(horizontal: 5),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              getVerSpace(FetchPixels.getPixelHeight(4)),
              getCustomFont("MERKLE CAPITAL", 20, Colors.white, 1,
                  fontWeight: FontWeight.w700),
              getVerSpace(FetchPixels.getPixelHeight(4)),
              //*Hello
              getCustomFont("${context.t.hello} Surasak", 15, Colors.white, 1,
                  fontWeight: FontWeight.w400),
            ],
          ),
          Row(
            children: [
              GestureDetector(
                  onTap: () {
                    Constant.sendToNext(context, Routes.marketTrendRoute);
                  },
                  child: getSvgImage("search.svg", color: Colors.white)),
              getHorSpace(FetchPixels.getPixelHeight(18)),
              GestureDetector(
                  onTap: () {
                    Constant.sendToNext(context, Routes.marketTrendRoute);
                  },
                  child: getSvgImage("search.svg", color: Colors.white)),
              getHorSpace(FetchPixels.getPixelHeight(18)),
              GestureDetector(
                onTap: () {
                  Constant.sendToNext(context, Routes.myProfileRoute);
                },
                child: getAssetImage("profile_image.png",
                    width: FetchPixels.getPixelHeight(40),
                    height: FetchPixels.getPixelHeight(40)),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget kYCVerificationButtonWidget() {
    return SizedBox(
        child: FutureBuilder(
      future: checkLogin(),
      builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
        if (snapshot.hasData) {
          // print("snapshot.hasData : ${snapshot.hasData}");
          return snapshot.data == false
              ? BlocBuilder<KycVerifyCubit, KycVerifyState>(
                  builder: (context, state) {
                  if (state is KycVerifyLoaded) {
                    ModelVerifyKyc items = state.contents;
                    int currentStep = items.currentStep ?? 0;
                    int totalStep = items.totalStep ?? 0;
                    return getPaddingWidget(
                      EdgeInsets.symmetric(horizontal: horspace),
                      getLinearGradientButtonProgression(
                          isProgression: true,
                          insetsGeometrypadding:
                              EdgeInsets.symmetric(horizontal: horspace),
                          suffixIcon: true,
                          Suffiximage: 'merkle/icon_investment.svg',
                          context,
                          "การยืนยันตัวตน",
                          Colors.white,
                          'Please continue to complete.',
                          Colors.white, () {
                        // Constant.sendToNext(context, Routes.kycOverviewScreen);
                        // * Kyc processs
                        Constant.sendToNext(context, Routes.kycProceedScreen);
                      }, 16, 13,
                          weight: FontWeight.w600,
                          weight2: FontWeight.w400,
                          borderRadius: BorderRadius.circular(
                              FetchPixels.getPixelHeight(15)),
                          buttonHeight: FetchPixels.getPixelHeight(65),
                          isLinearGradient: true,
                          linearGradient: linearGradientBnt,
                          currentStep: currentStep,
                          totalStep: totalStep),
                    );
                  }

                  return const SizedBox();
                })
              : const SizedBox();
        }
        return const SizedBox();
      },
    ));
  }

  Widget startInvestingUsButtonWidget() {
    return SizedBox(
      child: FutureBuilder(
          future: checkLogin(),
          builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
            if (snapshot.hasData) {
              // print("snapshot.hasData : ${snapshot.hasData}");
              return snapshot.data == true
                  ? getPaddingWidget(
                      EdgeInsets.symmetric(horizontal: horspace),
                      getLinearGradientButtonIcon(
                        insetsGeometrypadding:
                            EdgeInsets.symmetric(horizontal: horspace),
                        isIcon: true,
                        image: 'merkle/icon_investment.svg',
                        context,
                        "เริ่มลงทุนกับเรา \nPlease continue to complete.",
                        Colors.white,
                        () {
                          Constant.sendToNext(context, Routes.loginRoute);
                          // Constant.sendToNext(context, Routes.disclosureRoute);
                        },
                        16,
                        weight: FontWeight.w600,
                        borderRadius: BorderRadius.circular(
                            FetchPixels.getPixelHeight(15)),
                        buttonHeight: FetchPixels.getPixelHeight(65),
                        isLinearGradient: true,
                        linearGradient: linearGradientBnt,
                      ),
                    )
                  : const SizedBox();
            }

            return const SizedBox();
          }),
    );
  }
}
