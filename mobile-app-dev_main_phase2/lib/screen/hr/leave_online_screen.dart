import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/cubit/leave/leave_cubit.dart';
import 'package:hi_tech_app/cubit/leave_type/leave_type_cubit.dart';
import 'package:hi_tech_app/screen/widget/tools/loading_widget.dart';
import 'package:hi_tech_app/services/tools/fetch_api_cubit.dart';
import 'package:intl/intl.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../common/constants/colors.dart';
import '../../gen/strings.g.dart';
import '../../models/leave_model.dart';
import '../../models/leave_type_model.dart';
import '../../models/task_home_model.dart';
import '../../service_locator.dart';
import '../task/approve_detail_screen.dart';
import '../widget/iconButtonBack.dart';
import 'add_leave_online_screen.dart';

class LeaveOnlineScreen extends StatefulWidget {
  const LeaveOnlineScreen({super.key});

  @override
  State<LeaveOnlineScreen> createState() => _LeaveOnlineScreenState();
}

class _LeaveOnlineScreenState extends State<LeaveOnlineScreen> {
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  bool isFilter = false;
  List<bool> checkvalue = List<bool>.filled(2, false);
  List<Map> checkboxLeaveType = [];
  List<Map> listLeaveType = [];
  List<bool> checkvalueLeaveType = [];

  bool? isTodoChecked = false;
  bool? isDoingChecked = false;
  bool? isApproveChecked = false;

  DateTime? _currentDate = DateTime.now();

  DateTime? selectedDate;
  DateTime? selectedDateTo;

  String displayDate = "";
  String displayDateTo = "";

  DateTime _initialDate =
      DateTime(DateTime.now().year, DateTime.now().month, 1);
  DateTime _initialDateTo = DateTime.now();
  // DateTime _initialDateTo = DateTime(DateTime.now().year + 1);

  // กำหนดไว้ไม่เกิน 10 ปี
  DateTime _firstDate = DateTime(DateTime.now().year - 10);

  DateTime _lastDate = DateTime.now();
  // DateTime _lastDateTo = DateTime.now();
  DateTime _lastDateTo = DateTime(DateTime.now().year + 1);

  List<LeaveTypeItem>? leaveType;

  var params = {};
  List checkSelected = [];
  List checkStatusIds = [];

  String startDateLeaveParams = "";
  String endDateLeaveParams = "";

  int page = 1;
  int pageSize = 5;

  // Show data...
  List<Item> itemsDisplay = [];

  LeaveCubit _LeaveCubit = BlocProvider.of<LeaveCubit>(
      NavigationService.navigatorKey.currentContext!,
      listen: false);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("checkboxLeaveType Leave online _currentDate : ${_currentDate}");

    final DateFormat formatter = DateFormat('dd/MM/yyyy');
    final String formattedCurrent = formatter.format(_currentDate!);
    // print("checkboxLeaveType Leave online formatted : $formatted");

    setState(() {
      itemsDisplay = [];
      displayDate = "1/${(DateTime.now().month)}/${(DateTime.now().year)}";
      displayDateTo = formattedCurrent;

      selectedDate = DateTime(DateTime.now().year, DateTime.now().month, 1);
      selectedDateTo = _currentDate;

      printLoggerDev("selectedDate initi : ${selectedDate}");
      printLoggerDev("selectedDate initi selectedDateTo: ${selectedDateTo}");

      DateFormat formatterParams = DateFormat('yyyy-MM-dd HH:mm:ss');
      startDateLeaveParams = formatterParams.format(selectedDate!);
      endDateLeaveParams = formatterParams.format(selectedDateTo!);

      printLoggerDev(
          "selectedDate initi startDateLeaveParams: ${startDateLeaveParams}");
      printLoggerDev(
          "selectedDate initi endDateLeaveParams : ${endDateLeaveParams}");
    });

    // printLoggerDev("leave online params : ${params}");
    // Fetch api leave data
    BlocProvider.of<LeaveCubit>(NavigationService.navigatorKey.currentContext!,
            listen: false)
        .loadLeave(firstLoad: true);

    // Fetch leave data
    // fetchLeaveApiCubit(params);
    // Leave Type.
    fetchLeaveTypeApiCubit();

    Future.delayed(const Duration(milliseconds: 1500), () async {
      print('Fetch data'); // Prints after 1 second.
      // Select leave type.
      leaveType = BlocProvider.of<LeaveTypeCubit>(
              NavigationService.navigatorKey.currentContext!,
              listen: false)
          .leaveType;

      print('Get leaveType   > ${leaveType}');
      for (var element in leaveType!) {
        LeaveTypeItem item = element;

        var leaveTypeId = item.leaveTypeId;
        var leaveTypeName = item.leaveTypeName;

        // Checkbox leave type
        checkboxLeaveType
            .add({'leaveTypeId': leaveTypeId, 'leaveTypeName': leaveTypeName});

        // itemsDisplay = BlocProvider.of<LeaveCubit>(
        //         NavigationService.navigatorKey.currentContext!,
        //         listen: false)
        //     .listData;
      }

      print("checkboxLeaveType Leave online xx : ${checkboxLeaveType}");

      setState(() {
        checkvalue = List<bool>.filled(checkboxLeaveType.length, false);

        // To add leave online.
        // Leave Type
        listLeaveType = checkboxLeaveType;
      });

      // Leave Shift
      fetchLeaveShiftApiCubit(
          startDate: startDateLeaveParams, endDate: endDateLeaveParams);

      print("listLeaveType Leave online : ${listLeaveType}");
    });
  }

  // Checkbox element
  Widget _element(String id, int index, leaveTypeId) {
    // index added
    return Row(
      children: <Widget>[
        Checkbox(
          value: checkvalue[index], // [index] added
          onChanged: (value) {
            setState(
              () {
                checkvalue[index] = value!; // [index] added
                checkSelected.add(leaveTypeId);
                if (value == false) {
                  //if you want to remove a single object from list
                  checkSelected.removeWhere((i) => i == leaveTypeId);
                }

                // set
                printLoggerDev("checkvalue : ${checkvalue}");
                printLoggerDev("checkSelected : ${checkSelected}");

                printLoggerDev("checkSelected value : ${value}");
              },
            );
          },
        ),
        Flexible(
            child: Text(
          '$id',
          style: TextStyle(fontSize: 12),
        ))
      ],
    );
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

  Widget _boxLeaveDetailWidget(Item item) {
    //  final DateFormat formatter = DateFormat('dd/MM/yyyy');
    // final String formattedCurrent = formatter.format(_currentDate!);

    DateTime? _startDate = item.startDate;
    DateTime? _endDate = item.endDate;
    DateTime? _createDate = item.createDate;
    final DateFormat formatter = DateFormat('dd/MM/yyyy');
    final DateFormat formatterTime = DateFormat('HH:mm:ss');

    // final String formattedDateNew = formatter.format(_startDate!);

    var startDate = formatter.format(_startDate);
    var endDate = formatter.format(_endDate);
    var createDate = formatter.format(_createDate);
    var createDateTime = formatterTime.format(_createDate);
    var leaveTypeName = item.leaveTypeName.toString();
    var subject = item.subject.toString();
    var remark = item.remark.toString();
    var leaveTypeId = item.leaveTypeId;
    var employeeId = item.employeeId;

    var status = mapStatusApprove(item.status ?? 0);

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffDCE6F7)),
        borderRadius: BorderRadius.all(Radius.circular(5.0)),
      ),
      child: InkWell(
        onTap: () {
          DateFormat formatterParams = DateFormat('yyyy-MM-dd HH:mm:ss');
          var startDateParams = formatterParams.format(item.startDate);
          var endDateParams = formatterParams.format(item.endDate);

          Params params = Params.fromJson({
            "startDate": startDateParams,
            "endDate": endDateParams,
            "leaveTypeId": leaveTypeId,
            "employeeId": employeeId
          });

          printLoggerDev("params leave online: ${params}");

          Navigator.of(context, rootNavigator: false).push(
            MaterialPageRoute(
              builder: (context) => ApproveDetail(
                boxBtnApprove: false,
                params: params,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              /// Date period
              Row(
                children: [
                  _dateWidget(startDate, mainColor, Colors.black),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Text(context.t.to),
                  ),
                  _dateWidget(endDate, mainColor, Colors.black),
                ],
              ),

              // Text status
              const SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    leaveTypeName,
                    style: TextStyle(color: mainColor, fontSize: 10.0),
                  ),
                  SizedBox(width: 20),
                  Text(
                    subject,
                    style: TextStyle(fontSize: 10.0),
                  ),
                ],
              ),

              // Datetime and status approve.
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      _dateWidget(
                          createDate, Color(0xff707070), Color(0xff707070)),
                      SizedBox(width: 10),
                      Icon(FontAwesomeIcons.clock, color: Color(0xff707070)),
                      SizedBox(width: 5),
                      Text(createDateTime,
                          style: TextStyle(
                              color: Color(0xff707070), fontSize: 10.0)),
                    ],
                  ),
                  Text(
                    status,
                    style: TextStyle(color: Color(0xffFF0000), fontSize: 12.0),
                  ),
                ],
              ),

              // Remark
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.t.remark,
                    style: TextStyle(color: Color(0xff707070), fontSize: 10.0),
                  ),
                  SizedBox(width: 10),
                  Container(
                    width: 250.0,
                    child: Text(
                      softWrap: true,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      remark,
                      // "remarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkk",
                      style: TextStyle(fontSize: 10.0),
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

  Widget _boxLeaveDetailNewWidget(LeaveItem item) {
    //  final DateFormat formatter = DateFormat('dd/MM/yyyy');
    // final String formattedCurrent = formatter.format(_currentDate!);

    DateTime? _startDate = item.startDate;
    DateTime? _endDate = item.endDate;
    DateTime? _createDate = item.createDate;
    final DateFormat formatter = DateFormat('dd/MM/yyyy');
    final DateFormat formatterTime = DateFormat('HH:mm:ss');

    // final String formattedDateNew = formatter.format(_startDate!);

    var startDate = formatter.format(_startDate);
    var endDate = formatter.format(_endDate);
    var createDate = formatter.format(_createDate);
    var createDateTime = formatterTime.format(_createDate);
    var leaveTypeName = item.leaveTypeName.toString();
    var subject = item.subject.toString();
    var remark = item.remark.toString();
    var leaveTypeId = item.leaveTypeId;
    var employeeId = item.employeeId;

    bool showSingleDate = startDate == endDate ? true : false;

    var status = mapStatusApprove(item.status ?? 0);

    Color statusColor = statusWiatingColor;

    // Waiting Approve
    if (item.status == 101) {
      statusColor = statusWiatingColor;
    }
    // Approve
    if (item.status == 102) {
      statusColor = statusApproveXColor;
    }

    if (item.status == 103) {
      statusColor = statusNotApproveColor;
    }

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffDCE6F7)),
        borderRadius: BorderRadius.all(Radius.circular(5.0)),
      ),
      child: InkWell(
        onTap: () {
          DateFormat formatterParams = DateFormat('yyyy-MM-dd HH:mm:ss');
          var startDateParams = formatterParams.format(item.startDate);
          var endDateParams = formatterParams.format(item.endDate);

          Params params = Params.fromJson({
            "startDate": startDateParams,
            "endDate": endDateParams,
            "leaveTypeId": leaveTypeId,
            "employeeId": employeeId
          });

          printLoggerDev("Leave online detail params: ${jsonEncode(params)}");

          Navigator.of(context, rootNavigator: false).push(
            MaterialPageRoute(
              builder: (context) => ApproveDetail(
                boxBtnApprove: false,
                params: params,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              /// Date period
              Row(
                children: [
                  _dateWidget(startDate, mainColor, Colors.black),
                  !showSingleDate
                      ? Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0),
                          child: Text(context.t.to),
                        )
                      : const SizedBox(),
                  !showSingleDate
                      ? _dateWidget(endDate, mainColor, Colors.black)
                      : const SizedBox(),
                ],
              ),

              // Text status
              const SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    leaveTypeName,
                    style: TextStyle(color: mainColor, fontSize: 10.0),
                  ),
                  SizedBox(width: 20),
                  Text(
                    subject,
                    style: TextStyle(fontSize: 10.0),
                  ),
                ],
              ),

              // Datetime and status approve.
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      _dateWidget(
                          createDate, Color(0xff707070), Color(0xff707070)),
                      SizedBox(width: 10),
                      Icon(FontAwesomeIcons.clock, color: Color(0xff707070)),
                      SizedBox(width: 5),
                      Text(createDateTime,
                          style: TextStyle(
                              color: Color(0xff707070), fontSize: 10.0)),
                    ],
                  ),
                  Text(
                    status,
                    style: TextStyle(color: statusColor, fontSize: 12.0),
                  ),
                ],
              ),

              // Remark
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.t.remark,
                    style: TextStyle(color: Color(0xff707070), fontSize: 10.0),
                  ),
                  SizedBox(width: 10),
                  Container(
                    width: 250.0,
                    child: Text(
                      softWrap: true,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      remark,
                      // "remarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkk",
                      style: TextStyle(fontSize: 10.0),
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

  // Calendar
  Widget _boxCalendarWidget(text, isFirst) {
    return Flexible(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: InkWell(
          onTap: () {
            print('xxxxx _currentDate : $_currentDate');

            // show datepicker.
            showDatePicker(
              builder: (context, child) {
                return Theme(
                  data: Theme.of(context).copyWith(
                    datePickerTheme: const DatePickerThemeData(
                        // headerBackgroundColor: Color(0xFF2296F3),
                        // headerForegroundColor: Colors.white,
                        // backgroundColor: Color(0xFFE6F3FD),
                        // yearStyle: TextStyle(color: Colors.amber),

                        ),
                    colorScheme: ColorScheme.light(
                      primary: mainColor,
                    ),
                    // unselectedWidgetColor: Colors.yellow,
                    // disabledColor: Colors.blue,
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
              initialDate: isFirst ? _initialDate : _initialDateTo,
              firstDate: isFirst ? _firstDate : _initialDate,
              lastDate: isFirst ? _lastDate : _lastDateTo,
              // selectableDayPredicate: (DateTime val) {
              //   return false;
              // },
              // initialDate: DateTime(2022),
              // firstDate: DateTime(2021),
              // lastDate: DateTime(2022),

              // headerColor: mainColor,
            ).then((date) {
              if (date != null) {
                final DateFormat formatter = DateFormat('dd/MM/yyyy');
                final String formattedDateNew = formatter.format(date!);
                setState(() {
                  selectedDate = date;
                  if (isFirst) {
                    displayDate = formattedDateNew;
                    selectedDate = date;
                    // เลือกวัน
                    selectedDate = date;
                    // เปลี่ยนวันที่ _initialDate
                    _initialDate = date;

                    // Params date
                    DateFormat formatterParams =
                        DateFormat('yyyy-MM-dd HH:mm:ss');
                    startDateLeaveParams = formatterParams.format(date);
                  } else {
                    displayDateTo = formattedDateNew;
                    selectedDateTo = date;
                    // เปลี่ยนวันที่ _initialDateTo
                    _initialDateTo = date;
                    // เปลี่ยนวันที่อันแรกให้ไม่เกิน _initialDateTo
                    _lastDate = date;

                    // Params date
                    DateFormat formatterParams =
                        DateFormat('yyyy-MM-dd HH:mm:ss');
                    // startDateLeaveParams = formatterParams.format(date);
                    endDateLeaveParams = formatterParams.format(date);
                  }
                });
              }
            });
          },
          child: Container(
            width: 150.0,
            padding: EdgeInsets.all(6.0),
            decoration: BoxDecoration(
              border: Border.all(color: mainColor),
              borderRadius: BorderRadius.all(Radius.circular(10.0)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  text,
                  style: TextStyle(fontSize: 12),
                ),
                Icon(FontAwesomeIcons.calendar, color: mainColor)
              ],
            ),
          ),
        ),
      ),
    );
  }

  // During
  Widget _duringMonthWidget() {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(context.t.createDate),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _boxCalendarWidget(displayDate, true),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  context.t.to,
                  style: TextStyle(fontSize: 12),
                ),
              ),
              _boxCalendarWidget(displayDateTo, false),
            ],
          )
        ],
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
                  _duringMonthWidget(),
                  const SizedBox(height: 15),

                  // Status approve
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Text(context.t.status),
                      ),
                      Container(
                        height: 30,
                        child: Row(
                          children: [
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
                                      print("isDoingChecked : $isDoingChecked");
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
                          ],
                        ),
                      ),
                      Container(
                        height: 30,
                        child: Row(
                          children: [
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
                                      color: statusApproveColor, fontSize: 12),
                                )
                              ],
                            ),
                          ],
                        ),
                      )
                    ],
                  ),

                  // Leave type
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Text(context.t.leaveType),
                      )
                    ],
                  ),
                  // Expanded(child:
                  Flexible(
                    child: Container(
                      height: MediaQuery.of(context).size.height / 3,
                      child: GridView.count(
                        // Create a grid with 2 columns. If you change the scrollDirection to
                        // horizontal, this produces 2 rows.
                        crossAxisCount: 2,
                        childAspectRatio: 4,
                        // Generate 100 widgets that display their index in the List.
                        children:
                            List.generate(checkboxLeaveType.length, (index) {
                          var name = checkboxLeaveType[index]['leaveTypeName'];
                          int leaveTypeId =
                              checkboxLeaveType[index]['leaveTypeId'];
                          // print('index of checkboxLeaveType : ${index}');
                          // print('index runtimeType: ${index.runtimeType}');
                          // print(
                          //     'index checkboxLeaveType: ${checkboxLeaveType.length}');

                          return _element(name, index, leaveTypeId);
                        }),
                      ),
                    ),
                  ),

                  // Button
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    margin: EdgeInsets.only(bottom: 10),
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        print('submit checkvalue : ${checkvalue}');

                        setState(() {
                          isFilter = false;
                        });
                        setState(() {
                          itemsDisplay = [];
                          // params = {
                          //   "page": {
                          //     "sort": {"column": "1", "direction": "1"},
                          //     "criteria": {
                          //       "leaveTypeIds": checkSelected,
                          //       "startDate": startDateLeaveParams,
                          //       "endDate": endDateLeaveParams,
                          //       "statusIds": checkStatusIds
                          //     },
                          //     "page": page,
                          //     "pageSize": pageSize
                          //   }
                          // };
                          printLoggerDev(
                              "Leave online checkSelected : ${checkSelected}, checkStatusIds : ${checkStatusIds}, startDate : ${startDateLeaveParams}, endDate : ${endDateLeaveParams}");

                          // Fetch api load leave
                          _LeaveCubit.loadLeave(
                            hasFilter: true,
                            leaveTypeIds: checkSelected,
                            statusIds: checkStatusIds,
                            startDate: startDateLeaveParams,
                            endDate: endDateLeaveParams,
                          );
                        });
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

  _onRefresh() async {
    // Fetch api load leave
    BlocProvider.of<LeaveCubit>(NavigationService.navigatorKey.currentContext!,
            listen: false)
        .loadLeave(refresh: true);

    print("_onRefresh : _onRefresh");
    _refreshController.refreshCompleted();
    _refreshController.loadComplete();
  }

  _onLoading() async {
    // Fetch api load leave
    BlocProvider.of<LeaveCubit>(NavigationService.navigatorKey.currentContext!,
            listen: false)
        .loadLeave();

    print("_onLoading : _onLoading");

    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use loadFailed(),if no data return,use LoadNodata()
    if (mounted) setState(() {});

    _refreshController.loadComplete();
  }

  // @override
  // void dispose() {
  //   _refreshController.dispose();
  //   super.dispose();
  // }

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
          context.t.leaveOnline,
          style: TextStyle(fontSize: 16.0),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(0, 70, 42, 42),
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
                    Text(context.t.leaveOnlineList),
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

                // Box detail leave online.
                // SizedBox(height: 10),
                Expanded(child: BlocBuilder<LeaveCubit, LeaveState>(
                  builder: (context, state) {
                    printLoggerDev("state : ${state}");
                    if (state is LeaveLoading) {
                      return Center(
                        child: loadingIndicator(),
                      );
                    }

                    if (state is LeaveLoadData) {
                      List<LeaveItem> contentsLeave = state.contentsLeave;
                      printLoggerDev(
                          "LeaveLoadData :: ${contentsLeave.length}");
                      printLoggerDev(
                          "_LeaveCubit.isEnd :: ${_LeaveCubit.isEnd}");
                      return SmartRefresher(
                        enablePullDown: true,
                        enablePullUp: _LeaveCubit.isEnd,
                        controller: _refreshController,
                        onRefresh: _onRefresh,
                        onLoading: _onLoading,
                        child: ListView.builder(
                            // itemCount: itemsDisplay.length,
                            itemCount: contentsLeave.length,
                            itemBuilder: (BuildContext context, int index) {
                              LeaveItem item = contentsLeave[index];
                              printLoggerDev("LeaveLoadData :: item ${item}");
                              // return Container(
                              //   child: Text("xxx"),
                              // );
                              return Container(
                                margin: EdgeInsets.symmetric(vertical: 2),
                                child: _boxLeaveDetailNewWidget(item),
                              );
                            }),
                      );
                    }
                    // if (state is LeaveLoaded) {
                    //   LeaveModel leaveModel = state.contents;
                    //   List<Item> items = leaveModel.contents.items;

                    //   printLoggerDev("Build leave items : ${items}");
                    //   return Container(
                    //     child: SmartRefresher(
                    //       enablePullDown: true,
                    //       enablePullUp: true,
                    //       controller: _refreshController,
                    //       onRefresh: _onRefresh,
                    //       onLoading: _onLoading,
                    //       child: ListView.builder(
                    //           // itemCount: itemsDisplay.length,
                    //           itemCount: items.length,
                    //           itemBuilder: (BuildContext context, int index) {
                    //             Item item = items[index];
                    //             return Container(
                    //               margin: EdgeInsets.symmetric(vertical: 2),
                    //               child: _boxLeaveDetailWidget(item),
                    //             );
                    //           }),
                    //     ),
                    //   );
                    // }

                    return Center(
                      child: Text(context.t.dataNotFound),
                    );
                  },
                )),
              ],
            ),
          ),
          // Filter widget
          isFilter ? filterWidget() : const SizedBox()
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor:
            listLeaveType.isEmpty ? Colors.grey[500] : const Color(0xffef582e),
        tooltip: 'Increment',
        onPressed: () {
          // Add leave online.
          listLeaveType.isNotEmpty
              ? Navigator.of(context, rootNavigator: true)
                  .push(
                  MaterialPageRoute(
                    builder: (context) => AddLeaveOnlineScreen(
                      listLeaveType: listLeaveType,
                    ),
                  ),
                )
                  .then((value) {
                  print("Refresh");
                  // params = {
                  //   "page": {
                  //     "sort": {"column": "1", "direction": "1"},
                  //     "criteria": {
                  //       "leaveTypeIds": checkSelected,
                  //       "startDate": startDateLeaveParams,
                  //       "endDate": endDateLeaveParams,
                  //       "statusIds": checkStatusIds
                  //     },
                  //     "page": 1,
                  //     "pageSize": pageSize
                  //   }
                  // };
                  // fetchLeaveApiCubit(params);
                })
              : null;
        },
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }
}
