import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hi_tech_app/cubit/attendance_history/attendance_history_cubit.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../common/constants/colors.dart';
import '../../gen/strings.g.dart';
import '../../models/attendance_history_model.dart';
import '../../service_locator.dart';
import '../../services/tools/fetch_api_cubit.dart';
import '../widget/iconButtonBack.dart';

class TimeAttendanceScreen extends StatefulWidget {
  const TimeAttendanceScreen({super.key});

  @override
  State<TimeAttendanceScreen> createState() => _TimeAttendanceScreenState();
}

class _TimeAttendanceScreenState extends State<TimeAttendanceScreen> {
  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  DateTime? selectedDate;
  DateTime? selectedDateTo;

  String displayDate = "";
  String displayDateTo = "";

  DateTime _initialDate = DateTime(DateTime.now().year, 1);
  DateTime _initialDateTo = DateTime(DateTime.now().year, 12);

  DateTime _lastDate = DateTime(DateTime.now().year, 12);
  DateTime _lastDateTo = DateTime(DateTime.now().year, 12);

  String startYear = "";
  String endYear = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      displayDate = "1/${(DateTime.now().year)}";
      displayDateTo = "${DateTime.now().month}/${DateTime.now().year}";
    });

    // 2023-12-21T09:33:35.306Z
    // 2023-12-21T09:33:35.306Z

    // Fetch api.
    // fetchAttendanceHistoryApiCubit(
    //   "2022-01-21T09:33:35.306Z",
    //   "2023-12-21T09:33:35.306Z",
    // );

    //  final DateFormat formatter = DateFormat('dd/MM/yyyy');
    // final String startDate = formatter.format(date!);

    final DateFormat formatter = DateFormat('yyyy-MM-ddTHH:mm:ss.SS');

    setState(() {
      startYear = formatter.format(_initialDate);
      endYear = formatter.format(_initialDateTo);
      print("start year : ${startYear} , _initialDate : $_initialDate");
      print("end year : ${endYear}");
    });

    fetchAttendanceHistoryApiCubit(
      startYear,
      endYear,
    );
  }

  _onRefresh() async {
    print("_onRefresh : _onRefresh");

    // Fetch api
    fetchAttendanceHistoryApiCubit(startYear, endYear);

    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use loadFailed(),if no data return,use LoadNodata()
    if (mounted) setState(() {});
    _refreshController.refreshCompleted();
    _refreshController.loadComplete();
  }

  Widget _boxCalendarWidget(text, isFirst) {
    return Flexible(
      child: InkWell(
        onTap: () {
          print('_boxCalendarWidget isFirst $isFirst : ${DateTime.now().year}');
          DateTime _firstDate = DateTime(DateTime.now().year, 1);
          print('_firstDate : ${_firstDate}');
          print('_firstDate isFirst : ${isFirst}');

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

              final DateFormat formatter = DateFormat('yyyy-MM-ddTHH:mm:ss.SS');
              setState(() {
                if (isFirst) {
                  displayDate = "${date.month}/${date.year}";
                  selectedDate = date;
                  _initialDate = date;

                  startYear = formatter.format(date);
                  endYear = formatter.format(_initialDateTo);
                  // Fetch api
                  fetchAttendanceHistoryApiCubit(startYear, endYear);
                } else {
                  displayDateTo = "${date.month}/${date.year}";
                  selectedDateTo = date;
                  _initialDateTo = date;
                  _lastDate = date;

                  startYear = formatter.format(_initialDate);
                  endYear = formatter.format(date);
                  // Fetch api
                  fetchAttendanceHistoryApiCubit(startYear, endYear);
                }
              });
            }
          });
        },
        child: Container(
          width: 150.0,
          padding: EdgeInsets.all(10.0),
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
          Text(context.t.monthPeriod),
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

  Widget _detailTimeAttendanceWidget(
      txt_month, txt_working, txt_actual, txt_percent) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xffB9D5FF)),
            borderRadius: BorderRadius.all(Radius.circular(5.0)),
          ),
          // height: 60,
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // title month
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      txt_month,
                      style: TextStyle(fontSize: 14),
                    ),
                    Text(
                      '${NavigationService.navigatorKey.currentContext!.t.working} $txt_working ${NavigationService.navigatorKey.currentContext!.t.day}',
                      style: TextStyle(fontSize: 12, color: mainColor),
                    ),
                    Text(
                      '${NavigationService.navigatorKey.currentContext!.t.actual} $txt_actual ${NavigationService.navigatorKey.currentContext!.t.day} ',
                      style: TextStyle(fontSize: 12, color: Color(0xff989898)),
                    ),
                    // Row(
                    //   children: [
                    //     Text(
                    //       '${NavigationService.navigatorKey.currentContext!.t.working} $txt_working ${NavigationService.navigatorKey.currentContext!.t.day}',
                    //       style: TextStyle(fontSize: 8, color: mainColor),
                    //     ),
                    //     SizedBox(width: 20),
                    //     Text(
                    //       '${NavigationService.navigatorKey.currentContext!.t.actual} $txt_actual ${NavigationService.navigatorKey.currentContext!.t.day} ',
                    //       style:
                    //           TextStyle(fontSize: 8, color: Color(0xff989898)),
                    //     ),
                    //   ],
                    // )
                  ],
                ),

                // percent tag.
                Flexible(
                  flex: 1,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        '$txt_percent',
                        style: TextStyle(fontSize: 12.0),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )),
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
          context.t.timeAttendance,
          style: TextStyle(fontSize: 16.0),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _duringMonthWidget(),
            Expanded(
              child: Container(
                child:
                    BlocBuilder<AttendanceHistoryCubit, AttendanceHistoryState>(
                  builder: (context, state) {
                    if (state is AttendanceHistoryLoading) {
                      return Center(
                        child: Text(context.t.loadingData),
                      );
                    }
                    if (state is AttendanceHistoryLoaded) {
                      AttendanceHistoryModel items = state.items;
                      List<AttendanceHistoryModelItem>? itemList = items.items;
                      return SmartRefresher(
                        enablePullDown: true,
                        enablePullUp: false,
                        controller: _refreshController,
                        onRefresh: _onRefresh,
                        child: ListView.builder(
                            padding: const EdgeInsets.all(8),
                            itemCount: itemList!.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              AttendanceHistoryModelItem item = itemList[index];
                              var year_txt = item.year;
                              List<ItemItem>? data_items = item.items;

                              return Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 10),
                                    Text(year_txt.toString()),
                                    for (ItemItem i in data_items!)
                                      _detailTimeAttendanceWidget(
                                          '${i.monthName}',
                                          '${i.workingDay}',
                                          '${i.actualDay}',
                                          '${i.percentage}%'),
                                  ]);
                            }),
                      );
                    }
                    return Center(
                      child: Text(context.t.dataNotFound),
                    );
                  },
                ),
              ),
              // child: Container(
              //   child: ListView.builder(
              //       padding: const EdgeInsets.all(8),
              //       itemCount: 4,
              //       itemBuilder: (BuildContext context, int index) {
              //         return Column(
              //             mainAxisAlignment: MainAxisAlignment.start,
              //             crossAxisAlignment: CrossAxisAlignment.start,
              //             children: [
              //               SizedBox(height: 10),
              //               Text('2020'),
              //               _detailTimeAttendanceWidget(
              //                   'กรกฎาคม', '21', '22', '98.0%'),
              //               _detailTimeAttendanceWidget(
              //                   'มิถุนายน', '21', '22', '98.0%'),
              //               _detailTimeAttendanceWidget(
              //                   'มกราคม', '21', '22', '98.0%'),
              //             ]);
              //       }),
              // ),
            )
          ],
        ),
      ),
    );
  }
}
