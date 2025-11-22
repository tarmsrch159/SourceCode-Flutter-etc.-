import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:hi_tech_app/cubit/competency_type/competency_type_cubit.dart';
import 'package:hi_tech_app/services/tools/fetch_api_cubit.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../common/constants/colors.dart';
import '../../cubit/competency_list/competency_list_cubit.dart';
import '../../gen/strings.g.dart';
import '../../models/competency_list_model.dart';
import '../../models/competency_type_model.dart';
import '../../service_locator.dart';
import '../base_screen.dart';
import '../header/header_large.dart';
import '../widget/iconButtonBack.dart';

import 'dart:io' show Platform;

import '../widget/tools/loading_widget.dart';

class PotentialScreen extends StatefulWidget {
  const PotentialScreen({super.key});

  @override
  State<PotentialScreen> createState() => _PotentialScreenState();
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

class _PotentialScreenState extends State<PotentialScreen> {
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  int _current = 0;

  List<Widget> sliders = [];
  List<String> entries = <String>['A', 'B', 'C'];
  List<int> colorCodes = <int>[600, 500, 100];

  List dataList = [];

  var slides = List.generate(
    2,
    (index) => Slide(
      title: 'Slide ${index + 1}',
      height: 100.0 + index * 50,
      color: Colors.primaries[index % Colors.primaries.length],
    ),
  );

  CompetencyTypeModel? competencyType;
  String? selectedCompetencyTypeId = "0";
  List<CompetencyTypeItem>? competencyTypeItems;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // fetch api cubit
    fetchCompetenTypeApiCubit();

    Future.delayed(const Duration(milliseconds: 1500), () async {
      // Select competancy type.
      competencyType = BlocProvider.of<CompetencyTypeCubit>(
              NavigationService.navigatorKey.currentContext!,
              listen: false)
          .competencyType;
      print("initState::competencyType : ${competencyType}");

      setState(() {
        competencyTypeItems = competencyType!.items;
        if (competencyTypeItems!.isNotEmpty) {
          selectedCompetencyTypeId =
              competencyTypeItems!.first.competencyTypeId.toString();
        }
      });

      print(
          "initState::selectedCompetencyTypeId : ${selectedCompetencyTypeId}");
      await fetchCompetencyListApiCubit(selectedCompetencyTypeId);
    });
  }

  _onRefresh() async {
    print("_onRefresh : _onRefresh");

    // fetchCompetencyListApiCubit
    await fetchCompetencyListApiCubit(selectedCompetencyTypeId);

    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use loadFailed(),if no data return,use LoadNodata()
    if (mounted) setState(() {});
    _refreshController.refreshCompleted();
    _refreshController.loadComplete();
  }

  Widget menuIcon(
      {bool selected = false, txt_label = "", txt_percent = "", id = ""}) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Container(
        width: Platform.isAndroid ? 100.0 : 120.0,
        padding: EdgeInsets.all(10.0),
        // color: ,
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffC4DCFF)),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
          color: selectedCompetencyTypeId == id ? mainColor : Colors.white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              child: Container(
                height: 70.0,
                child: Text("${txt_label}",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12.0,
                      color: selectedCompetencyTypeId == id
                          ? Colors.white
                          : Color(0xff686F7C),
                    )),
              ),
            ),
            SizedBox(height: 20.0),
            Expanded(
              child: Text(
                txt_percent,
                style: TextStyle(
                  fontSize: 14.0,
                  color:
                      selectedCompetencyTypeId == id ? Colors.white : mainColor,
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
        title: Text(
          context.t.potential,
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
                      height: 180,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          width: 1.0,
                          color: mainColor,
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(14)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(context.t.competencyType),
                            Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                // mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    height: 115,
                                    child: BlocBuilder<CompetencyTypeCubit,
                                        CompetencyTypeState>(
                                      builder: (context, state) {
                                        print(
                                            "CompetencyTypeCubit state is : ${state}");
                                        if (state is CompetencyTypeLoading) {
                                          return Center(
                                            child: Text(context.t.loadingData),
                                          );
                                        }
                                        if (state is CompetencyTypeLoaded) {
                                          // List<KpisTypeModelItem> items = state.items;
                                          CompetencyTypeModel items =
                                              state.items;
                                          List<CompetencyTypeItem>?
                                              competencyItems = items.items;
                                          return competencyItems!.length > 0
                                              ? ListView(
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  children: List.generate(
                                                      competencyItems.length,
                                                      (index) {
                                                    return InkWell(
                                                      onTap: () async {
                                                        setState(() {
                                                          // selectedKpisTypeId = kpisTypeId;
                                                          print(
                                                              "selectedCompetencyTypeId xxx : ${selectedCompetencyTypeId}");
                                                          selectedCompetencyTypeId =
                                                              selectedCompetencyTypeId !=
                                                                      ""
                                                                  ? competencyItems[
                                                                          index]
                                                                      .competencyTypeId
                                                                  : "";
                                                          print(
                                                              "selectedCompetencyTypeId : ${selectedCompetencyTypeId}");
                                                          print(
                                                              "competencyTypeId : ${competencyItems[index].competencyTypeId}");
                                                        });
                                                        await fetchCompetencyListApiCubit(
                                                            selectedCompetencyTypeId);
                                                      },
                                                      child: menuIcon(
                                                          selected: true,
                                                          txt_label:
                                                              competencyItems[
                                                                      index]
                                                                  .competencyTypeName
                                                                  .toString(),
                                                          txt_percent:
                                                              '${competencyItems[index].weight} %',
                                                          id: '${competencyItems[index].competencyTypeId}'),
                                                    );
                                                  }),
                                                )
                                              : Center(
                                                  child: Text(
                                                      context.t.dataNotFound),
                                                );
                                        }

                                        return Center(
                                          child: Text(context.t.dataNotFound),
                                        );
                                      },
                                    ),
                                  )
                                ],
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
                  // const SizedBox(height: 20.0),
                  BlocBuilder<CompetencyListCubit, CompetencyListState>(
                    builder: (context, state) {
                      if (state is CompetencyListLoaded) {
                        List<CompetencyListItem> items = state.items;

                        return items.isNotEmpty
                            ? Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    context.t.competencyList,
                                    style: const TextStyle(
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
                    child:
                        BlocBuilder<CompetencyListCubit, CompetencyListState>(
                      builder: (context, state) {
                        print("statestate CompetencyListCubit : ${state}");
                        if (state is CompetencyListLoading) {
                          return Center(
                            child: loadingIndicator(),
                          );
                        }

                        if (state is CompetencyListLoaded) {
                          List<CompetencyListItem> items = state.items;

                          return SmartRefresher(
                            enablePullDown: true,
                            enablePullUp: false,
                            controller: _refreshController,
                            onRefresh: _onRefresh,
                            // onLoading: _onLoading,
                            child: ListView.builder(
                              padding: const EdgeInsets.fromLTRB(
                                  0.0, 10.0, 0.0, 0.0),
                              itemCount: items.length,
                              shrinkWrap: true,
                              physics: const ScrollPhysics(),
                              itemBuilder: (context, index) {
                                var competencyName =
                                    items[index].competencyName.toString();
                                var expectation =
                                    items[index].expectation.toString();
                                var weight =
                                    items[index].weight!.toStringAsFixed(2);
                                return Container(
                                  margin: EdgeInsets.only(bottom: 10.0),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    // border: Border.all(
                                    //   width: 1.0,
                                    //   color: mainColor,
                                    // ),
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
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10.0)),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      FittedBox(
                                        fit: BoxFit.fill,
                                        child: Container(
                                          width: 65.0,
                                          height: 120,
                                          // height:
                                          //     MediaQuery.of(context).size.height /
                                          //         8,
                                          decoration: BoxDecoration(
                                            color: mainColor,
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(10.0),
                                              bottomLeft: Radius.circular(10.0),
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              '$weight %',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                              ),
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
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(competencyName),
                                                    // Text(
                                                    //     dataList[index]['name']
                                                    //         .toString(),
                                                    //     style: TextStyle(
                                                    //         fontSize: 10.0,
                                                    //         color: Color(
                                                    //             0xff7A7A7A))),
                                                    Row(
                                                      children: [
                                                        ImageIcon(
                                                          AssetImage(
                                                              "assets/icons/target.png"),
                                                          color: mainColor,
                                                        ),
                                                        SizedBox(
                                                          width: 10,
                                                        ),
                                                        Text(
                                                          expectation,
                                                          style: TextStyle(
                                                            fontSize: 14.0,
                                                            color: Color(
                                                                0xff7A7A7A),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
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
                        // return Center(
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
