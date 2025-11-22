import 'package:date_picker_plus/date_picker_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:hi_tech_app/models/attendance_summary_model.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../cubit/attendance_summary/attendance_summary_cubit.dart';
import '../../gen/strings.g.dart';
import '../../service_locator.dart';
import '../../services/tools/fetch_api_cubit.dart';
import '../base_screen.dart';
import '../header/header_large.dart';
import '../widget/iconButtonBack.dart';
import '../widget/profile_widget.dart';
import 'dart:io' show Platform;

class AttendanceSummaryScreen extends StatefulWidget {
  const AttendanceSummaryScreen({super.key});

  @override
  State<AttendanceSummaryScreen> createState() =>
      _AttendanceSummaryScreenState();
}

class _AttendanceSummaryScreenState extends State<AttendanceSummaryScreen> {
  /// Which holds the selected date
  /// Defaults to today's date.
  DateTime? selectedDate;

  String displayMonth = "";

  String showMonth = '';
  String showMonthTo = '';

  DateTime _currentDate = DateTime.now();
  DateTime showMonthDate = DateTime.now();
  DateTime showMonthDateTo = DateTime.now();

  DateTime _initialDate = DateTime.now();
  DateTime _initialDateTo = DateTime(DateTime.now().year, 12);

  DateTime _lastDate = DateTime.now();
  DateTime _lastDateTo = DateTime(DateTime.now().year, 12);

  String selectedMonth = '';
  String selectedYear = '';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      displayMonth = "${DateTime.now().month}/${DateTime.now().year}";
      selectedDate = _initialDate;
      selectedMonth = DateTime.now().month.toString();
      selectedYear = DateTime.now().year.toString();
    });
    print('Current DateTime.now() init : ${DateTime.now()}');
    print('Current displayMonth init : $displayMonth');

    // Fetch api cubit
    fetchAttendanceSummaryApiCubit(
        selectedMonth: selectedMonth, selectedYear: selectedYear);
  }

  Widget _boxCalendarWidget(text) {
    return Container(
      width: 120.0,
      padding: EdgeInsets.all(6.0),
      decoration: BoxDecoration(
        border: Border.all(color: mainColor),
        borderRadius: BorderRadius.all(Radius.circular(10.0)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(color: mainColor),
          ),
          Icon(FontAwesomeIcons.calendar, color: mainColor)
        ],
      ),
    );
  }

  Widget _headerTitleWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(context.t.workingDetail),
        InkWell(
          child: _boxCalendarWidget(displayMonth),
          onTap: () async {
            print('DateTime.now().year : ${DateTime.now().year}');

            showMonthPicker(
              context: context,
              initialDate: _initialDate,
              firstDate: DateTime(DateTime.now().year - 4, 1),
              lastDate: _lastDate,
              headerColor: mainColor,
              selectedMonthBackgroundColor: mainColor,
              unselectedMonthTextColor: mainColor,
              confirmWidget: Text(
                context.t.confirm,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: mainColor,
                ),
              ),
              cancelWidget: Text(
                context.t.cancel,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: mainColor,
                ),
              ),
            ).then((date) {
              if (date != null) {
                print("selectedMonth : $date");
                print("selectedMonth date : ${date.runtimeType}");

                setState(() {
                  selectedDate = date;
                  displayMonth = "${date.month}/${date.year}";

                  selectedMonth = date.month.toString();
                  selectedYear = date.year.toString();
                  _initialDate = date;
                });

                // Fetch api attendance summary
                fetchAttendanceSummaryApiCubit(
                    selectedMonth: selectedMonth, selectedYear: selectedYear);
              }
            });
          },
        )
      ],
    );
  }

  Widget _circularPercent(percentage) {
    double percent = (percentage / 100);
    return CircularPercentIndicator(
      radius: 80.0,
      lineWidth: 16.0,
      animation: true,
      percent: percent,
      center: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "${percentage.toStringAsFixed(2)}%",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0),
          ),
          SizedBox(height: 10.0),
          Text(
            NavigationService.navigatorKey.currentContext!.t.attendance,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 10.0,
                color: Color(0xff979797)),
          ),
        ],
      ),
      circularStrokeCap: CircularStrokeCap.round,
      progressColor: mainColor,
      backgroundColor: Color(0xFFB8C7CB).withOpacity(.5),
    );
  }

  Widget _iconActualWidget(text, total, AssetImage iconImage) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Container(
        width: 120,
        height: Platform.isAndroid ? 120 : 130,
        padding: Platform.isAndroid
            ? EdgeInsets.symmetric(horizontal: 10, vertical: 10)
            : EdgeInsets.all(22.0),
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffC4DCFF)),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.only(bottom: 10),
              child: Image(
                // image: AssetImage(
                //     'assets/icons/attendance_summary/actual_absent_day.png'),
                image: iconImage,
                width: 24.0,
                height: 24.0,
                color: null,
                fit: BoxFit.scaleDown,
                alignment: Alignment.center,
              ),
            ),
            Text(total,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.0)),
            Flexible(
              child: Text(
                text,
                style: TextStyle(fontSize: 10.0, color: Color(0xff686F7C)),
              ),
            )
            // FittedBox(
            //   fit: BoxFit.contain,
            //   child: Text(
            //     text,
            //     style: TextStyle(fontSize: 12.0, color: Color(0xff686F7C)),
            //   ),
            // )
          ],
        ),
      ),
    );
  }

  Widget _actualRowWidget(
      String actualAbsent, String actualLeave, String actualLate) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Flexible(
          child: _iconActualWidget(
            NavigationService.navigatorKey.currentContext!.t.actualAbsentDay,
            actualAbsent,
            const AssetImage(
                'assets/icons/attendance_summary/actual_absent_day.png'),
          ),
        ),
        Flexible(
          child: _iconActualWidget(
            NavigationService.navigatorKey.currentContext!.t.actualLeaveDay,
            actualLeave,
            const AssetImage(
                'assets/icons/attendance_summary/actual_leave_day.png'),
          ),
        ),
        Flexible(
          child: _iconActualWidget(
            NavigationService.navigatorKey.currentContext!.t.actualLateDay,
            actualLate,
            const AssetImage(
                'assets/icons/attendance_summary/actual_late_day.png'),
          ),
        ),
      ],
    );
  }

  Widget _actualRowWidgetOri(
      String actualAbsent, String actualLeave, String actualLate) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Flexible(
          flex: 1,
          child: _iconActualWidget(
            NavigationService.navigatorKey.currentContext!.t.actualAbsentDay,
            actualAbsent,
            const AssetImage(
                'assets/icons/attendance_summary/actual_absent_day.png'),
          ),
        ),
        Flexible(
          flex: 1,
          child: _iconActualWidget(
            NavigationService.navigatorKey.currentContext!.t.actualLeaveDay,
            actualLeave,
            const AssetImage(
                'assets/icons/attendance_summary/actual_leave_day.png'),
          ),
        ),
        Flexible(
          flex: 1,
          child: _iconActualWidget(
            NavigationService.navigatorKey.currentContext!.t.actualLateDay,
            actualLate,
            const AssetImage(
                'assets/icons/attendance_summary/actual_late_day.png'),
          ),
        ),
      ],
    );
  }

  Widget _iconTotalActualWidget(text, total, AssetImage iconImage) {
    return Padding(
      padding: const EdgeInsets.all(2.0),
      child: Container(
        padding: Platform.isAndroid
            ? EdgeInsets.all(10.0)
            : EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 10,
              ),
        width: Platform.isAndroid ? 160 : 180,
        height: Platform.isAndroid ? 160 : 180,
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffC4DCFF)),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.only(bottom: 5),
              child: Image(
                image: iconImage,
                width: Platform.isAndroid ? 40.0 : 60.0,
                height: Platform.isAndroid ? 40.0 : 60.0,
                color: null,
                fit: BoxFit.scaleDown,
                alignment: Alignment.center,
              ),
            ),
            Platform.isAndroid
                ? Container(
                    margin: EdgeInsets.only(top: 2.0),
                  )
                : Container(
                    margin: EdgeInsets.only(top: 10.0),
                  ),
            Text(total,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.0)),
            Platform.isAndroid
                ? Container(
                    margin: EdgeInsets.only(bottom: 2.0),
                  )
                : Container(
                    margin: EdgeInsets.only(bottom: 10.0),
                  ),
            Flexible(
              child: Text(
                text,
                style: TextStyle(fontSize: 14.0, color: Color(0xff686F7C)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _totalActualWidget(String totalWorkingDay, String actualWorkingDay) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Flexible(
          child: _iconTotalActualWidget(
            NavigationService.navigatorKey.currentContext!.t.totalWorkingDay,
            totalWorkingDay,
            const AssetImage(
                'assets/icons/attendance_summary/total_working_day.png'),
          ),
        ),
        Flexible(
          child: _iconTotalActualWidget(
            NavigationService.navigatorKey.currentContext!.t.actualWorkingDay,
            actualWorkingDay,
            const AssetImage(
                'assets/icons/attendance_summary/actual_working_day.png'),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      appBarWidget: AppBar(
        leading: iconButtonBack(context),
        title: Text(
          context.t.attendanceSummary,
          style: TextStyle(fontSize: 16.0),
        ),
        centerTitle: true,
        // actions: [],
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      child: Stack(
        children: [
          headerLarge(context),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              margin: EdgeInsets.only(
                top: Platform.isAndroid ? 80 : 100,
              ),
              width: double.infinity,
              height: Platform.isAndroid ? 550.0 : 580.0,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  width: 1.0,
                  color: mainColor,
                ),
                borderRadius: BorderRadius.all(Radius.circular(14)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  // crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _headerTitleWidget(),
                    const SizedBox(height: 40),
                    BlocBuilder<AttendanceSummaryCubit, AttendanceSummaryState>(
                      builder: (context, state) {
                        if (state is AttendanceSummaryLoaded) {
                          Map item = state.item;
                          AttendanceSummaryModel dataItem = item['item'];
                          double percentage = dataItem.percentage;

                          return _circularPercent(percentage);
                        }
                        return _circularPercent(0.0);
                      },
                    ),
                    const SizedBox(height: 20),
                    BlocBuilder<AttendanceSummaryCubit, AttendanceSummaryState>(
                      builder: (context, state) {
                        if (state is AttendanceSummaryLoaded) {
                          Map item = state.item;
                          AttendanceSummaryModel dataItem = item['item'];
                          String actualAbsent = dataItem.actualAbsent;
                          String actualLeave = dataItem.actualLeave;
                          String actualLate = dataItem.actualLate;
                          return _actualRowWidget(
                              actualAbsent, actualLeave, actualLate);
                        }
                        return _actualRowWidget("0", "0", "0");
                      },
                    ),
                    // const SizedBox(height: 2),
                    BlocBuilder<AttendanceSummaryCubit, AttendanceSummaryState>(
                      builder: (context, state) {
                        if (state is AttendanceSummaryLoaded) {
                          Map item = state.item;
                          AttendanceSummaryModel dataItem = item['item'];
                          String totalWorkingDay = dataItem.totalWorkingDay;
                          String actualWorkingDay = dataItem.actualWorkingDay;
                          return Flexible(
                            child: _totalActualWidget(
                                totalWorkingDay, actualWorkingDay),
                          );
                        }
                        return Flexible(
                          child: _totalActualWidget("0", "0"),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
