import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:hi_tech_app/cubit/kpis_list/kpis_list_cubit.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../common/constants/colors.dart';
import '../../cubit/kpisType/kpis_type_cubit.dart';
import '../../gen/strings.g.dart';
import '../../models/kpis_list_model.dart';
import '../../models/kpis_type_model.dart';
import '../../service_locator.dart';
import '../../services/tools/fetch_api_cubit.dart';
import '../base_screen.dart';
import '../header/header_large.dart';
import '../widget/iconButtonBack.dart';

import 'dart:io' show Platform;

import '../widget/tools/loading_widget.dart';

class PerformanceScreen extends StatefulWidget {
  const PerformanceScreen({super.key});

  @override
  State<PerformanceScreen> createState() => _PerformanceScreenState();
}

class Slide {
  Slide({
    required this.title,
    required this.height,
    required this.color,
  });

  final Color color;
  final double height;
  final String title;
}

class _PerformanceScreenState extends State<PerformanceScreen> {
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  int _current = 0;

  List<Widget> sliders = [];
  List<String> entries = <String>['A', 'B', 'C'];
  List<int> colorCodes = <int>[600, 500, 100];

  List dataList = [];

  // List<Slide> slides = [];
  List slides = [];

  List<KpisTypeModelItem> kpisType = [];
  List kpisTypeListGroup = [];
  int boxInt = 0;

  bool selectedAction = true;
  String selectedKpisTypeId = "0";

  bool loadingWidget = true;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // fetch api cubit
    fetchKPIsTypeApiCubit();

    Future.delayed(const Duration(milliseconds: 1000), () async {
      // Select kpis type.
      kpisType = BlocProvider.of<KpisTypeCubit>(
              NavigationService.navigatorKey.currentContext!,
              listen: false)
          .kpisType;

      if (kpisType.isNotEmpty) {
        setState(() {
          selectedKpisTypeId = kpisType.first.kpisTypeId;
        });
      } else {
        setState(() {});
      }

      print("Performance::initState : ${kpisType}");
      print("Performance::initState selectedKpisTypeId: ${selectedKpisTypeId}");

      await fetchKPIsListApiCubit(selectedKpisTypeId);

      // setState(() {
      //   loadingWidget = false;
      // });
    });
  }

  _onRefresh() async {
    print("_onRefresh : _onRefresh");

    // fetchKPIsListApiCubit
    await fetchKPIsListApiCubit(selectedKpisTypeId);

    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use loadFailed(),if no data return,use LoadNodata()
    if (mounted) setState(() {});
    _refreshController.refreshCompleted();
    _refreshController.loadComplete();
  }

  Widget menuIcon(
      {bool selected = false,
      kpisTypeName = "",
      weight = "",
      kpisTypeId = "",
      kpisTypeCode = "",
      index = 0}) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Container(
        width: Platform.isAndroid ? 100.0 : 120.0,
        padding: EdgeInsets.all(10.0),
        // color: ,
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffC4DCFF)),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
          color: selectedKpisTypeId == kpisTypeId ? mainColor : Colors.white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(kpisTypeName,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14.0,
                  color: selectedKpisTypeId == kpisTypeId
                      ? Colors.white
                      : Color(0xff686F7C),
                )),
            SizedBox(height: 20.0),
            Expanded(
              child: Text(
                weight,
                style: TextStyle(
                  fontSize: 14.0,
                  color: selectedKpisTypeId != kpisTypeId
                      ? mainColor
                      : Colors.white,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      appBarWidget: AppBar(
        leading: iconButtonBack(context),
        // leading: IconButton(
        //   icon: Icon(Icons.arrow_back_ios_new),
        //   onPressed: () {
        //     setState(() {});
        //   },
        // ),
        title: Text(
          context.t.performance,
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
                      height: 180.0,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          width: 1.0,
                          color: mainColor,
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(14)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Box Type.
                            Text(context.t.kpiType),
                            Center(
                              child: Container(
                                height: 120,
                                child:
                                    BlocBuilder<KpisTypeCubit, KpisTypeState>(
                                  builder: (context, state) {
                                    print("KpisTypeCubit state : ${state}");
                                    if (state is KpisTypeLoading) {
                                      return Center(
                                        child: Text(context.t.loadingData),
                                      );
                                    }
                                    if (state is KpisTypeLoaded) {
                                      List<KpisTypeModelItem> items =
                                          state.items;
                                      print(
                                          "KpisTypeCubit items : ${items.length}");
                                      return items.length > 0
                                          ? ListView(
                                              scrollDirection: Axis.horizontal,
                                              children: List.generate(
                                                  items.length, (int index) {
                                                return InkWell(
                                                  onTap: () async {
                                                    setState(() {
                                                      // selectedKpisTypeId = kpisTypeId;
                                                      print(
                                                          "selectedKpisTypeId xxx : ${selectedKpisTypeId}");
                                                      selectedKpisTypeId =
                                                          selectedKpisTypeId !=
                                                                  ""
                                                              ? items[index]
                                                                  .kpisTypeId
                                                              : "";
                                                      print(
                                                          "selectedKpisTypeId : ${selectedKpisTypeId}");
                                                      print(
                                                          "kpisTypeId : ${items[index].kpisTypeId}");
                                                    });
                                                    await fetchKPIsListApiCubit(
                                                        selectedKpisTypeId);
                                                  },
                                                  child: menuIcon(
                                                    index: index,
                                                    kpisTypeName: items[index]
                                                        .kpisTypeName,
                                                    weight:
                                                        '${items[index].weight} %',
                                                    kpisTypeId:
                                                        items[index].kpisTypeId,
                                                    kpisTypeCode: items[index]
                                                        .kpisTypeCode,
                                                  ),
                                                );
                                              }),
                                            )
                                          : Center(
                                              child:
                                                  Text(context.t.dataNotFound));
                                    }
                                    return Center(
                                        child: Text(context.t.dataNotFound));
                                  },
                                ),
                              ),
                            ),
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
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // SizedBox(height: 20.0),
                  BlocBuilder<KpisListCubit, KpisListState>(
                    builder: (context, state) {
                      if (state is KpisListLoaded) {
                        KpisListModel items = state.items;
                        List<Item> itemList = items.items;
                        return itemList.isNotEmpty
                            ? Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    context.t.kpiAssessmentProportion,
                                    style: TextStyle(
                                        // fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                ],
                              )
                            : const SizedBox();
                      }
                      return const SizedBox();
                    },
                  ),
                  const SizedBox(height: 10.0),
                  Flexible(
                    child: BlocBuilder<KpisListCubit, KpisListState>(
                      builder: (context, state) {
                        if (state is KpisListLoading) {
                          return Center(
                            child: loadingIndicator(),
                          );
                        }
                        if (state is KpisListLoaded) {
                          KpisListModel items = state.items;
                          List<Item> itemList = items.items;

                          print(
                              "KpisListModel items : ${items}, itemList :${itemList}");

                          return SmartRefresher(
                            enablePullDown: true,
                            enablePullUp: false,
                            controller: _refreshController,
                            onRefresh: _onRefresh,
                            // onLoading: _onLoading,
                            child: ListView.builder(
                              padding: const EdgeInsets.fromLTRB(
                                  0.0, 10.0, 0.0, 0.0),
                              itemCount: itemList.length,
                              shrinkWrap: true,
                              physics: const ScrollPhysics(),
                              itemBuilder: (context, index) {
                                return Container(
                                  margin: EdgeInsets.only(bottom: 10.0),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border(
                                      top: BorderSide(
                                        width: 1.0,
                                        color: mainColor,
                                      ),
                                      bottom: BorderSide(
                                        width: 1.0,
                                        color: mainColor,
                                      ),
                                      right: BorderSide(
                                        width: 1.0,
                                        color: mainColor,
                                      ),
                                    ),
                                    // border: Border.all(
                                    //   width: 1.0,
                                    //   color: mainColor,
                                    // ),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10.0)),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 65.0,
                                        height: 120.0,
                                        decoration: const BoxDecoration(
                                          color: mainColor,
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(10.0),
                                            bottomLeft: Radius.circular(10.0),
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            '${itemList[index].weight.toStringAsFixed(2)}%',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: SizedBox(
                                            width: 280.0,
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Column(
                                                  // mainAxisAlignment:
                                                  //     MainAxisAlignment
                                                  //         .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      itemList[index].kpisName,
                                                      // overflow:
                                                      //     TextOverflow.ellipsis,
                                                    ),
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      children: [
                                                        ImageIcon(
                                                          AssetImage(
                                                              "assets/icons/target.png"),
                                                          color: mainColor,
                                                          size: 24.0,
                                                        ),
                                                        SizedBox(width: 5.0),
                                                        Flexible(
                                                          child: Text(
                                                            itemList[index]
                                                                .target,
                                                            style: TextStyle(
                                                              fontSize: 14.0,
                                                              color: Color(
                                                                  0xff7A7A7A),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Text(
                                                        itemList[index]
                                                            .unitName,
                                                        style: TextStyle(
                                                            fontSize: 14.0,
                                                            color: Color(
                                                                0xff7A7A7A))),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          );
                        }
                        return const Center(
                          child: Text(""),
                        );
                        //  return Center(
                        //   child: Text(context.t.dataNotFound),
                        // );
                      },
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
