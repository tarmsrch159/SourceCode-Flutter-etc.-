import 'dart:developer';

import 'package:Merkle/app/models/model_portitemlist.dart';
import 'package:Merkle/app/view/home/tab/tab_history.dart';
import 'package:Merkle/app/view/home/tab/tab_home.dart';
import 'package:Merkle/app/view/home/tab/tab_market.dart';
import 'package:Merkle/app/view/home/tab/tab_profile.dart';
import 'package:Merkle/base/widget_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hexcolor/hexcolor.dart';

import '../../../../base/app/view/base_screen.dart';
import '../../../../base/color_data.dart';
import '../../../../base/constant.dart';
import '../../../../base/resizer/fetch_pixels.dart';
import '../../../../repo/repository.dart';
import '../../../data/data_file.dart';
import '../../appbar/appbar_home_widget.dart';
import '../../appbar/appbar_widget.dart';

class TabPortRedesign extends StatefulWidget {
  const TabPortRedesign({super.key});

  @override
  State<TabPortRedesign> createState() => _TabPortRedesignState();
}

class _TabPortRedesignState extends State<TabPortRedesign>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  //-----------------MockupDataกุลยุทธ์--------------
  List<Map<String, String>> mockupDatainCard = [
    {"mainTitle": "M-ALPHA", "secondTitle": "M-Alpha", "per": "+110 %"},
    {"mainTitle": "M-T3", "secondTitle": "Trigger 3 (M-T3)", "per": "+25 %"},
    {"mainTitle": "M-T12", "secondTitle": "Trigger 12 (M-T12)", "per": "+200%"},
    {"mainTitle": "M-T12", "secondTitle": "Trigger 12 (M-T12)", "per": "+200%"},
    {"mainTitle": "M-T12", "secondTitle": "Trigger 12 (M-T12)", "per": "+200%"},
    {"mainTitle": "M-T12", "secondTitle": "Trigger 12 (M-T12)", "per": "+200%"},
    {"mainTitle": "M-T12", "secondTitle": "Trigger 12 (M-T12)", "per": "+200%"},
    {"mainTitle": "M-T12", "secondTitle": "Trigger 12 (M-T12)", "per": "+200%"},
  ];

  List<Widget> _tab = [
    Text(
      'กลยุทธ์',
      style: TextStyle(
          fontFamily: Constant.fontsFamily, fontWeight: FontWeight.w600),
    ),
    Text(
      'สัดส่วนลงทุน',
      style: TextStyle(
        fontFamily: Constant.fontsFamily,
      ),
    ),
    Text(
      'กราฟลงทุน',
      style: TextStyle(
        fontFamily: Constant.fontsFamily,
      ),
    ),
    // getCustomFont('กลยุทธ์', 16, const Color.fromARGB(0, 4, 4, 4), 2),
    // getCustomFont('สัดส่วนลงทุน', 16, merkleBlueColor, 2),
    // getCustomFont('กราฟลงทุน', 16, merkleBlueColor, 2),
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BaseScreen(
          appBar: appbarWidget(
              title: getCustomFont("Portfolio", 22, Colors.white, 1,
                  fontWeight: FontWeight.w700, textAlign: TextAlign.center),
              bottom: PreferredSize(
                  preferredSize:
                      Size.fromHeight(FetchPixels.getPixelHeight(160.0)),
                  child: SizedBox())),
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
                child: SingleChildScrollView(
              child: Column(
                children: [
                  getVerSpace(FetchPixels.getPixelHeight(100)),
                  TabBar(
                    indicator: UnderlineTabIndicator(
                      borderSide: BorderSide(
                        width: 2, // adjust the width
                        color: merkleTealColor,
                      ),
                      insets: EdgeInsets.fromLTRB(
                          -15, 0, -15, 0), // adjust the radius
                    ),
                    indicatorWeight: 1,
                    indicatorColor: merkleTealColor,
                    unselectedLabelColor: HexColor('#6E768A'),
                    labelColor: merkleBlueColor,
                    controller: _tabController,
                    tabs: _tab,
                  ),
                  getVerSpace(FetchPixels.getPixelHeight(20)),
                  Container(
                    height: FetchPixels.getPixelHeight(
                        400), // Provide a fixed height
                    child: TabBarView(controller: _tabController, children: [
                      startegyCard(),
                      getCustomFont('zxc', 16, Colors.red, 2),
                      getCustomFont('xzc', 16, Colors.red, 2),
                    ]),
                  ),
                  getCustomFont('PortRedesign', 16, Colors.red, 2)
                ],
              ),
            )),
          ),
        ),
        Positioned(
            left: 15,
            top: 80,
            child: Stack(
              children: [
                Container(
                  width: FetchPixels.getPixelWidth(384),
                  height: FetchPixels.getPixelHeight(218),
                  decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                            color: shadowColor,
                            blurRadius: 23,
                            offset: const Offset(0, 7))
                      ],
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(10))),
                  child: getPaddingWidget(
                      EdgeInsets.symmetric(
                          horizontal: FetchPixels.getPixelWidth(20)),
                      Column(
                        children: [
                          getVerSpace(FetchPixels.getPixelHeight(32)),
                          Row(
                            children: [
                              getCustomFont(
                                  'การลงทุนโดยรวม', 16, merkleBlueColor, 2,
                                  fontWeight: FontWeight.w600),
                              getHorSpace(FetchPixels.getPixelWidth(8)),
                              getSvgImage('merkle/blind_portRedesign.svg')
                            ],
                          ),
                          getVerSpace(FetchPixels.getPixelHeight(24)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  getCustomFont(
                                      'มูลค่ารวม ', 15, merkleBlueColor, 2,
                                      fontWeight: FontWeight.w400),
                                  getCustomFont(
                                      '9,000.00 บาท', 20, Colors.black, 2,
                                      fontWeight: FontWeight.w400)
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  getCustomFont(
                                      'มูลค่าต้นทุน ', 15, merkleBlueColor, 2,
                                      fontWeight: FontWeight.w400),
                                  getCustomFont(
                                      '2,000.00 บาท', 20, Colors.black, 2,
                                      fontWeight: FontWeight.w400)
                                ],
                              )
                            ],
                          ),
                          getVerSpace(FetchPixels.getPixelHeight(8)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  getCustomFont(
                                      'กำไรจากต้นทุน ', 15, merkleBlueColor, 2,
                                      fontWeight: FontWeight.w400),
                                  getCustomFont('7,000.00 บาท', 20, success, 2,
                                      fontWeight: FontWeight.w400)
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  getCustomFont(
                                      'Total P/L  ', 15, merkleBlueColor, 2,
                                      fontWeight: FontWeight.w400),
                                  getCustomFont('0.00 %', 20, success, 2,
                                      fontWeight: FontWeight.w400)
                                ],
                              )
                            ],
                          )
                        ],
                      )),
                ),
                Positioned(
                    top: 0,
                    right: 0,
                    child: getSvgImage('merkle/increase_capital_mark.svg',
                        width: FetchPixels.getPixelWidth(138),
                        height: FetchPixels.getPixelHeight(148)))
              ],
            ))
      ],
    );
  }

  Widget rowIteminCard(
      {required String firstLabel, required String secondLabel}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        getCustomFont(firstLabel, 13, greyInbelowCardPort, 2),
        getCustomFont(secondLabel, 13, Colors.black, 2),
      ],
    );
  }

  ListView startegyCard() {
    return ListView.builder(
        itemCount: mockupDatainCard.length,
        itemBuilder: (context, index) {
          final mapData = mockupDatainCard[index];
          final mainTitle_display = mapData['mainTitle'];
          final secondTitle_display = mapData['secondTitle'];
          final percentTitle = mapData['per'];

          return Container(
            padding: EdgeInsets.all(FetchPixels.getPixelHeight(8.0)),
            decoration: BoxDecoration(
                border:
                    Border(bottom: BorderSide(color: Colors.grey, width: 1))),
            child: Padding(
              padding: EdgeInsets.all(FetchPixels.getPixelHeight(10.0)),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(FetchPixels.getPixelHeight(10.0)),
                    decoration: BoxDecoration(
                      //----------------สีข้างกล่อง-------------------
                      border: Border(
                          left: BorderSide(color: Colors.orange, width: 3)),
                      //----------------สีข้างกล่อง-------------------
                      color: Colors.transparent,
                    ),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: FetchPixels.getPixelHeight(15.0)),
                      child: Column(
                        children: [
                          //------------------Titleในcard--------------
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  getCustomFont('$mainTitle_display', 18,
                                      merkleBlueColor, 2,
                                      fontWeight: FontWeight.bold),
                                  getCustomFont('$secondTitle_display', 16,
                                      merkleTealColor, 2)
                                ],
                              ),
                              getCustomFont(
                                  '$percentTitle', 16, merkleTealColor, 2,
                                  fontWeight: FontWeight.bold),
                            ],
                          ),
                          //------------------Titleในcard--------------

                          //------------------detailsในcard--------------
                          rowIteminCard(
                              firstLabel: 'ราคา ต้นทุน',
                              secondLabel: '9.9581 บาท'),
                          rowIteminCard(
                              firstLabel: 'Market Value',
                              secondLabel: '10.8087 บาท')
                          //------------------detailsในcard--------------
                        ],
                      ),
                    ),
                  ),
                  getVerSpace(FetchPixels.getPixelHeight(16)),
                  // getPaddingWidget(
                  //     EdgeInsets.symmetric(
                  //         horizontal: FetchPixels.getPixelWidth(10)),
                  //     buttonBelowCard())
                ],
              ),
            ),
          );
        });
  }
}
