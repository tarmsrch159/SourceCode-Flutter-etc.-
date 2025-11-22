import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/cubit/task_id/task_id_cubit.dart';
import 'package:hi_tech_app/models/kpis_list_model.dart';
import 'package:intl/intl.dart';

import '../../common/helper/formatter_date_helper.dart';
import '../../gen/strings.g.dart';
import '../../models/task_home_model.dart';
import '../../models/task_id_model.dart';
import '../../service_locator.dart';
import '../../services/tools/fetch_api_cubit.dart';
import '../appbar/appbar_widget.dart';
import '../base_screen.dart';
import '../forgot_attendance/forgot_approve_detail_screen.dart';
import '../header/header_large.dart';
import '../travel_allowance/travel_allowance_approve_detail_screen.dart';
import '../widget/notification_bage_widget.dart';
import '../widget/profile_widget.dart';
import '../widget/task_widget.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  bool? isTodoChecked = false;
  bool? isDoingChecked = false;
  bool? isApproveChecked = false;
  bool? isFilter = false;

  DateTime? _currentDate = DateTime.now();

  DateTime? selectedDate;
  DateTime? selectedDateTo;

  String displayDate = "";
  String displayDateTo = "";

  DateTime _initialDate =
      DateTime(DateTime.now().year, DateTime.now().month, 1);
  DateTime _initialDateTo = DateTime.now();

  // กำหนดไว้ไม่เกิน 10 ปี
  DateTime _firstDate = DateTime(DateTime.now().year - 10);

  DateTime _lastDate = DateTime.now();
  // DateTime _lastDateTo = DateTime.now();
  DateTime _lastDateTo = DateTime(DateTime.now().year + 1);

  String selectedTaskType = "0";

  var params = {};

  List statusList = [];

  String startDate = "";
  String endDate = "";

  TaskIdCubit _TaskIdCubit = BlocProvider.of<TaskIdCubit>(
      NavigationService.navigatorKey.currentContext!,
      listen: false);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    final DateFormat formatter = DateFormat('dd/MM/yyyy');
    final String formattedCurrent = formatter.format(_currentDate!);
    // print("checkboxLeaveType Leave online formatted : $formatted");

    final DateFormat formatterParam = DateFormat('yyyy-MM-dd HH:mm:ss');
    String endDateParam = formatterParam.format(_currentDate!);

    setState(() {
      displayDate = "1/${(DateTime.now().month)}/${(DateTime.now().year)}";
      displayDateTo = formattedCurrent;

      params = {
        "page": {
          "sort": {"column": "0", "direction": "0"},
          "criteria": {
            "taskType": int.parse(selectedTaskType.toString()),
            "startDate": null,
            "endDate": null,
            // "statusIds": [1, 2, 3]
            "statusIds": statusList,
          },
          "page": 1,
          "pageSize": 20
        }
      };
    });

    Future.delayed(const Duration(milliseconds: 800), () async {
      // await fetchTaskIdApiCubit(params);
      _TaskIdCubit.loadTasks(firstLoad: true);

      // Set datetime start.
      startDate = formatterServerHelper(_initialDate);
      endDate = formatterServerHelper(_initialDateTo);
    });
  }

  Widget _boxCalendarWidget(text, isFirst) {
    return Flexible(
      child: InkWell(
        onTap: () {
          print(
              "DateTime(DateTime.now().year, DateTime.now().month, 1) : ${DateTime(DateTime.now().year, DateTime.now().month, 1)}");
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
            initialDate: isFirst ? _initialDate : _initialDateTo,
            firstDate: isFirst ? _firstDate : _initialDate,
            lastDate: isFirst ? _lastDate : _lastDateTo,
            // headerColor: mainColor,
            // selectedMonthBackgroundColor: mainColor,
            // unselectedMonthTextColor: mainColor,
          ).then((date) {
            if (date != null) {
              final DateFormat formatter = DateFormat('dd/MM/yyyy');
              final String formattedDateNew = formatter.format(date);

              setState(() {
                // selectedDate = date;
                if (isFirst) {
                  displayDate = formattedDateNew;
                  // เลือกวัน
                  selectedDate = date;
                  // เปลี่ยนวันที่ _initialDate
                  _initialDate = date;

                  startDate = formatterServerHelper(date);
                } else {
                  displayDateTo = formattedDateNew;
                  // เลือกวัน
                  selectedDateTo = date;
                  // เปลี่ยนวันที่ _initialDateTo
                  _initialDateTo = date;
                  // เปลี่ยนวันที่อันแรกให้ไม่เกิน _initialDateTo
                  _lastDate = date;
                  endDate = formatterServerHelper(date);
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
              Text(text),
              Icon(FontAwesomeIcons.calendar, color: mainColor)
            ],
          ),
        ),
      ),
    );
  }

  Widget _duringMonthWidget() {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(context.t.recieveDate),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _boxCalendarWidget(displayDate, true),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(context.t.to),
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
      padding: EdgeInsets.all(8),
      color: Colors.black.withOpacity(.5),
      height: double.infinity,
      // width: 400,
      child: Center(
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: 5),
          // height: 300,
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(30)),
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

                  // Close button.
                  Padding(
                    padding: const EdgeInsets.all(5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          onPressed: () {
                            // Navigator.pop(context);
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

              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date selecte.
                    _duringMonthWidget(),
                    const SizedBox(height: 15),

                    // Status
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: Text(context.t.status),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            // Todo
                            Row(
                              children: [
                                Checkbox(
                                  // tristate: true,
                                  value: isTodoChecked,
                                  onChanged: (bool? value) {
                                    setState(() {
                                      isTodoChecked = value;
                                    });
                                    if (value == false) {
                                      statusList.removeWhere((i) => i == 1);
                                    } else {
                                      statusList.add(1);
                                    }
                                    print("statusList : $statusList");
                                  },
                                ),
                                Text(
                                  context.t.todo,
                                  style: TextStyle(
                                      color: statusTodoColor, fontSize: 12),
                                )
                              ],
                            ),

                            // Doing
                            Row(
                              children: [
                                Checkbox(
                                  // tristate: true,
                                  value: isDoingChecked,
                                  onChanged: (bool? value) {
                                    print("isDoingChecked value : $value");
                                    setState(() {
                                      isDoingChecked = value;
                                    });
                                    print("isDoingChecked : $isDoingChecked");
                                    if (value == false) {
                                      statusList.removeWhere((i) => i == 2);
                                    } else {
                                      statusList.add(2);
                                    }
                                    print("statusList : $statusList");
                                  },
                                ),
                                Text(
                                  context.t.doing,
                                  style: TextStyle(
                                      color: statusDoingColor, fontSize: 12),
                                )
                              ],
                            ),

                            // Approve
                            Flexible(
                              child: Row(
                                children: [
                                  Checkbox(
                                    // tristate: true,
                                    value: isApproveChecked,
                                    onChanged: (bool? value) {
                                      setState(() {
                                        isApproveChecked = value;
                                      });
                                      if (value == false) {
                                        statusList.removeWhere((i) => i == 3);
                                      } else {
                                        statusList.add(3);
                                      }

                                      print("statusList : $statusList");
                                    },
                                  ),
                                  Flexible(
                                    child: Text(
                                      context.t.done,
                                      style: TextStyle(
                                          color: statusApproveColor,
                                          fontSize: 12),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        )
                      ],
                    ),

                    // Button
                    Container(
                      // padding: EdgeInsets.symmetric(horizontal: 20),
                      margin: EdgeInsets.only(bottom: 10),
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          setState(() {
                            isFilter = false;

                            // Fetch load task type
                            _TaskIdCubit.loadTasks(
                              hasFilter: true,
                              taskType: int.parse(selectedTaskType.toString()),
                              statusIds: statusList,
                              startDate: startDate,
                              endDate: endDate,
                            );
                          });

                          // fetch load
                          // await fetchTaskIdApiCubit(params);
                        },
                        style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all(
                              mainColor,
                            ),
                            shape: MaterialStateProperty.all<
                                RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18.0)),
                            )),
                        child: Text(context.t.filter),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      extendBodyBehindAppBar: false,
      appBarWidget: appbarWidget(title: context.t.approveTask),
      // appBarWidget: PreferredSize(
      //   preferredSize: const Size.fromHeight(80.0),
      //   child: AppBar(
      //     // leading: profileWidget(context),
      //     flexibleSpace: const Image(
      //       image: AssetImage('assets/images/header_big.png'),
      //       fit: BoxFit.cover,
      //     ),
      //     leading: Padding(
      //       padding: const EdgeInsets.symmetric(horizontal: 2),
      //       child: profileWidget(context),
      //     ),
      //     title: Text(
      //       context.t.approveTask,
      //       style: TextStyle(fontSize: 14.0),
      //     ),
      //     // title: Row(
      //     //   mainAxisAlignment: MainAxisAlignment.start,
      //     //   crossAxisAlignment: CrossAxisAlignment.center,
      //     //   children: <Widget>[
      //     //     Padding(
      //     //       padding: const EdgeInsets.symmetric(horizontal: 2),
      //     //       child: profileWidget(context),
      //     //     ),
      //     //     Expanded(
      //     //       child: Center(
      //     //         child: Container(
      //     //           margin: EdgeInsets.only(left: 30),
      //     //           child: Text(
      //     //             context.t.approveTask,
      //     //             style: TextStyle(fontSize: 14.0),
      //     //           ),
      //     //         ),
      //     //       ),
      //     //     )
      //     //   ],
      //     // ),
      //     automaticallyImplyLeading: false,
      //     centerTitle: true,
      //     actions: [
      //       // noticationsBadgeWidget(5),
      //     ],
      //     backgroundColor: Colors.transparent,
      //     elevation: 0.0,
      //   ),
      // ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 80,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.t.taskType,
                        // style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Container(
                        // padding: EdgeInsets.only(
                        //   top: 2.0,
                        //   bottom: 2.0,
                        // ),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(2.0),
                                child: InkWell(
                                  onTap: () async {
                                    setState(() {
                                      selectedTaskType = "0";
                                    });

                                    // Fetch load task type
                                    _TaskIdCubit.loadTasks(
                                        isTaskType: true, taskType: 0);
                                    // monitor network fetch
                                    await Future.delayed(
                                        Duration(milliseconds: 1000));

                                    // await fetchTaskIdApiCubit(params);
                                  },
                                  child: Chip(
                                    backgroundColor: selectedTaskType == "0"
                                        ? mainColor
                                        : Color(0xffD9D9D9),
                                    labelStyle: TextStyle(
                                        fontSize: 12.0,
                                        color: selectedTaskType == "0"
                                            ? Colors.white
                                            : Color(0xff8A8A8A)),
                                    label: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      child: Text(context.t.all),
                                    ),
                                  ),
                                ),
                              ),

                              // * Leave
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: InkWell(
                                  onTap: () async {
                                    setState(() {
                                      selectedTaskType = "1";
                                    });
                                    // Fetch load task type
                                    _TaskIdCubit.loadTasks(
                                        isTaskType: true, taskType: 1);
                                    // monitor network fetch
                                    await Future.delayed(
                                        Duration(milliseconds: 1000));
                                    // await fetchTaskIdApiCubit(params);
                                  },
                                  child: Chip(
                                    backgroundColor: selectedTaskType == "1"
                                        ? mainColor
                                        : Color(0xffD9D9D9),
                                    labelStyle: TextStyle(
                                        fontSize: 12.0,
                                        color: selectedTaskType == "1"
                                            ? Colors.white
                                            : Color(0xff8A8A8A)),
                                    label: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      child: Text(context.t.leave),
                                    ),
                                  ),
                                ),
                              ),

                              // * ลืมรูดบัตร
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: InkWell(
                                  onTap: () async {
                                    setState(() {
                                      selectedTaskType = "2";
                                    });
                                    // // Fetch load task type
                                    // _TaskIdCubit.loadTasks(
                                    //     isTaskType: true, taskType: 1);
                                    // // monitor network fetch
                                    // await Future.delayed(
                                    //     Duration(milliseconds: 1000));
                                    Params params = Params.fromJson({
                                      "startDate": "2023-11-13T00:00:00.000",
                                      "endDate": "2023-11-14T00:00:00.000",
                                      "leaveTypeId": 98,
                                      "employeeId": 1403020239
                                    });
                                    Navigator.of(context, rootNavigator: false)
                                        .push(
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            ForgotApproveDetail(
                                          boxBtnApprove: true,
                                          params: params,
                                          screenApprove: true,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Chip(
                                    backgroundColor: selectedTaskType == "2"
                                        ? mainColor
                                        : Color(0xffD9D9D9),
                                    labelStyle: TextStyle(
                                        fontSize: 12.0,
                                        color: selectedTaskType == "2"
                                            ? Colors.white
                                            : Color(0xff8A8A8A)),
                                    label: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      child: Text("ลืมรูดบัตร"),
                                    ),
                                  ),
                                ),
                              ),

                              // * เดินทาง/เบี้ยเลี้ยง
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: InkWell(
                                  onTap: () async {
                                    setState(() {
                                      selectedTaskType = "3";
                                    });
                                    Params params = Params.fromJson({
                                      "startDate": "2023-11-13T00:00:00.000",
                                      "endDate": "2023-11-14T00:00:00.000",
                                      "leaveTypeId": 98,
                                      "employeeId": 1403020239
                                    });
                                    Navigator.of(context, rootNavigator: false)
                                        .push(
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            TravelAllowanceApproveDetailScreen(
                                          boxBtnApprove: true,
                                          params: params,
                                          screenApprove: true,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Chip(
                                    backgroundColor: selectedTaskType == "3"
                                        ? mainColor
                                        : Color(0xffD9D9D9),
                                    labelStyle: TextStyle(
                                        fontSize: 12.0,
                                        color: selectedTaskType == "3"
                                            ? Colors.white
                                            : Color(0xff8A8A8A)),
                                    label: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      child: Text("เดินทาง/เบี้ยเลี้ยง"),
                                    ),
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    BlocBuilder<TaskIdCubit, TaskIdState>(
                      builder: (context, state) {
                        if (state is TaskIdLoadData) {
                          // TaskIdModel? contentsModel = state.contents;
                          // Contents contents = contentsModel!.contents;
                          // List<ContentItem>? contentItemList = contents.items;

                          // printLoggerDev(
                          //     "contentItemList.length : ${contentItemList.length}");
                          // return Text(
                          //   '${context.t.taskList} (${contentItemList.length})',

                          // );
                          List<ContentItem>? contentTaskItem =
                              state.contentTaskItem;

                          printLoggerDev(
                              "contentTaskItem: ${contentTaskItem.length}");
                          return Text(
                            '${context.t.taskList} (${state.totalRecord})',
                          );
                        }
                        return Text(
                          '${context.t.taskList}',
                        );
                      },
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          isFilter = true;
                        });
                      },
                      icon: Icon(
                        FontAwesomeIcons.sliders,
                        color: mainColor,
                      ),
                    )
                  ],
                ),
                Expanded(
                  child: Container(
                    // color: Colors.amber,
                    // width: 100,
                    child: TaskWidget(
                      filter: true,
                      boxBtnApprove: true,
                      screen: "task",
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Filter
          isFilter == true ? filterWidget() : const SizedBox()
        ],
      ),
    );
  }
}
