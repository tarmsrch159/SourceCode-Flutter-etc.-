import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hi_tech_app/common/helper/formatter_date_helper.dart';
import 'package:hi_tech_app/screen/forgot_attendance/forgot_attendance_request_screen.dart';
import 'package:intl/intl.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../common/constants/colors.dart';
import '../../common/helper/general_helper.dart';
import '../../gen/strings.g.dart';
import '../../models/task_home_model.dart';
import '../widget/iconButtonBack.dart';
import 'forgot_approve_detail_screen.dart';

class ForgotAttendanceScreen extends StatefulWidget {
  const ForgotAttendanceScreen({super.key});

  @override
  State<ForgotAttendanceScreen> createState() => _ForgotAttendanceScreenState();
}

class _ForgotAttendanceScreenState extends State<ForgotAttendanceScreen> {
  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  bool isFilter = false;

  List checkStatusIds = [];

  bool? isTodoChecked = false;
  bool? isDoingChecked = false;
  bool? isApproveChecked = false;
  bool? isSaveDrafChecked = false;

  //  Request date
  DateTime _initialDateRequestStartDate = DateTime.now();
  DateTime _firstDateRequestStartDate = DateTime(DateTime.now().year - 1);
  DateTime _lastDateRequestStartDate = DateTime.now();

  DateTime _initialDateRequestEndDate = DateTime.now();
  DateTime _firstDateRequestEndDate = DateTime.now();
  DateTime _lastDateRequestEndDate = DateTime(DateTime.now().year + 1);

  String displayDateStart = "";
  String displayDateEnd = "";

  _onRefresh() async {
    // Fetch api load leave
    // BlocProvider.of<LeaveCubit>(NavigationService.navigatorKey.currentContext!,
    //         listen: false)
    //     .loadLeave(refresh: true);
    await Future.delayed(Duration(milliseconds: 1000));

    print("_onRefresh : _onRefresh");
    _refreshController.refreshCompleted();
    _refreshController.loadComplete();
  }

  _onLoading() async {
    // Fetch api load leave
    // BlocProvider.of<LeaveCubit>(NavigationService.navigatorKey.currentContext!,
    //         listen: false)
    //     .loadLeave();

    print("_onLoading : _onLoading");

    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use loadFailed(),if no data return,use LoadNodata()
    if (mounted) setState(() {});

    _refreshController.loadComplete();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      displayDateStart = formatterddMMyyyyHelper(_initialDateRequestStartDate);
      displayDateEnd = formatterddMMyyyyHelper(_initialDateRequestEndDate);
    });
  }

  Widget _dateWidget(txt, Color colorCalendar, Color colorText) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(FontAwesomeIcons.calendar, color: colorCalendar),
        SizedBox(width: 5),
        Text(txt, style: TextStyle(color: colorText, fontSize: 10.0))
      ],
    );
  }

// * box detail
  Widget _boxItemDetailWidget({statusTemp = ""}) {
    //  final DateFormat formatter = DateFormat('dd/MM/yyyy');
    // final String formattedCurrent = formatter.format(_currentDate!);

    // DateTime? _startDate = item.startDate;
    // DateTime? _endDate = item.endDate;
    // DateTime? _createDate = item.createDate;
    // final DateFormat formatter = DateFormat('dd/MM/yyyy');
    // final DateFormat formatterTime = DateFormat('HH:mm:ss');

    // // final String formattedDateNew = formatter.format(_startDate!);

    // var startDate = formatter.format(_startDate);
    // var endDate = formatter.format(_endDate);
    // var createDate = formatter.format(_createDate);
    // var createDateTime = formatterTime.format(_createDate);
    // var leaveTypeName = item.leaveTypeName.toString();
    // var subject = item.subject.toString();
    // var remark = item.remark.toString();
    // var leaveTypeId = item.leaveTypeId;
    // var employeeId = item.employeeId;

    // bool showSingleDate = startDate == endDate ? true : false;

    // var status = mapStatusApprove(item.status ?? 0);

    Color statusColor = statusWiatingColor;

    if (statusTemp == "saveDraf") {
      statusTemp = "Save Draf";
      statusColor = statusSaveDrafColor;
    }

    // // Waiting Approve
    // if (item.status == 101) {
    //   statusColor = statusWiatingColor;
    // }
    // // Approve
    // if (item.status == 102) {
    //   statusColor = statusApproveXColor;
    // }

    // if (item.status == 103) {
    //   statusColor = statusNotApproveColor;
    // }

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffDCE6F7)),
        borderRadius: BorderRadius.all(Radius.circular(5.0)),
      ),
      child: InkWell(
        onTap: () {
          // DateFormat formatterParams = DateFormat('yyyy-MM-dd HH:mm:ss');
          // var startDateParams = formatterParams.format(item.startDate);
          // var endDateParams = formatterParams.format(item.endDate);

          // Params params = Params.fromJson({
          //   "startDate": startDateParams,
          //   "endDate": endDateParams,
          //   "leaveTypeId": leaveTypeId,
          //   "employeeId": employeeId
          // });
          if (statusTemp == 'Save Draf') {
            // Add Request ใบลืมรูดบัตร
            Navigator.of(context, rootNavigator: true).push(
              MaterialPageRoute(
                builder: (context) => ForgotAttendanceRequestScreen(),
              ),
            );
          } else {
            Params params = Params.fromJson({
              "startDate": "2023-11-13T00:00:00.000",
              "endDate": "2023-11-14T00:00:00.000",
              "leaveTypeId": 98,
              "employeeId": 1403020239
            });

            // printLoggerDev("Leave online detail params: ${jsonEncode(params)}");

            Navigator.of(context, rootNavigator: false).push(
              MaterialPageRoute(
                builder: (context) => ForgotApproveDetail(
                  boxBtnApprove: false,
                  params: params,
                ),
              ),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              /// Date period
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      _dateWidget("23/0/2022", mainColor, Colors.black),
                      SizedBox(width: 10),
                      Icon(FontAwesomeIcons.clock, color: mainColor),
                      SizedBox(width: 5),
                      Text("8.00",
                          style:
                              TextStyle(color: Colors.black, fontSize: 10.0)),
                    ],
                  ),
                  Text(
                    statusTemp,
                    style: TextStyle(color: statusColor, fontSize: 12.0),
                  ),
                ],
              ),

              // CODE-xxx
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "CODE-xxxxxxx",
                    style: TextStyle(color: Color(0xff707070), fontSize: 10.0),
                  ),
                  SizedBox(width: 10),
                  Container(
                    width: 250.0,
                    child: Row(
                      children: [
                        Icon(
                          Icons.list,
                          color: mainColor,
                        ),
                        SizedBox(
                          width: 5.0,
                        ),
                        Text(
                          softWrap: true,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          "4",
                          // "remarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkk",
                          style: TextStyle(fontSize: 10.0),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _boxCalendarWidget(text, isFirst) {
    return Flexible(
      child: InkWell(
        onTap: () {
          print('DateTime.now().year : ${DateTime.now().year}');

          // show date picker.
          showDatePicker(
            builder: (context, child) {
              return Theme(
                data: Theme.of(context).copyWith(
                  colorScheme: ColorScheme.light(
                    primary: mainColor,
                  ),
                  textButtonTheme: TextButtonThemeData(
                    style: TextButton.styleFrom(
                      primary: mainColor, // button text color
                    ),
                  ),
                ),
                child: child!,
              );
            },
            context: context,
            initialDate: isFirst
                ? _initialDateRequestStartDate
                : _initialDateRequestEndDate,
            firstDate: isFirst
                ? _firstDateRequestStartDate
                : _initialDateRequestStartDate,
            lastDate:
                isFirst ? _lastDateRequestStartDate : _lastDateRequestEndDate,
            // headerColor: mainColor,
            // selectedMonthBackgroundColor: mainColor,
            // unselectedMonthTextColor: mainColor,
          ).then((date) async {
            if (date != null) {
              setState(() {
                if (isFirst) {
                  displayDateStart = formatterddMMyyyyHelper(date);
                  _initialDateRequestStartDate = date;
                  _lastDateRequestStartDate = date;
                } else {
                  displayDateEnd = formatterddMMyyyyHelper(date);
                  _lastDateRequestStartDate = date;
                  _initialDateRequestEndDate = date;
                }
              });
              //   // fetch shift name
              //   fetachLeveShiftAgain(
              //       startDate: startDateShiftName, endDate: endDateShiftName);
              //   // fech leave permission
              //   await fetchLeavePermissionLoad();
            }
          });
        },
        child: Container(
          width: 150.0,
          padding: EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xffDCE6F7)),
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(text, style: TextStyle(fontSize: 12.0)),
              Icon(FontAwesomeIcons.calendar, color: mainColor)
            ],
          ),
        ),
      ),
    );
  }

  // Filter
  Widget filterWidget() {
    return Container(
      color: Colors.black.withOpacity(.5),
      // height: double.infinity,
      // width: 400,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: 5),
            // height: 300,
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(30)),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  // title & button
                  Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(context.t.filter),
                          ],
                        ),
                      ),

                      // btn close
                      Padding(
                        padding: const EdgeInsets.all(5),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  isFilter = false;
                                });
                              },
                              icon: Icon(Icons.close),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // During time.

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Request Date"),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _boxCalendarWidget(displayDateStart, true),
                            Text(context.t.to),
                            _boxCalendarWidget(displayDateEnd, false),
                          ],
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),

                  // GridView.count(
                  //   primary: false,
                  //   padding: const EdgeInsets.all(20),
                  //   crossAxisSpacing: 10,
                  //   mainAxisSpacing: 10,
                  //   crossAxisCount: 2,
                  //   children: <Widget>[
                  //     Text("data"),
                  //   ],
                  // ),

                  // Status waiting, not approve, approve, save darf
                  Padding(
                    padding: const EdgeInsets.all(0.0),
                    child: Column(
                      children: <Widget>[
                        SizedBox(
                          height: 100,
                          child: GridView.count(
                            physics: NeverScrollableScrollPhysics(),
                            // Create a grid with 2 columns. If you change the scrollDirection to
                            // horizontal, this would produce 2 rows.
                            // padding: const EdgeInsets.all(20),
                            childAspectRatio: 4,
                            crossAxisCount: 2,
                            mainAxisSpacing: 2,
                            crossAxisSpacing: 2,
                            // Generate 100 Widgets that display their index in the List
                            children: <Widget>[
                              // Waiting Approve
                              Row(
                                children: [
                                  Checkbox(
                                    // tristate: true,
                                    value: isTodoChecked,
                                    onChanged: (bool? value) {
                                      setState(() {
                                        isTodoChecked = value;

                                        checkStatusIds.add(101);
                                      });

                                      if (value == false) {
                                        //if you want to remove a single object from list
                                        checkStatusIds
                                            .removeWhere((i) => i == 101);
                                      }
                                      printLoggerDev(
                                          "checkStatusIds : ${checkStatusIds}");
                                      setState(() {});
                                    },
                                  ),
                                  Text(
                                    "Waiting Approve",
                                    style: TextStyle(
                                        color: statusTodoColor, fontSize: 12),
                                  )
                                ],
                              ),

                              // Not Approve
                              Row(
                                children: [
                                  Checkbox(
                                    // tristate: true,
                                    value: isDoingChecked,
                                    onChanged: (bool? value) {
                                      print("isDoingChecked value : $value");
                                      setState(() {
                                        isDoingChecked = value;
                                        print(
                                            "isDoingChecked : $isDoingChecked");
                                        checkStatusIds.add(103);
                                      });

                                      if (value == false) {
                                        //if you want to remove a single object from list
                                        checkStatusIds
                                            .removeWhere((i) => i == 103);
                                      }
                                      setState(() {});
                                      printLoggerDev(
                                          "checkStatusIds : ${checkStatusIds}");
                                    },
                                  ),
                                  Text(
                                    "Not Approve",
                                    style: TextStyle(
                                        color: Color.fromARGB(255, 255, 2, 2),
                                        fontSize: 12),
                                  )
                                ],
                              ),
                              // Approve
                              Row(
                                children: [
                                  Checkbox(
                                    // tristate: true,
                                    value: isApproveChecked,
                                    onChanged: (bool? value) {
                                      setState(() {
                                        isApproveChecked = value;
                                        checkStatusIds.add(102);
                                      });
                                      if (value == false) {
                                        //if you want to remove a single object from list
                                        checkStatusIds
                                            .removeWhere((i) => i == 102);
                                      }
                                      setState(() {});
                                      printLoggerDev(
                                          "checkStatusIds : ${checkStatusIds}");
                                    },
                                  ),
                                  Text(
                                    "Approve",
                                    style: TextStyle(
                                        color: statusApproveColor,
                                        fontSize: 12),
                                  )
                                ],
                              ),

                              // Save Daft
                              Row(
                                children: [
                                  Checkbox(
                                    // tristate: true,
                                    value: isSaveDrafChecked,
                                    onChanged: (bool? value) {
                                      setState(() {
                                        isSaveDrafChecked = value;
                                        checkStatusIds.add(000);
                                      });
                                      if (value == false) {
                                        //if you want to remove a single object from list
                                        checkStatusIds
                                            .removeWhere((i) => i == 000);
                                      }
                                      setState(() {});
                                      printLoggerDev(
                                          "checkStatusIds : ${checkStatusIds}");
                                    },
                                  ),
                                  Text(
                                    "Save Draf",
                                    style: TextStyle(
                                        color: statusSaveDrafColor,
                                        fontSize: 12),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20.0),

                  // Button
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    margin: EdgeInsets.only(bottom: 10),
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // print('submit checkvalue : ${checkvalue}');

                        setState(() {
                          isFilter = false;
                        });
                        // setState(() {
                        //   itemsDisplay = [];
                        //   // params = {
                        //   //   "page": {
                        //   //     "sort": {"column": "1", "direction": "1"},
                        //   //     "criteria": {
                        //   //       "leaveTypeIds": checkSelected,
                        //   //       "startDate": startDateLeaveParams,
                        //   //       "endDate": endDateLeaveParams,
                        //   //       "statusIds": checkStatusIds
                        //   //     },
                        //   //     "page": page,
                        //   //     "pageSize": pageSize
                        //   //   }
                        //   // };
                        //   printLoggerDev(
                        //       "Leave online checkSelected : ${checkSelected}, checkStatusIds : ${checkStatusIds}, startDate : ${startDateLeaveParams}, endDate : ${endDateLeaveParams}");

                        //   // Fetch api load leave
                        //   _LeaveCubit.loadLeave(
                        //     hasFilter: true,
                        //     leaveTypeIds: checkSelected,
                        //     statusIds: checkStatusIds,
                        //     startDate: startDateLeaveParams,
                        //     endDate: endDateLeaveParams,
                        //   );
                        // });
                      },
                      style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all(
                            mainColor,
                          ),
                          shape:
                              MaterialStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18.0)),
                          )),
                      child: Text(context.t.filter),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: iconButtonBack(context),
        flexibleSpace: const Image(
          image: AssetImage('assets/images/header_big.png'),
          fit: BoxFit.cover,
        ),
        title: Text(
          context.t.forgotAttendance,
          style: TextStyle(fontSize: 16.0),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header text and filter.
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Request List"),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          isFilter = true;
                        });
                      },
                      icon: const Icon(
                        FontAwesomeIcons.sliders,
                        color: mainColor,
                      ),
                    )
                  ],
                ),

                // Box detail ใบลืมรูดบัตร
                Expanded(
                  child: SmartRefresher(
                    enablePullDown: true,
                    enablePullUp: false,
                    controller: _refreshController,
                    onRefresh: _onRefresh,
                    onLoading: _onLoading,
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(0.0, 10.0, 0.0, 0.0),
                      itemCount: 20,
                      shrinkWrap: true,
                      physics: const ScrollPhysics(),
                      itemBuilder: (context, index) {
                        var statusTemp = "Waiting Approve";
                        if (index == 0 || index == 2) {
                          statusTemp = "saveDraf";
                        } else {}
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 2),
                          // child: _boxItemDetailWidget(),
                          child: Slidable(
                            // Specify a key if the Slidable is dismissible.
                            key: const ValueKey(0),

                            // The start action pane is the one at the left or the top side.
                            startActionPane: null,

                            // The end action pane is the one at the right or the bottom side.
                            endActionPane: ActionPane(
                              motion: ScrollMotion(),
                              // A pane can dismiss the Slidable.
                              dismissible: DismissiblePane(onDismissed: () {}),
                              children: [
                                Center(
                                  child: SlidableAction(
                                    onPressed: null,
                                    backgroundColor: Color(0xFFFE4A49),
                                    foregroundColor: Colors.white,
                                    icon: Icons.delete,
                                  ),
                                ),
                              ],
                            ),

                            // The child of the Slidable is what the user sees when the
                            // component is not dragged.
                            child: _boxItemDetailWidget(statusTemp: statusTemp),
                          ),
                        );
                        // return Container(
                        //   margin: const EdgeInsets.only(bottom: 10.0),
                        //   decoration: BoxDecoration(
                        //     color: Colors.white,
                        //     border: Border.all(
                        //         color: Color.fromARGB(255, 230, 215, 255)),
                        //     // border: Border.all(
                        //     //   width: 1.0,
                        //     //   color: mainColor,
                        //     // ),
                        //     borderRadius:
                        //         BorderRadius.all(Radius.circular(10.0)),
                        //   ),
                        //   child: Row(
                        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //     crossAxisAlignment: CrossAxisAlignment.center,
                        //     children: [
                        //       //  Title label
                        //       Padding(
                        //         padding: const EdgeInsets.all(8.0),
                        //         child: SizedBox(
                        //           width: 200.0,
                        //           child: Column(
                        //             mainAxisAlignment: MainAxisAlignment.start,
                        //             crossAxisAlignment:
                        //                 CrossAxisAlignment.start,
                        //             children: [
                        //               Column(
                        //                 // mainAxisAlignment:
                        //                 //     MainAxisAlignment
                        //                 //         .spaceBetween,
                        //                 crossAxisAlignment:
                        //                     CrossAxisAlignment.start,
                        //                 children: [
                        //                   Text(
                        //                     "รายการอนุมัติเอกสาร",
                        //                     style: TextStyle(
                        //                         fontWeight: FontWeight.bold),
                        //                   ),
                        //                   SizedBox(
                        //                     width: 120.0,
                        //                     child: Row(
                        //                       mainAxisAlignment:
                        //                           MainAxisAlignment
                        //                               .spaceBetween,
                        //                       children: [
                        //                         Text(
                        //                           "23/09/2022",
                        //                           style:
                        //                               TextStyle(fontSize: 10),
                        //                         ),
                        //                         Text(
                        //                           "8.00 น.",
                        //                           style:
                        //                               TextStyle(fontSize: 10),
                        //                         ),
                        //                       ],
                        //                     ),
                        //                   ),
                        //                 ],
                        //               ),
                        //             ],
                        //           ),
                        //         ),
                        //       ),

                        //       // Type
                        //       Center(
                        //         child: Padding(
                        //             padding:
                        //                 EdgeInsets.symmetric(horizontal: 8.0),
                        //             child: Text(
                        //               "Leave Online",
                        //               style: TextStyle(color: mainColor),
                        //             )),
                        //       )
                        //     ],
                        //   ),
                        // );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Filter widget
          isFilter ? filterWidget() : const SizedBox()
        ],
      ),
      floatingActionButton: FloatingActionButton(
        // backgroundColor:
        //     listLeaveType.isEmpty ? Colors.grey[500] : const Color(0xffef582e),
        backgroundColor: const Color(0xffef582e),
        tooltip: 'Increment',
        onPressed: () {
          // Add Request ใบลืมรูดบัตร
          Navigator.of(context, rootNavigator: true).push(
            MaterialPageRoute(
              builder: (context) => ForgotAttendanceRequestScreen(),
            ),
          );

          // listLeaveType.isNotEmpty
          //     ? Navigator.of(context, rootNavigator: true)
          //         .push(
          //         MaterialPageRoute(
          //           builder: (context) => AddLeaveOnlineScreen(
          //             listLeaveType: listLeaveType,
          //           ),
          //         ),
          //       )
          //         .then((value) {
          //         print("Refresh");
          //         // params = {
          //         //   "page": {
          //         //     "sort": {"column": "1", "direction": "1"},
          //         //     "criteria": {
          //         //       "leaveTypeIds": checkSelected,
          //         //       "startDate": startDateLeaveParams,
          //         //       "endDate": endDateLeaveParams,
          //         //       "statusIds": checkStatusIds
          //         //     },
          //         //     "page": 1,
          //         //     "pageSize": pageSize
          //         //   }
          //         // };
          //         // fetchLeaveApiCubit(params);
          //       })
          //     : null;
        },
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }
}
