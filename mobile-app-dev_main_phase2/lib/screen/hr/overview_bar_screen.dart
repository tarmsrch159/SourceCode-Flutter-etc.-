import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/cubit/leave_history/leave_history_cubit.dart';
import 'package:hi_tech_app/cubit/leave_history_month_list/leave_history_month_list_cubit.dart';
import 'package:hi_tech_app/screen/widget/dialog_custom_widget.dart';
import 'package:hi_tech_app/screen/widget/tools/loading_widget.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../gen/strings.g.dart';
import '../../models/leave_history_model.dart';
import '../../models/leave_history_month_list_model.dart';
import '../../service_locator.dart';
import '../../services/tools/fetch_api_cubit.dart';
import '../widget/iconButtonBack.dart';

class OverviewBarScreen extends StatefulWidget {
  final List<Map> listLeaveType;
  const OverviewBarScreen({super.key, required this.listLeaveType});

  @override
  State<OverviewBarScreen> createState() => _OverviewBarScreenState();
}

class _ChartData {
  _ChartData(this.x, this.y);

  final String x;
  final double y;
}

class _OverviewBarScreenState extends State<OverviewBarScreen> {
  List<_ChartData>? data;
  TooltipBehavior? _tooltip;
  SelectionBehavior? _selectionBehavior;
  Widget dialogBox = SizedBox();

  bool isDialog = false;
  bool isFilter = false;
  bool? isTodoChecked = false;

  bool clickBar = false;

  int? i;
  // List<bool> checkvalue = new List<bool>.filled(12, false);
  List<bool> checkvalue = new List<bool>.filled(2, false);

  List checkboxLeaveType = [];
  List<bool> checkvalueLeaveType = [];

  String showMonth = '';
  String showMonthTo = '';
  int selectStartMonth = 0;
  int selectEndMonth = 0;
  DateTime _currentDate = DateTime.now();
  DateTime showMonthDate = DateTime.now();
  DateTime showMonthDateTo = DateTime.now();

  DateTime _initialDate = DateTime(DateTime.now().year, 1);
  // DateTime _initialDateTo = DateTime(DateTime.now().year, 12);
  DateTime _initialDateTo = DateTime.now();

  DateTime _lastDate = DateTime(DateTime.now().year, 12);
  DateTime _lastDateTo = DateTime(DateTime.now().year, 12);
  double heightCharBox = 70.0;

  List checkSelected = [];

  List<ItemElement>? itemsHistoryData = [];

  @override
  void initState() {
    data = [
      _ChartData('ม.ค.', 0),
      _ChartData('ก.พ.', 0),
      _ChartData('มี.ค', 0),
      _ChartData('เม.ษ.', 0),
      _ChartData('พ.ค.', 0),
      _ChartData('มิ.ย.', 0),
      _ChartData('ก.ค.', 0),
      _ChartData('ส.ค.', 0),
      _ChartData('ก.ย.', 0),
      _ChartData('ต.ค.', 0),
      _ChartData('พ.ย.', 0),
      _ChartData('ธ.ค.', 0),
    ];
    // data = [];

    _tooltip = TooltipBehavior(enable: true);

    _selectionBehavior = SelectionBehavior(
        // Enables the selection
        enable: true);
    super.initState();

    final DateFormat formatter = DateFormat('MMMM');
    final String formattedDateNew = formatter.format(_currentDate);
    DateTime.now();
    setState(() {
      showMonthDate = DateTime(DateTime.now().year, 1, 1);
      showMonthDateTo = _currentDate;
      showMonth = formatter.format(showMonthDate);
      showMonthTo = formattedDateNew;

      selectStartMonth = showMonthDate.month;
      selectEndMonth = showMonthDateTo.month;

      // checkboxLeaveType = [1, 2, 3, 4, 5, 6, 7, 8];
      // checkboxLeaveType = [
      //   {'leaveTypeName': 'ลาพักร้อน'},
      //   {'leaveTypeName': 'ลาป่วย'},
      //   {'leaveTypeName': 'ลากิจ'},
      //   {'leaveTypeName': 'ลาคลอด'},
      //   {'leaveTypeName': 'ลาบวช'},
      //   {'leaveTypeName': 'ลากิจธุรอันจำเป็น'},
      //   {'leaveTypeName': 'ลาทำหมัน'},
      //   {'leaveTypeName': 'ลาเรียกทหารพลกองเกิน'},
      //   {'leaveTypeName': 'พักงาน'},
      //   {'leaveTypeName': 'ลาไปรับค่าจ้าง'},
      //   {'leaveTypeName': 'ลาอื่นๆ'},
      // ];

      checkboxLeaveType = widget.listLeaveType;
      checkvalue = List<bool>.filled(checkboxLeaveType.length, false);
    });
    print(
        "checkboxLeaveType init showMonth : ${DateTime(DateTime.now().year, 1, 1)}");
    print("checkboxLeaveType init showMonthTo : ${showMonthTo}");

    print("overview checkboxLeaveType : $checkboxLeaveType}");
    print("overview checkvalue : ${checkvalue}");

    // Fetch leave history api
    var params = {
      "leaveTypeIds": [],
      "startMonth": selectStartMonth,
      "endMonth": selectEndMonth
    };
    fetchLeaveHistoryApiCubit(params);

    Future.delayed(const Duration(seconds: 1), () {
      // Select leave type.
      LeaveHistoryModel leaveHistory = BlocProvider.of<LeaveHistoryCubit>(
              NavigationService.navigatorKey.currentContext!,
              listen: false)
          .leaveHistory;

      LeaveHistoryModel item = leaveHistory;
      LeaveHistoryModelItem? itemHistory = item.item;
      List<ItemElement>? itemsHistory = itemHistory!.items;
      itemsHistoryData = itemsHistory;

      for (var element in itemsHistory!) {
        setState(() {
          // add data to chart
          data!.add(_ChartData(
              element.monthName.toString(), element.leaveCount!.toDouble()));

          // heightCharBox += 40;
        });
      }

      printLoggerDev("leaveHistory init itemsHistory : ${itemsHistory}");
      printLoggerDev(
          "leaveHistory init itemsHistoryData : ${itemsHistoryData}");

      printLoggerDev("leaveHistory heightCharBox : ${heightCharBox}");
    });

    print("checkboxLeaveType : ${checkboxLeaveType}");
    print("checkboxLeaveType init : ${checkboxLeaveType.length}");
  }

  // Checkbox element
  Widget _element(String leaveTypeName, int index, leaveTypeId) {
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
                // printLoggerDev("checkSelected checkVal : ${checkVal}");
                // if (checkSelected.contains(leaveTypeId)) {
                //   printLoggerDev("checkSelected .... ");
                // } else {
                //   printLoggerDev("Not checkSelected  ");
                // }
              },
            );
          },
        ),
        Flexible(
            child: Text(
          leaveTypeName,
          style: TextStyle(fontSize: 12.0),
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
        Text(txt,
            style: TextStyle(
                color: colorText, fontSize: 12.0, fontFamily: 'Prompt'))
      ],
    );
  }

  Widget _boxLeaveDetailWidget(LeaveHistoryMonthItem item) {
    DateTime? _startDate = item.startDate;
    DateTime? _endDate = item.endDate;
    DateTime? _createDate = item.createDate;
    final DateFormat formatter = DateFormat('dd/MM/yyyy');
    final DateFormat formatterTime = DateFormat('HH:mm:ss');

    // final String formattedDateNew = formatter.format(_startDate!);

    var startDate = formatter.format(_startDate!);
    var endDate = formatter.format(_endDate!);
    var createDate = formatter.format(_createDate!);
    var createDateTime = formatterTime.format(_createDate);
    var leaveTypeName = item.leaveTypeName.toString();
    var subject = item.subject.toString();
    var remark = item.remark.toString();

    var status = mapStatusApprove(item.status ?? 0);
    printLoggerDev("status mapStatusApprove : $status");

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
      // margin: EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffDCE6F7)),
        borderRadius: BorderRadius.all(Radius.circular(5.0)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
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
                    _dateWidget(createDate, Colors.black, Colors.black),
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
                Flexible(
                  child: Container(
                    width: 250.0,
                    child: Text(
                      softWrap: true,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      remark,
                      // "remarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremarkremark",
                      style: TextStyle(fontSize: 10.0),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  // Dialog widget
  Widget dialogWidget() {
    return Container(
      color: Colors.black.withOpacity(.5),
      height: double.infinity,
      child: Center(
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: 5),
          height: 500,
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(30)),
          child: Column(
            children: [
              // Button close dialog
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        isDialog = false;
                        dialogBox = SizedBox();
                      });
                      // Navigator.pop(context);
                    },
                    icon: Icon(Icons.close),
                  ),
                ],
              ),

              // List view data detail
              Expanded(
                child: BlocBuilder<LeaveHistoryMonthListCubit,
                    LeaveHistoryMonthListState>(
                  builder: (context, state) {
                    if (state is LeaveHistoryMonthListLoading) {
                      return Center(
                        child: loadingIndicator(),
                      );
                    }
                    if (state is LeaveHistoryMonthListLoaded) {
                      List<LeaveHistoryMonthItem> items = state.item;

                      return ListView.builder(
                          padding: const EdgeInsets.all(4),
                          itemCount: items.length,
                          itemBuilder: (BuildContext context, int index) {
                            LeaveHistoryMonthItem item = items[index];
                            return Container(
                              height: 180,
                              padding: EdgeInsets.symmetric(
                                  vertical: 2, horizontal: 10),
                              child: _boxLeaveDetailWidget(item),
                            );
                          });
                    }
                    return Center(
                      child: Text(context.t.dataNotFound),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Calendar
  Widget _boxCalendarWidget(text, isFirst) {
    return InkWell(
      onTap: () {
        // show month
        showMonthPicker(
          context: context,
          initialDate: isFirst ? _initialDate : _initialDateTo,
          firstDate:
              isFirst ? DateTime(DateTime.now().year - 4, 1) : _initialDate,
          lastDate: isFirst ? _lastDate : _lastDateTo,
          headerColor: mainColor,
          selectedMonthBackgroundColor: mainColor,
          unselectedMonthTextColor: mainColor,
          confirmWidget: Text(
            'ยืนยัน',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),
          cancelWidget: Text(
            'ยกเลิก',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),
        ).then((date) {
          if (date != null) {
            print("selectedDate : $date");
            print("selectedDate date : ${date.runtimeType}");
            final DateFormat formatter = DateFormat('MMMM');
            final String formattedDateNew = formatter.format(date);
            setState(() {
              if (isFirst) {
                showMonth = formattedDateNew;
                showMonthDate = date;
                _initialDate = date;
                selectStartMonth = date.month;
              } else {
                showMonthTo = formattedDateNew;
                showMonthDateTo = date;
                _initialDateTo = date;
                _lastDate = date;
                print("selectedDate date showMonthTo : ${showMonthTo}");
                selectEndMonth = date.month;
              }
              // selectedDate = date;
              // displayDate = "${date.month}/${date.year}";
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
            child: Text(context.t.month),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _boxCalendarWidget(showMonth, true),
              Text(context.t.to),
              _boxCalendarWidget(showMonthTo, false),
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
      height: double.infinity,
      // width: 400,
      child: Center(
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: 10),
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
                _duringMonthWidget(),
                const SizedBox(height: 15),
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

                // Status
                Container(
                  height: MediaQuery.of(context).size.height / 3,
                  child: GridView.count(
                    // Create a grid with 2 columns. If you change the scrollDirection to
                    // horizontal, this produces 2 rows.
                    crossAxisCount: 2,
                    childAspectRatio: 4,
                    // Generate 100 widgets that display their index in the List.
                    children: List.generate(checkboxLeaveType.length, (index) {
                      var leaveTypeName =
                          checkboxLeaveType[index]['leaveTypeName'];
                      int leaveTypeId = checkboxLeaveType[index]['leaveTypeId'];
                      // print('checkboxLeaveType index: ${index}');
                      // print('checkboxLeaveType leaveTypeId: ${leaveTypeId}');
                      // print(
                      //     ' checkboxLeaveType: ${checkboxLeaveType.length}');

                      return _element(leaveTypeName, index, leaveTypeId);
                    }),
                  ),
                ),

                // Button
                Container(
                  // padding: EdgeInsets.symmetric(horizontal: 20),
                  margin: EdgeInsets.only(bottom: 10),
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      var params = {
                        "leaveTypeIds": checkSelected,
                        "startMonth": selectStartMonth,
                        "endMonth": selectEndMonth
                      };
                      print('Filter checkvalue : ${checkvalue}');
                      print('Filter params overview: ${params}');

                      fetchLeaveHistoryApiCubit(params);
                      setState(() {
                        isFilter = false;
                        clickBar = true;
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
    );
  }

  Widget progressAnnualLeave(
      {required vacationActual, required vacationTotal}) {
    double percent = vacationActual / 10;
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // label
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(context.t.annualleave, style: TextStyle(fontSize: 14)),
              Text('$vacationActual/$vacationTotal',
                  style: TextStyle(fontSize: 10)),
            ],
          ),
        ),
        // Progress load
        Container(
          width: double.infinity,
          child: LinearPercentIndicator(
            // width: double.infinity,
            animation: false,
            lineHeight: 15.0,
            animationDuration: 2500,
            percent: percent,
            // center: Text("80.0%"),
            linearStrokeCap: LinearStrokeCap.roundAll,
            progressColor: Color(0xff394CFB),
            barRadius: Radius.circular(10),
          ),
        )
      ],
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
          context.t.leaveOnline,
          style: TextStyle(fontSize: 14.0),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      body: Stack(children: [
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              // Progress
              BlocBuilder<LeaveHistoryCubit, LeaveHistoryState>(
                builder: (context, state) {
                  if (state is LeaveHistoryLoaded) {
                    LeaveHistoryModel item = state.item;
                    LeaveHistoryModelItem? itemHistory = item.item;
                    int? vacationActual = itemHistory!.vacationActual;
                    int? vacationTotal = itemHistory.vacationTotal;
                    return progressAnnualLeave(
                        vacationActual: vacationActual,
                        vacationTotal: vacationTotal);
                  }
                  return progressAnnualLeave(
                      vacationActual: 5, vacationTotal: 1);
                },
              ),

              // Graph
              // Header
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(context.t.leaveOverview),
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
                    ),
                  ],
                ),
              ),
              Flexible(
                child: BlocBuilder<LeaveHistoryCubit, LeaveHistoryState>(
                  builder: (context, state) {
                    data = [];
                    // heightCharBox = 0;
                    if (state is LeaveHistoryLoaded) {
                      LeaveHistoryModel itemHistoryModel = state.item;
                      LeaveHistoryModelItem? itemHistoryItem =
                          itemHistoryModel.item;

                      List<ItemElement>? itemElement = itemHistoryItem!.items;
                      itemsHistoryData = itemElement;

                      double heightBox = 0.0;
                      for (var element in itemElement!) {
                        heightBox += 70;
                      }
                      heightCharBox = heightBox;
                      for (var element in itemElement!) {
                        var monthName = element.monthName.toString();
                        double leaveCount = element.leaveCount!.toDouble();

                        printLoggerDev("monthName : ${monthName}");

                        data!.add(_ChartData(monthName, leaveCount));
                      }

                      // double heightBox = 0.0;
                      // for (var i = 0; i < 6; i++) {
                      //   // 2
                      //   // heightCharBox = 140;
                      //   // 4
                      //   // heightCharBox = 280;
                      //   // 6
                      //   // heightCharBox = 320;
                      //   heightBox += 70;
                      // }
                      // heightCharBox = heightBox;
                      // for (var i = 0; i < 6; i++) {
                      //   data!.add(_ChartData("month $i", i.toDouble()));
                      // }

                      printLoggerDev("monthName data : ${data}");

                      //   heightCharBox += 40;
                      return Container(
                        height: heightCharBox,
                        child: SfCartesianChart(
                            // margin: EdgeInsets.all(8),
                            primaryXAxis: CategoryAxis(),
                            primaryYAxis: NumericAxis(
                                minimum: 0, maximum: 31, interval: 10),
                            // tooltipBehavior: _tooltip,
                            // title: ChartTitle(),
                            // onAxisLabelTapped: (args) {
                            //   print("args : $args");
                            // },
                            // onSelectionChanged: (SelectionArgs args) {
                            //   args.selectedColor = Colors.red;
                            //   args.unselectedColor = Colors.lightGreen;
                            //   print("onSelectionChanged args : $args");
                            // },
                            series: <ChartSeries<_ChartData, String>>[
                              BarSeries<_ChartData, String>(
                                  dataSource: data!,
                                  xValueMapper: (_ChartData data, _) => data.x,
                                  yValueMapper: (_ChartData data, _) => data.y,
                                  dataLabelSettings:
                                      DataLabelSettings(isVisible: true),
                                  // name: 'Gold',
                                  // yAxisName: '2',
                                  // xAxisName: '3',
                                  // legendItemText: 'xxx',
                                  // dataLabelMapper: () {},
                                  color: Color.fromRGBO(8, 142, 255, 1),
                                  spacing: 2,
                                  // width: 10.0,
                                  // onPointDoubleTap:

                                  selectionBehavior: _selectionBehavior,
                                  onPointTap:
                                      (ChartPointDetails details) async {
                                    print("onPointTap **** Selected");

                                    print(
                                        "onPointTap dataPoints : ${details.pointIndex}");
                                    print(
                                        "onPointTap seriesIndex : ${details.seriesIndex}");

                                    int pointIndex = details.pointIndex ?? 0;
                                    print(
                                        "onPointTap get data : ${itemsHistoryData![pointIndex]}");

                                    ItemElement item =
                                        itemsHistoryData![pointIndex];
                                    String month = item.monthId.toString();

                                    List leaveTypeIds = [];
                                    printLoggerDev(
                                        "fetchLeaveHistoryMonthListApiCubit checkboxLeaveType checkSelected : ${checkSelected}");

                                    // ถ้าเริ่มต้นจะส่ง leave type Ids ไปทั้งหมด
                                    if (clickBar == false) {
                                      for (var element in checkboxLeaveType) {
                                        printLoggerDev(
                                            "fetchLeaveHistoryMonthListApiCubit checkboxLeaveType element : ${element['leaveTypeId']} ${element}");
                                        leaveTypeIds
                                            .add(element['leaveTypeId']);
                                      }

                                      setState(() {
                                        // clickBar = true;
                                      });
                                    } else {
                                      // ถ้ามีการ Click bar จะใน leave type ใน filter

                                      if (checkSelected.isNotEmpty) {
                                        leaveTypeIds = checkSelected;
                                      } else {
                                        for (var element in checkboxLeaveType) {
                                          printLoggerDev(
                                              "fetchLeaveHistoryMonthListApiCubit checkboxLeaveType element : ${element['leaveTypeId']} ${element}");
                                          leaveTypeIds
                                              .add(element['leaveTypeId']);
                                        }
                                      }
                                    }

                                    printLoggerDev(
                                        "fetchLeaveHistoryMonthListApiCubit params leaveTypeIds : ${leaveTypeIds}");

                                    // Filter detail
                                    fetchLeaveHistoryMonthListApiCubit(
                                        month, leaveTypeIds);

                                    print("isDialog **** $isDialog");

                                    setState(() {
                                      isDialog = !isDialog;
                                      if (isDialog == true) {
                                        dialogBox = dialogWidget();
                                      } else {
                                        dialogBox = SizedBox();
                                      }
                                    });
                                    print("isDialog clicked **** $isDialog");
                                  }),
                            ]),
                      );
                    }
                    return Center(
                      child: Text(context.t.dataNotFound),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        // dialog bar
        dialogBox,

        // Filter widget
        isFilter ? filterWidget() : SizedBox()
      ]),
    );
  }
}
