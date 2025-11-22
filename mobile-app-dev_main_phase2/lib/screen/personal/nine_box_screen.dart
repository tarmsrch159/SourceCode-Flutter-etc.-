import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:hi_tech_app/screen/widget/tools/loading_widget.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../common/constants/colors.dart';
import '../../cubit/nine_box/nine_box_cubit.dart';
import '../../cubit/nine_box_id/nine_box_id_cubit.dart';
import '../../gen/strings.g.dart';
import '../../models/nine_box_id_model.dart';
import '../../models/nine_box_model.dart';
import '../../service_locator.dart';
import '../../services/tools/fetch_api_cubit.dart';
import '../base_screen.dart';
import '../header/header_large.dart';
import '../widget/iconButtonBack.dart';

import 'dart:io' show Platform;

class NineBoxScreen extends StatefulWidget {
  const NineBoxScreen({super.key});

  @override
  State<NineBoxScreen> createState() => _NineBoxScreenState();
}

class _NineBoxScreenState extends State<NineBoxScreen> {
  List dataList = [];
  List<String> list = [];
  String? dropdownValue;

  // final List<String> items = [
  //   '00',
  //   '01',
  //   '02',
  //   '03',
  //   '04',
  //   '05',
  //   '06',
  //   '07',
  // ];
  final List<String> items = [];
  String? selectedValue = "0000001";

  List<NineBoxModelItem> nineBox = [];

  List<NineBoxModelItem> itemsNineBox = [];

  final List<Map> itemsNineMap = [
    {'documentId': '0000001', 'name': ''}
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    setState(() {
      list = <String>['One', 'Two', 'Three', 'Four'];
      dropdownValue = list.first;
    });

    // fetch api cubit
    fetchNineBoxApiCubit();

    Future.delayed(const Duration(milliseconds: 1000), () async {
      setState(() {
        itemsNineBox = BlocProvider.of<NineBoxCubit>(
                NavigationService.navigatorKey.currentContext!,
                listen: false)
            .nineBox;

        if (itemsNineBox.isNotEmpty) {
          selectedValue = itemsNineBox.first.documentId;
        }

        print("itemsNineBox selectedValue : ${selectedValue}");
      });
      await fetchNineBoxIdApiCubit(selectedValue);

      print("itemsNineBox : ${itemsNineBox}");
    });
  }

  Widget _cardListWidget({title = "", name = "", value = ""}) {
    return Container(
      margin: EdgeInsets.only(top: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title),
          Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(width: 1, color: Color(0xffEBEEF2)),
              ),
            ),
            margin: EdgeInsets.only(top: 5.0),
            padding: EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(name, style: TextStyle(fontSize: 10.0)),
                    Row(
                      children: [
                        Text(
                          value,
                          style: TextStyle(fontSize: 10.0, color: mainColor),
                        ),
                      ],
                    )
                  ],
                )
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(width: 1, color: Color(0xffEBEEF2)),
              ),
            ),
            margin: EdgeInsets.only(top: 5.0),
            padding: EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(name, style: TextStyle(fontSize: 10.0)),
                    Row(
                      children: [
                        Text(
                          value,
                          style: TextStyle(fontSize: 10.0, color: mainColor),
                        ),
                      ],
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _cardListNewWidget(
      {title = "", name = "", value = "", List<Performance>? listData}) {
    List<Widget> mywidgets = [];
    for (Performance item in listData!) {
      mywidgets.add(
        Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(width: 1, color: Color(0xffEBEEF2)),
            ),
          ),
          margin: EdgeInsets.only(top: 5.0),
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(item.formName.toString(),
                      style: TextStyle(fontSize: 12.0)),
                  Row(
                    children: [
                      Text(
                        item.score.toString(),
                        style: TextStyle(fontSize: 12.0, color: mainColor),
                      ),
                    ],
                  )
                ],
              )
            ],
          ),
        ),
      );
    }

    return Container(
      margin: EdgeInsets.only(top: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 14),
          ),
          ...mywidgets,
          // Container(
          //   decoration: BoxDecoration(
          //     border: Border(
          //       bottom: BorderSide(width: 1, color: Color(0xffEBEEF2)),
          //     ),
          //   ),
          //   margin: EdgeInsets.only(top: 5.0),
          //   padding: EdgeInsets.all(8.0),
          //   child: Column(
          //     children: [
          //       Row(
          //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         children: [
          //           Text("name", style: TextStyle(fontSize: 10.0)),
          //           Row(
          //             children: [
          //               Text(
          //                 "value",
          //                 style: TextStyle(fontSize: 10.0, color: mainColor),
          //               ),
          //             ],
          //           )
          //         ],
          //       )
          //     ],
          //   ),
          // ),
          // Container(
          //   decoration: BoxDecoration(
          //     border: Border(
          //       bottom: BorderSide(width: 1, color: Color(0xffEBEEF2)),
          //     ),
          //   ),
          //   margin: EdgeInsets.only(top: 5.0),
          //   padding: EdgeInsets.all(8.0),
          //   child: Column(
          //     children: [
          //       Row(
          //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         children: [
          //           Text("name", style: TextStyle(fontSize: 10.0)),
          //           Row(
          //             children: [
          //               Text(
          //                 "value",
          //                 style: TextStyle(fontSize: 10.0, color: mainColor),
          //               ),
          //             ],
          //           )
          //         ],
          //       )
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _circularPercent({score = 0.0, name = ""}) {
    return Flexible(
      child: CircularPercentIndicator(
        radius: 60.0,
        lineWidth: 12.0,
        animation: true,
        percent: (score / 100),
        center: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "${score.toStringAsFixed(2)}%",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.0),
            ),
            SizedBox(height: 10.0),
            Flexible(
              child: Text(
                name,
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12.0,
                    color: Color(0xff979797)),
              ),
            ),
          ],
        ),
        circularStrokeCap: CircularStrokeCap.round,
        progressColor: mainColor,
        backgroundColor: Color(0xFFB8C7CB).withOpacity(.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      appBarWidget: AppBar(
        leading: iconButtonBack(context),
        title: Text(
          context.t.nineBox,
          style: TextStyle(fontSize: 16.0),
        ),
        centerTitle: true,
        // actions: [],
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      child: Column(
        children: [
          Stack(
            children: [
              headerLarge(context),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    /// Box type.
                    Container(
                      margin: EdgeInsets.only(
                        top: Platform.isAndroid ? 80 : 100,
                      ),
                      width: double.infinity,
                      height: 315,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          width: 1.0,
                          color: mainColor,
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(14)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(18.0),
                        child: Column(
                          // mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 10.0, right: 10.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(context.t.nineBox),
                                  SizedBox(height: 4.0),

                                  /// Dropdown
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Center(
                                        child: DropdownButtonHideUnderline(
                                          child: DropdownButton2<String>(
                                            isExpanded: true,
                                            hint: const Row(
                                              children: [
                                                Icon(
                                                  Icons.list,
                                                  size: 16,
                                                ),
                                                SizedBox(
                                                  width: 4,
                                                ),
                                                Expanded(
                                                  child: Text(
                                                    'Select 9box',
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                      // fontWeight:
                                                      //     FontWeight.bold,
                                                      color: Colors.black,
                                                    ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            items: itemsNineBox
                                                .map((NineBoxModelItem item) =>
                                                    DropdownMenuItem<String>(
                                                      value: item.documentId
                                                          .toString(),
                                                      child: Text(
                                                        item.documentName
                                                            .toString(),
                                                        style: const TextStyle(
                                                          fontSize: 12,
                                                          color: Colors.black,
                                                        ),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ))
                                                .toList(),
                                            value: selectedValue,
                                            onChanged: (String? value) async {
                                              setState(() {
                                                selectedValue = value;
                                              });

                                              await fetchNineBoxIdApiCubit(
                                                  selectedValue);
                                            },
                                            buttonStyleData: ButtonStyleData(
                                              height: 30,
                                              width: 150,
                                              padding: const EdgeInsets.only(
                                                  left: 14, right: 14),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                border: Border.all(
                                                  color: Color(0xffDCE6F7),
                                                ),
                                                color: Colors.white,
                                              ),
                                              // elevation: 2,
                                            ),
                                            iconStyleData: const IconStyleData(
                                              icon: Icon(
                                                Icons.keyboard_arrow_down_sharp,
                                              ),
                                              iconSize: 14,
                                              iconEnabledColor:
                                                  Color(0xff9D9D9D),
                                              // iconDisabledColor: Colors.grey,
                                            ),
                                            dropdownStyleData:
                                                DropdownStyleData(
                                              maxHeight: 200,
                                              width: 150,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                color: Colors.white,
                                              ),
                                              // offset: const Offset(-20, 0),
                                              scrollbarTheme:
                                                  ScrollbarThemeData(
                                                radius:
                                                    const Radius.circular(40),
                                                thickness: MaterialStateProperty
                                                    .all<double>(6),
                                                thumbVisibility:
                                                    MaterialStateProperty.all<
                                                        bool>(true),
                                              ),
                                            ),
                                            menuItemStyleData:
                                                const MenuItemStyleData(
                                              height: 40,
                                              padding: EdgeInsets.only(
                                                  left: 14, right: 14),
                                            ),
                                          ),
                                        ),
                                      ),

                                      /// Text name
                                      BlocBuilder<NineBoxIdCubit,
                                          NineBoxIdState>(
                                        builder: (context, state) {
                                          if (state is NineBoxIdLoaded) {
                                            NineBoxIdModel items = state.items;
                                            String? boxName =
                                                items.item?.boxName;

                                            return Flexible(
                                              // flex: 2,
                                              // fit: FlexFit.loose,
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 20,
                                                ),
                                                child: Center(
                                                  child: boxName != null
                                                      ? Text(
                                                          '$boxName',
                                                          style: const TextStyle(
                                                              color: mainColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                        )
                                                      : Text(
                                                          '-',
                                                          style: const TextStyle(
                                                              color: mainColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                        ),
                                                ),
                                              ),
                                            );
                                          }

                                          return const SizedBox();
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Divider(),
                            SizedBox(
                              height: 10.0,
                            ),
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  context.t.potentialAndPerformance,
                                  style: TextStyle(fontSize: 14),
                                ),
                              ),
                            ),
                            Flexible(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  BlocBuilder<NineBoxIdCubit, NineBoxIdState>(
                                    builder: (context, state) {
                                      if (state is NineBoxIdLoaded) {
                                        NineBoxIdModel items = state.items;
                                        double? scorePotential =
                                            items.item?.scorePotential;
                                        return _circularPercent(
                                            score: scorePotential,
                                            name: context.t.potential);
                                      }
                                      return _circularPercent(
                                          score: 0.00,
                                          name: context.t.potential);
                                    },
                                  ),
                                  BlocBuilder<NineBoxIdCubit, NineBoxIdState>(
                                    builder: (context, state) {
                                      if (state is NineBoxIdLoaded) {
                                        NineBoxIdModel items = state.items;
                                        double? scorePerformance =
                                            items.item?.scorePerformance;
                                        return _circularPercent(
                                            score: scorePerformance,
                                            name: context.t.performance);
                                      }
                                      return _circularPercent(
                                          score: 0.00,
                                          name: context.t.performance);
                                    },
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          /// Box List
          Flexible(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: BlocBuilder<NineBoxIdCubit, NineBoxIdState>(
                  builder: (context, state) {
                    if (state is NineBoxIdLoading) {
                      return Center(
                        child: loadingIndicator(),
                      );
                    }

                    if (state is NineBoxIdLoaded) {
                      NineBoxIdModel items = state.items;
                      double? scorePerformance = items.item?.scorePerformance;
                      List<Performance>? potentialList =
                          items.item!.potential ?? [];
                      List<Performance>? performanceList =
                          items.item?.performance;
                      List<Widget> mywidgets = [];
                      List<Widget> potentialWidgets = [];
                      List<Widget> performanceWidgets = [];

                      // for(Performance item in potentialList!){
                      //      mywidgets.add(
                      //       _cardListWidget(
                      //           title: 'Potential',
                      //           name: 'Competency',
                      //           value: '30.0'),
                      //     );
                      // }

                      // for (int x = 1; x <= 5; x++) {
                      //   mywidgets.add(
                      //     _cardListWidget(
                      //         title: 'Potential',
                      //         name: 'Competency',
                      //         value: '30.0'),
                      //   );
                      // }

                      return Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          potentialList.isNotEmpty
                              ? _cardListNewWidget(
                                  title: context.t.potential,
                                  listData: potentialList)
                              : const SizedBox(),
                          performanceList!.isNotEmpty
                              ? _cardListNewWidget(
                                  title: context.t.performance,
                                  listData: performanceList)
                              : const SizedBox(),
                        ],
                      );
                    }
                    return Center(
                      child: Text(context.t.dataNotFound),
                    );
                  },
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
