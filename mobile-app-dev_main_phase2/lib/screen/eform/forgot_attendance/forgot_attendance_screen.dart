import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hi_tech_app/common/helper/formatter_date_helper.dart';
import 'package:hi_tech_app/cubit/eform/time_attendance_forms/time_attendance_forms_cubit.dart';
import 'package:hi_tech_app/screen/eform/forgot_attendance/forgot_attendance_request_screen.dart';
import 'package:hi_tech_app/services/api/eform/eform_services.dart';
import 'package:intl/intl.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../common/constants/colors.dart';
import '../../../common/helper/general_helper.dart';
import '../../../gen/strings.g.dart';
import '../../../models/form/time_attendance/time_attendance_model.dart';
import '../../../models/task_home_model.dart';
import '../../../service_locator.dart';
import '../../../services/tools/fetch_eform_api_cubit.dart';
import '../../custom_dialog/show_dialog_slidable/show_dialog.dart';
import '../../widget/iconButtonBack.dart';
import '../../widget/tools/loading_widget.dart';
import 'forgot_approve_detail_screen.dart';

class ForgotAttendanceScreen extends StatefulWidget {
  const ForgotAttendanceScreen({super.key});

  @override
  State<ForgotAttendanceScreen> createState() => _ForgotAttendanceScreenState();
}

class _ForgotAttendanceScreenState extends State<ForgotAttendanceScreen> {
  final TimeAttendanceFormsCubit _TimeAttendanceFormsCubit =
      BlocProvider.of<TimeAttendanceFormsCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false);

  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  // * Slidable Action Auto Close
  bool slidableActionAutoClose = false;

  bool isFilter = false;

  List checkStatusIds = [];

  bool? isTodoChecked = false;
  bool? isDoingChecked = false;
  bool? isApproveChecked = false;
  bool? isSaveDrafChecked = false;
  bool? isRejectChecked = false;

  //  Request date
  DateTime _initialDateRequestStartDate =
      DateTime(DateTime.now().year, DateTime.now().month, 1);
  final DateTime _firstDateRequestStartDate = DateTime(DateTime.now().year - 1);
  DateTime _lastDateRequestStartDate = DateTime.now();

  DateTime _initialDateRequestEndDate = DateTime.now();
  final DateTime _firstDateRequestEndDate = DateTime.now();
  final DateTime _lastDateRequestEndDate = DateTime(DateTime.now().year + 1);

  String displayDateStart = "";
  String displayDateEnd = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      displayDateStart = formatterddMMyyyyHelper(_initialDateRequestStartDate);
      displayDateEnd = formatterddMMyyyyHelper(_initialDateRequestEndDate);
    });

    // Time attendance forms get api first
    // fetchTimeAttendanceRequestFormsCubit({});
    // * First load data
    firstLoad();
    // _TimeAttendanceFormsCubit.loadTimeAttendanceEform(
    //   firstLoad: true,
    //   startDate: formatterServerHelper(
    //     _initialDateRequestStartDate,
    //   ),
    //   endDate: formatterServerHelper(_initialDateRequestEndDate),
    //   statusIds: checkStatusIds,
    // );
  }

  Future<void> firstLoad() async {
    // * First load data
    _TimeAttendanceFormsCubit.loadTimeAttendanceEform(
      firstLoad: true,
      startDate: formatterServerHelper(
        _initialDateRequestStartDate,
      ),
      endDate: formatterServerHelper(_initialDateRequestEndDate),
      statusIds: checkStatusIds,
    );
  }

  _onRefresh() async {
    // Fetch api load
    _TimeAttendanceFormsCubit.loadTimeAttendanceEform(
      refresh: true,
      startDate: formatterServerHelper(
        _initialDateRequestStartDate,
      ),
      endDate: formatterServerHelper(_initialDateRequestEndDate),
      statusIds: checkStatusIds,
    );

    await Future.delayed(Duration(milliseconds: 1000));

    print("_onRefresh : _onRefresh");
    _refreshController.refreshCompleted();
    _refreshController.loadComplete();
  }

  _onLoading() async {
    // Fetch api loading
    _TimeAttendanceFormsCubit.loadTimeAttendanceEform();

    print("_onLoading : _onLoading");

    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use loadFailed(),if no data return,use LoadNodata()
    if (mounted) setState(() {});

    _refreshController.loadComplete();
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
  Widget _boxItemDetailWidget({required TimeAttendanceFormItem item}) {
    var requestId = item.requestId ?? 0;
    var requestNo = item.requestNo ?? "";
    var amountRecord = item.amountRecord ?? 0;
    var statusId = item.statusId ?? 0;
    var submitDate = item.submitDate ?? DateTime.now();
    // * วันที่
    var dateText = formatterddMMyyyyHelper(submitDate);
    // * เวลา
    var timeText = formatterddHHmmHelper(submitDate);

    var statusName = mapStatusApprove(statusId);
    var statusColor = mapStatusColor(statusId);

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffDCE6F7)),
        borderRadius: BorderRadius.all(Radius.circular(5.0)),
      ),
      child: InkWell(
        onTap: () {
          // * Save draf Or Reject
          if (statusId == 100 || statusId == 104 || statusId == 104) {
            // Add Request ใบลืมรูดบัตร
            Navigator.of(context, rootNavigator: false)
                .push(
              MaterialPageRoute(
                builder: (context) => ForgotAttendanceRequestScreen(
                  requestId: requestId,
                  submitDate: submitDate,
                  statusId: statusId,
                ),
              ),
            )
                .then((value) {
              printLoggerDev("CLOSE ForgotAttendanceRequestScreen");
              // Reload data
              // Fetch api load
              _TimeAttendanceFormsCubit.loadTimeAttendanceEform(
                  firstLoad: true);
            });
          } else {
            // Clear approver
            fetchGetApproverCubit(requestId: 0);
            Navigator.of(context, rootNavigator: false)
                .push(
              MaterialPageRoute(
                builder: (context) => ForgotApproveDetail(
                  boxBtnApprove: false,
                  requestId: requestId,
                  requestNo: requestNo,
                ),
              ),
            )
                .then((value) {
              // printLoggerDev("CLOSE ForgotApproveDetail");
              // // Reload data
              // // Fetch api load
              // _TimeAttendanceFormsCubit.loadTimeAttendanceEform(
              //     firstLoad: true);
            });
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
                      _dateWidget(dateText, mainColor, Colors.black),
                      const SizedBox(width: 10),
                      const Icon(FontAwesomeIcons.clock, color: mainColor),
                      const SizedBox(width: 5),
                      Text(timeText,
                          style:
                              TextStyle(color: Colors.black, fontSize: 10.0)),
                    ],
                  ),
                  Text(
                    statusName,
                    style: TextStyle(color: statusColor, fontSize: 12.0),
                  ),
                  // Text(" :::: $statusId"),
                ],
              ),

              // CODE-xxx
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "${requestNo}",
                    style: TextStyle(color: Color(0xff707070), fontSize: 10.0),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 100.0,
                    child: Row(
                      children: [
                        const Icon(Icons.list, color: mainColor),
                        const SizedBox(width: 5.0),
                        Text(
                          softWrap: true,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          "$amountRecord",
                          style: const TextStyle(fontSize: 10.0),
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
                  // * ห้ามวันที่เริ่มต้น ห้ามเกินวันสุดท้าย
                  _lastDateRequestStartDate = _initialDateRequestEndDate;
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
                    padding: const EdgeInsets.symmetric(horizontal: 5.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: EdgeInsets.only(bottom: 10.0),
                          child: Text(
                            context.t.requestDate,
                            style: TextStyle(fontSize: 14.0),
                          ),
                        ),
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
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          margin: EdgeInsets.only(left: 10),
                          child: Text(
                            context.t.status,
                            style: TextStyle(fontSize: 14.0),
                          ),
                        ),
                        SizedBox(
                          height: 140,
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
                                        checkStatusIds.add(100);
                                      });
                                      if (value == false) {
                                        //if you want to remove a single object from list
                                        checkStatusIds
                                            .removeWhere((i) => i == 100);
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

                              // Reject
                              Row(
                                children: [
                                  Checkbox(
                                    // tristate: true,
                                    value: isRejectChecked,
                                    onChanged: (bool? value) {
                                      setState(() {
                                        isRejectChecked = value;
                                        checkStatusIds.add(104);
                                      });
                                      if (value == false) {
                                        //if you want to remove a single object from list
                                        checkStatusIds
                                            .removeWhere((i) => i == 104);
                                      }
                                      setState(() {});
                                      printLoggerDev(
                                          "checkStatusIds : ${checkStatusIds}");
                                    },
                                  ),
                                  Text(
                                    "Reject",
                                    style: TextStyle(
                                        color: statusRejectColor, fontSize: 12),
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

                        // * Filter load data
                        _TimeAttendanceFormsCubit.loadTimeAttendanceEform(
                          hasFilter: true,
                          startDate: formatterServerHelper(
                            _initialDateRequestStartDate,
                          ),
                          endDate:
                              formatterServerHelper(_initialDateRequestEndDate),
                          statusIds: checkStatusIds,
                        );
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

  Future doDelete(BuildContext context) async {
    await showDialogDelete();
  }

  doNothing(BuildContext context) async {
    await showDialogDelete();
    // return true;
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
                    Text(context.t.requestList),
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
                  child: BlocBuilder<TimeAttendanceFormsCubit,
                      TimeAttendanceFormsState>(
                    builder: (context, state) {
                      // * Loadinding
                      if (state is TimeAttendanceFormsLoading) {
                        return Center(
                          child: loadingIndicator(),
                        );
                      }

                      if (state is TimeAttendanceFormLoadData) {
                        return SmartRefresher(
                          enablePullDown: true,
                          enablePullUp: _TimeAttendanceFormsCubit.isEnd,
                          controller: _refreshController,
                          onRefresh: _onRefresh,
                          onLoading: _onLoading,
                          child: SlidableAutoCloseBehavior(
                            closeWhenOpened: true,
                            child: ListView.builder(
                              padding: const EdgeInsets.fromLTRB(
                                  0.0, 10.0, 0.0, 0.0),
                              itemCount: state.contents.length,
                              shrinkWrap: true,
                              physics: const ScrollPhysics(),
                              itemBuilder: (context, index) {
                                TimeAttendanceFormItem item =
                                    state.contents[index];

                                var statusId = item.statusId ?? 0;
                                int requestId = item.requestId ?? 0;

                                // Fetch api load
                                // _TimeAttendanceFormsCubit.loadTimeAttendanceEform(
                                //     refresh: true);

                                return Container(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 2),
                                  child: Slidable(
                                    // Specify a key if the Slidable is dismissible.
                                    key: ValueKey(index),

                                    // Enable slidable
                                    // * Daft or reject
                                    enabled:
                                        (statusId == 100 || statusId == 104)
                                            ? true
                                            : false,

                                    // The start action pane is the one at the left or the top side.
                                    startActionPane: null,

                                    // The end action pane is the one at the right or the bottom side.
                                    endActionPane: ActionPane(
                                      motion: const ScrollMotion(),
                                      extentRatio: 0.2,
                                      // A pane can dismiss the Slidable.
                                      // dismissible: DismissiblePane(onDismissed: () {}),
                                      // dismissible: DismissiblePane(
                                      //   closeOnCancel: true,
                                      //   // confirmDismiss: () async {
                                      //   //   // * Show Dialog Delete
                                      //   //   return await showDialogDelete();
                                      //   // },
                                      //   onDismissed: () {},
                                      // ),
                                      // closeThreshold: 0.5,
                                      children: [
                                        Builder(builder: (context) {
                                          return SlidableAction(
                                            autoClose: false,
                                            onPressed:
                                                (BuildContext conext) async {
                                              // Slidable Controller
                                              final slidableController =
                                                  Slidable.of(context);
                                              // * Show Dialog Delete
                                              await showDialogDelete()
                                                  .then((value) {
                                                printLoggerDev(
                                                    "showDialogDelete : $value");

                                                // * ถ้าเป็น true ให้ลบข้อมูล
                                                if (value == true) {
                                                  printLoggerDev(
                                                      "Delete >>> requestId >>  $requestId");

                                                  var params = {
                                                    "requestId": requestId
                                                  };

                                                  // Close slidable control
                                                  slidableController?.close();

                                                  // * ลบข้อมูล save draft
                                                  EFormServices()
                                                      .eformDelete(
                                                          params: params)
                                                      .then((value) {
                                                    // Fetch api load
                                                    _TimeAttendanceFormsCubit
                                                        .loadTimeAttendanceEform(
                                                            refresh: true);
                                                  });
                                                  // Future.delayed(
                                                  //     Duration(milliseconds: 400),
                                                  //     () {});
                                                } else {
                                                  // Close slidable control
                                                  slidableController?.close();
                                                }
                                              });
                                              // return
                                            },
                                            flex: 1,
                                            backgroundColor: Color(0xFFFE4A49),
                                            foregroundColor: Colors.white,
                                            icon: Icons.delete,
                                          );
                                        }),
                                      ],
                                    ),

                                    // The child of the Slidable is what the user sees when the
                                    //  statusTemp: statusId,
                                    // component is not dragged.
                                    child: _boxItemDetailWidget(item: item),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      }
                      // * ไม่มีข้อมูล
                      return Center(
                        child: Text(context.t.dataNotFound),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          // Filter widget
          isFilter ? filterWidget() : const SizedBox()
        ],
      ),
      floatingActionButton: Container(
        margin: const EdgeInsets.only(bottom: 0.0),
        child: FloatingActionButton(
          // backgroundColor:
          //     listLeaveType.isEmpty ? Colors.grey[500] : const Color(0xffef582e),
          backgroundColor: const Color(0xffef582e),
          tooltip: 'Increment',
          onPressed: () {
            // Add Request ใบลืมรูดบัตร
            Navigator.of(context, rootNavigator: true)
                .push(
              MaterialPageRoute(
                builder: (context) => ForgotAttendanceRequestScreen(
                  requestId: 0,
                  submitDate: DateTime.now(),
                ),
              ),
            )
                .then((value) async {
              // *First load
              // await firstLoad();
            });
          },
          child: const Icon(Icons.add, color: Colors.white, size: 28),
        ),
      ),
    );
  }
}
