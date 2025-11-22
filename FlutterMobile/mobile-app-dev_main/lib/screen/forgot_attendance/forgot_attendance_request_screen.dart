import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../common/constants/colors.dart';
import '../../common/helper/formatter_date_helper.dart';
import '../../common/helper/general_helper.dart';
import '../../gen/strings.g.dart';
import '../widget/iconButtonBack.dart';

class ForgotAttendanceRequestScreen extends StatefulWidget {
  ForgotAttendanceRequestScreen({super.key});

  @override
  State<ForgotAttendanceRequestScreen> createState() =>
      _ForgotAttendanceRequestScreenState();
}

class _ForgotAttendanceRequestScreenState
    extends State<ForgotAttendanceRequestScreen> {
  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  final TextEditingController textarea = TextEditingController();

  final TextEditingController textareaWorkDetailController =
      TextEditingController();

  TextEditingController timeInWorkController = TextEditingController();
  TextEditingController timeOutWorkController = TextEditingController();

  // modal create work detail
  bool isCreateWorkDetail = false;

  // Floating action button show
  bool floatingActionButtonShow = true;

  List<Map> itemsTimeHour = [
    {'timeNumber': '00'},
    {'timeNumber': '01'},
    {'timeNumber': '02'},
    {'timeNumber': '03'},
    {'timeNumber': '04'},
    {'timeNumber': '05'},
    {'timeNumber': '06'},
    {'timeNumber': '07'},
    {'timeNumber': '08'},
    {'timeNumber': '09'},
    {'timeNumber': '10'},
    {'timeNumber': '11'},
    {'timeNumber': '12'},
    {'timeNumber': '13'},
    {'timeNumber': '14'},
    {'timeNumber': '15'},
    {'timeNumber': '16'},
    {'timeNumber': '17'},
    {'timeNumber': '18'},
    {'timeNumber': '19'},
    {'timeNumber': '20'},
    {'timeNumber': '21'},
    {'timeNumber': '22'},
    {'timeNumber': '23'},
  ];

  // End Time Minutes
  List<Map> itemsTimeMinutes = [];

  // List dropdown
  List<Map> listDropdownData = [
    {'name': 'เลือกช่วงเวลาการทำงาน'},
    {'name': 'ช่วงเช้า'},
    {'name': 'ช่วงบ่าย'},
  ];

  String? selectedDefault = "เลือกช่วงเวลาการทำงาน";
  String? selectedStartHour = "08";
  String? selectedEndMinute = "00";

  // Work date detail
  DateTime _selectedWorkDateDetailt = DateTime.now();
  DateTime _initialWorkDateDetail = DateTime.now();
  DateTime _firstWorkDateDetail = DateTime(DateTime.now().year - 1);
  DateTime _lastWorkDateDetail = DateTime(DateTime.now().year + 1);

  String _displayWorkDateDetail = "";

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

  Widget _boxItemDetailWidget() {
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

          // printLoggerDev("Leave online detail params: ${jsonEncode(params)}");

          // Navigator.of(context, rootNavigator: false).push(
          //   MaterialPageRoute(
          //     builder: (context) => ApproveDetail(
          //       boxBtnApprove: false,
          //       params: params,
          //     ),
          //   ),
          // );
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Date period
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _dateWidget("23/0/2022", mainColor, Colors.black),
                  SizedBox(width: 10),
                  Row(
                    children: [
                      Icon(FontAwesomeIcons.clock, color: mainColor),
                      SizedBox(width: 5),
                      Text("8.00 - 10.00",
                          style:
                              TextStyle(color: Colors.black, fontSize: 10.0)),
                    ],
                  ),
                  Text("เวลาปกติ",
                      style: TextStyle(color: Colors.black, fontSize: 10.0)),
                ],
              ),

              // Remark
              const SizedBox(height: 10),
              Text(
                context.t.remark,
                style: TextStyle(color: mainColor, fontSize: 10.0),
              ),
              SizedBox(height: 5.0),
              Text(
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                style: TextStyle(fontSize: 10.0),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _boxCalendarWorkDateWidget(text) {
    return InkWell(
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
          initialDate: _initialWorkDateDetail,
          firstDate: _firstWorkDateDetail,
          lastDate: _lastWorkDateDetail,
          // headerColor: mainColor,
          // selectedMonthBackgroundColor: mainColor,
          // unselectedMonthTextColor: mainColor,
        ).then((date) async {
          if (date != null) {
            // For server
            setState(() {
              // Display format date
              _displayWorkDateDetail = formatterddMMyyyyHelper(date);
              _initialWorkDateDetail = date;
              _selectedWorkDateDetailt = _initialWorkDateDetail;

              printLoggerDev(
                  "_selectedWorkDateDetailt : $_selectedWorkDateDetailt");
            });

            // setState(() {
            //   if (isFirst) {
            //     displayDate = formattedDateNew;
            //     selectedDate = date;
            //     // เลือกวัน
            //     // selectedDate = date;
            //     // เปลี่ยนวันที่ _initialDate
            //     _initialDate = date;

            //     // For shift name
            //     startDateShiftName = formatterServerHelper(_initialDate);
            //     endDateShiftName = formatterServerHelper(_initialDateTo);
            //   } else {
            //     displayDateTo = formattedDateNew;
            //     selectedDateTo = date;
            //     // เปลี่ยนวันที่ _initialDateTo
            //     _initialDateTo = date;
            //     // เปลี่ยนวันที่อันแรกให้ไม่เกิน _initialDateTo
            //     _lastDate = date;

            //     // For shift name
            //     startDateShiftName = formatterServerHelper(_initialDate);
            //     endDateShiftName = formatterServerHelper(_initialDateTo);
            //   }
            // });
            // // fetch shift name
            // fetachLeveShiftAgain(
            //     startDate: startDateShiftName, endDate: endDateShiftName);
            // // fech leave permission
            // await fetchLeavePermissionLoad();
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
    );
  }

  TextStyle textStyleWorkDetail = TextStyle(color: mainColor, fontSize: 12.0);

  // Time hour
  Widget _timeWidget(title, flag) {
    String? selectedDefault = "01";
    Function(String?)? onChanged;
    // itemsTimeMinutes
    // List<Map> _itemsTimes = itemsTimeHour;
    if (flag == "StartTimeHour") {
      selectedDefault = selectedStartHour;
      onChanged = (String? value) async {
        setState(() {
          selectedStartHour = value;
          printLoggerDev("selectedStartHour flag > $flag : $selectedStartHour");
        });
        // // fetch shift name
        // await fetachLeveShiftAgain(
        //     startDate: startDateShiftName, endDate: endDateShiftName);
        // // agian fetch leave permission.
        // await fetchLeavePermissionLoad();
      };
    }

    bool selectedOptionBool = false;

    if (flag == "StartTimeHour") {
      selectedOptionBool = true;
    }

    return Flexible(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(color: mainColor, fontSize: 12),
          ),

          // Dropdown
          Center(
            child: SizedBox(
              height: 40.0,
              child: DropdownButtonHideUnderline(
                child: DropdownButton2<String>(
                  isExpanded: true,
                  // barrierDismissible: false,
                  hint: const Row(
                    children: [
                      Icon(
                        Icons.list,
                        size: 16,
                        color: Colors.black,
                      ),
                      SizedBox(
                        width: 4,
                      ),
                      Expanded(
                        child: Text(
                          'Select Time',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  items: itemsTimeHour
                      .map((Map item) => DropdownMenuItem<String>(
                            value: item['timeNumber'],
                            child: Text(
                              item['timeNumber'],
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.black,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  value: selectedDefault,
                  // onChanged: onChanged,
                  onChanged: selectedOptionBool ? onChanged : null,

                  buttonStyleData: ButtonStyleData(
                    height: 30,
                    width: 160,
                    padding: const EdgeInsets.only(left: 14, right: 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Color(0xffDCE6F7),
                      ),
                      // color: Colors.white,
                      color:
                          selectedOptionBool ? Colors.white : Colors.grey[300],
                    ),
                    // elevation: 2,
                  ),
                  iconStyleData: const IconStyleData(
                    icon: Icon(
                      Icons.watch_later_outlined,
                    ),
                    iconSize: 30,
                    iconEnabledColor: mainColor,
                    // iconDisabledColor: Colors.grey,
                  ),
                  dropdownStyleData: DropdownStyleData(
                    maxHeight: 200,
                    width: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white,
                    ),
                    // offset: const Offset(-20, 0),
                    scrollbarTheme: ScrollbarThemeData(
                      radius: const Radius.circular(40),
                      thickness: MaterialStateProperty.all<double>(6),
                      thumbVisibility: MaterialStateProperty.all<bool>(true),
                    ),
                  ),
                  menuItemStyleData: const MenuItemStyleData(
                    height: 40,
                    padding: EdgeInsets.only(left: 14, right: 14),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Time Minute
  Widget _timeMinuteWidget(title, flag) {
    String? selectedDefault = "01";
    Function(String?)? onChanged;

    if (flag == "EndTimeMinute") {
      selectedDefault = selectedEndMinute;
      onChanged = (String? value) async {
        setState(() {
          selectedEndMinute = value;
          printLoggerDev("selectedEndMinute flag > $flag : $selectedEndMinute");
        });
        // // fetch shift name
        // await fetachLeveShiftAgain(
        //     startDate: startDateShiftName, endDate: endDateShiftName);
        // // agian fetch leave permission.
        // await fetchLeavePermissionLoad();
      };
    }

    bool selectedOptionBool = false;
    if (flag == "EndTimeMinute") {
      selectedOptionBool = true;
    }

    return Flexible(
      child: itemsTimeMinutes.isNotEmpty
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(color: mainColor, fontSize: 12),
                ),

                // Dropdown
                Center(
                  child: SizedBox(
                    height: 40.0,
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton2<String>(
                        isExpanded: true,
                        // barrierDismissible: false,
                        hint: const Row(
                          children: [
                            Icon(
                              Icons.list,
                              size: 16,
                              color: Colors.black,
                            ),
                            SizedBox(
                              width: 4,
                            ),
                            Expanded(
                              child: Text(
                                'Select Time',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        items: itemsTimeMinutes
                            .map((Map item) => DropdownMenuItem<String>(
                                  value: item['timeNumber'],
                                  child: Text(
                                    item['timeNumber'],
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.black,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ))
                            .toList(),
                        value: selectedDefault,
                        onChanged: selectedOptionBool ? onChanged : null,
                        // onChanged: null,

                        buttonStyleData: ButtonStyleData(
                          height: 30,
                          width: 160,
                          padding: const EdgeInsets.only(left: 14, right: 14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Color(0xffDCE6F7),
                            ),
                            color: selectedOptionBool
                                ? Colors.white
                                : Colors.grey[300],
                          ),
                          // elevation: 2,
                        ),
                        iconStyleData: const IconStyleData(
                          icon: Icon(
                            Icons.watch_later_outlined,
                          ),
                          iconSize: 30,
                          iconEnabledColor: mainColor,
                          // iconDisabledColor: Colors.grey,
                        ),
                        dropdownStyleData: DropdownStyleData(
                          maxHeight: 200,
                          width: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.white,
                          ),
                          // offset: const Offset(-20, 0),
                          scrollbarTheme: ScrollbarThemeData(
                            radius: const Radius.circular(40),
                            thickness: MaterialStateProperty.all<double>(6),
                            thumbVisibility:
                                MaterialStateProperty.all<bool>(true),
                          ),
                        ),
                        menuItemStyleData: const MenuItemStyleData(
                          height: 40,
                          padding: EdgeInsets.only(left: 14, right: 14),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            )
          : const SizedBox(),
    );
  }

  // Create work detail.
  Widget createWorkDetailWidget() {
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
              padding: const EdgeInsets.all(16.0),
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
                            Text("Work Detail"),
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
                                // * Hide keyboard
                                FocusManager.instance.primaryFocus?.unfocus();

                                // * Area create work detail and floating button
                                Future.delayed(Duration(milliseconds: 800), () {
                                  setState(() {
                                    isCreateWorkDetail = false;
                                    floatingActionButtonShow = true;
                                  });
                                });
                              },
                              icon: Icon(Icons.close),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Work date
                          SizedBox(
                            width: 200.0,
                            height: 100.0,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 6),
                                  child: Text("วันที่ทำงาน",
                                      style: textStyleWorkDetail),
                                ),
                                _boxCalendarWorkDateWidget(
                                    _displayWorkDateDetail),
                              ],
                            ),
                          ),

                          // เวลาเข้างานและเวลาออกงาน
                          SizedBox(
                            height: 70,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Flexible(
                                  child: SizedBox(
                                    // width: 200,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Padding(
                                        //   padding: const EdgeInsets.symmetric(
                                        //       vertical: 6),
                                        //   child: Text("เวลาเข้างาน",
                                        //       style: textStyleWorkDetail),
                                        // ),
                                        // textFormFieldTimeInWorkWidget(),
                                        _timeWidget(
                                            'เวลาเข้างาน', 'StartTimeHour'),
                                        SizedBox(width: 5),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Flexible(
                                  child: SizedBox(
                                    width: 200,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Padding(
                                        //   padding: const EdgeInsets.symmetric(
                                        //       vertical: 6),
                                        //   child: Text(
                                        //     "เวลาออกงาน",
                                        //     style: textStyleWorkDetail,
                                        //   ),
                                        // ),
                                        // textFormFieldTimeOutWorkWidget(),
                                        // * เวลาออกงาน
                                        _timeMinuteWidget(
                                            "เวลาออกงาน", 'EndTimeMinute'),
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),

                          //ช่วงเวลาทำงาน
                          SizedBox(
                            height: 100.0,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 8.0),
                                    child: Text("ช่วงเวลาการทำงาน",
                                        style: textStyleWorkDetail),
                                  ),

                                  /// Dropdown list
                                  SizedBox(
                                    width: double.infinity,
                                    height: 40.0,
                                    child: DropdownButtonHideUnderline(
                                      child: DropdownButton2<String>(
                                        isExpanded: true,
                                        hint: const Row(
                                          children: [
                                            Icon(
                                              Icons.list,
                                              size: 16,
                                              color: Colors.black,
                                            ),
                                            SizedBox(
                                              width: 4,
                                            ),
                                            Expanded(
                                              child: Text(
                                                'Leave Type',
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                  color: mainColor,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                        items: listDropdownData
                                            .map((Map item) =>
                                                DropdownMenuItem<String>(
                                                  value:
                                                      item['name'].toString(),
                                                  child: Text(
                                                    item['name'],
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.black,
                                                    ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ))
                                            .toList(),
                                        value: selectedDefault,
                                        onChanged: (String? value) {
                                          // setState(() {
                                          //   selectedLeaveType = value;
                                          // });

                                          // print(
                                          //     "selectedLeaveType : ${selectedLeaveType} ${selectedLeaveType.runtimeType}");

                                          // // Agian load leave permssion.
                                          // fetchLeavePermissionLoad();
                                        },
                                        buttonStyleData: ButtonStyleData(
                                          height: 30,
                                          width: 160,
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
                                          iconEnabledColor: Color(0xff9D9D9D),
                                          // iconDisabledColor: Colors.grey,
                                        ),
                                        dropdownStyleData: DropdownStyleData(
                                          maxHeight: 200,
                                          width: 160,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            color: Colors.white,
                                          ),
                                          // offset: const Offset(-20, 0),
                                          scrollbarTheme: ScrollbarThemeData(
                                            radius: const Radius.circular(40),
                                            thickness: MaterialStateProperty
                                                .all<double>(6),
                                            thumbVisibility:
                                                MaterialStateProperty.all<bool>(
                                                    true),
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
                                ],
                              ),
                            ),
                          ),

                          // Remark
                          SizedBox(
                            // height: 100.0,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 6),
                                    child: Text(
                                      '${context.t.remark}',
                                      style: textStyleWorkDetail,
                                    ),
                                  ),
                                  TextField(
                                    controller: textareaWorkDetailController,
                                    keyboardType: TextInputType.multiline,
                                    maxLength: null,
                                    maxLines: 4,
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            width: 1, color: Color(0xffD6D6D6)),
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
                  ),
                  const SizedBox(height: 10.0),
                  // Button
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    margin: EdgeInsets.only(bottom: 10),
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // print('submit checkvalue : ${checkvalue}');
                        // * Hide keyboard
                        FocusManager.instance.primaryFocus?.unfocus();

                        // * Area create work detail and floating button
                        Future.delayed(Duration(milliseconds: 800), () {
                          setState(() {
                            isCreateWorkDetail = false;
                            floatingActionButtonShow = true;
                          });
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
                      child: Text("Save"),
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

  Widget textFormFieldTimeInWorkWidget() {
    return TextFormField(
      controller: timeInWorkController,
      onSaved: (String? value) {
        debugPrint('time in work onSaved "$value"');
      },
      validator: (_) {
        return null;
        // if (isUsernameValid(_!))
        //   return null;
        // else
        //   return MSG_INVALID_USERNAME;
      },
      textAlign: TextAlign.start,
      textAlignVertical: TextAlignVertical.center,
      style: const TextStyle(fontSize: 12.0, color: Colors.black),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        suffixIcon: const Icon(Icons.watch_later_outlined, color: mainColor),
        filled: true,
        hintStyle: const TextStyle(color: Color.fromARGB(255, 250, 149, 149)),
        hintText: "ระบุเวลาเข้างาน",
        fillColor: Colors.white,
        isCollapsed: true,
        border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(10.0)),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
              width: 1, color: Color.fromARGB(255, 206, 203, 203)),
          borderRadius: BorderRadius.circular(10.0), //<-- SEE HERE
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            width: 1,
            color: Color.fromARGB(255, 206, 203, 203),
          ),
          borderRadius: BorderRadius.circular(10.0),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(width: 2, color: Colors.red),
          borderRadius: BorderRadius.circular(10.0),
        ),
        errorStyle: const TextStyle(fontSize: 14.0),
      ),
    );
  }

  Widget textFormFieldTimeOutWorkWidget() {
    return TextFormField(
      controller: timeOutWorkController,
      onSaved: (String? value) {
        debugPrint('time in work onSaved "$value"');
      },
      validator: (_) {
        return null;
        // if (isUsernameValid(_!))
        //   return null;
        // else
        //   return MSG_INVALID_USERNAME;
      },
      textAlign: TextAlign.start,
      textAlignVertical: TextAlignVertical.center,
      style: const TextStyle(fontSize: 12.0, color: Colors.black),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        suffixIcon: const Icon(Icons.watch_later_outlined, color: mainColor),
        filled: true,
        hintStyle: const TextStyle(color: Color.fromARGB(255, 250, 149, 149)),
        hintText: "ระบุเวลาออกงาน",
        fillColor: Colors.white,
        isCollapsed: true,
        border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(10.0)),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
              width: 1, color: Color.fromARGB(255, 206, 203, 203)),
          borderRadius: BorderRadius.circular(10.0), //<-- SEE HERE
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            width: 1,
            color: Color.fromARGB(255, 206, 203, 203),
          ),
          borderRadius: BorderRadius.circular(10.0),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(width: 2, color: Colors.red),
          borderRadius: BorderRadius.circular(10.0),
        ),
        errorStyle: const TextStyle(fontSize: 14.0),
      ),
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // for minutes.
    for (var i = 0; i < 60; i++) {
      var timeNumber = i.toString();
      if (i < 10) {
        timeNumber = '0${i}';
      }
      itemsTimeMinutes.add({'timeNumber': '$timeNumber'});
    }
    setState(() {});
    printLoggerDev("itemsTimeMinutes : ${itemsTimeMinutes}");

    setState(() {
      // วันที่เลือก วันทำงาน
      _selectedWorkDateDetailt = _initialWorkDateDetail;
      // วันที่ีแสดงใน text controller
      _displayWorkDateDetail = formatterddMMyyyyHelper(_initialWorkDateDetail);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: floatingActionButtonShow ? false : true,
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
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Title and body
                SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Request Header"),
                      SizedBox(height: 10.0),

                      // Title request
                      Row(
                        children: [
                          Text(
                            "วันที่ร้องขอ",
                            style: TextStyle(color: mainColor),
                          ),
                          SizedBox(width: 40.0),
                          Text("20/09/2022 9.00"),
                        ],
                      ),
                      SizedBox(height: 10.0),

                      // Remark
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${context.t.remark}',
                              style: TextStyle(color: mainColor),
                            ),
                            TextField(
                              controller: textarea,
                              keyboardType: TextInputType.multiline,
                              maxLength: null,
                              maxLines: 4,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      width: 1, color: Color(0xffD6D6D6)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Request Detail
                      SizedBox(height: 10.0),
                      Text("Reuest Detail"),
                      // List Detail
                      Container(
                        height: MediaQuery.of(context).size.height * .4,
                        child: SmartRefresher(
                          enablePullDown: true,
                          enablePullUp: false,
                          controller: _refreshController,
                          onRefresh: _onRefresh,
                          onLoading: _onLoading,
                          child: ListView.builder(
                              padding: const EdgeInsets.fromLTRB(
                                  0.0, 10.0, 0.0, 0.0),
                              itemCount: 3,
                              shrinkWrap: true,
                              physics: const ScrollPhysics(),
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 4),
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
                                      dismissible:
                                          DismissiblePane(onDismissed: () {}),
                                      children: [
                                        SlidableAction(
                                          onPressed: null,
                                          backgroundColor: Color(0xFFFE4A49),
                                          foregroundColor: Colors.white,
                                          icon: Icons.delete,
                                          label: '',
                                        ),
                                      ],
                                    ),

                                    // The child of the Slidable is what the user sees when the
                                    // component is not dragged.
                                    child: _boxItemDetailWidget(),
                                  ),
                                );
                              }),
                        ),
                      ),
                    ],
                  ),
                ),

                // button save and submit
                Container(
                    child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Container(
                      width: 150,
                      child: ElevatedButton(
                        onPressed: () {
                          showDialog<String>(
                            context: context,
                            builder: (BuildContext context) => AlertDialog(
                              title: Text(context.t.approve),
                              content: Text(context.t.approvedOrNot),
                              actions: <Widget>[
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, 'Cancel'),
                                  child: Text(
                                    context.t.cancel,
                                    style: TextStyle(color: mainColor),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () async {
                                    // printLoggerDev("Approve");

                                    // EWorkFlowThreads()
                                    //     .approveThreads(params.toRawJson());

                                    Navigator.pop(context, 'OK');
                                    Navigator.of(context).pop();

                                    // if (res) {}
                                  },
                                  child: Text(context.t.confirm,
                                      style: TextStyle(color: mainColor)),
                                ),
                              ],
                            ),
                          );
                        },

                        // onPressed: () {
                        //   // Approve
                        //   EWorkFlowThreads()
                        //       .approveThreads(params.toRawJson());
                        // },
                        style: ButtonStyle(
                          backgroundColor:
                              MaterialStateProperty.all(Colors.white),
                          shape: MaterialStateProperty.all(
                            RoundedRectangleBorder(
                              // Change your radius here
                              borderRadius: BorderRadius.circular(40),
                            ),
                          ),
                        ),
                        child: Text(
                          "Save",
                          style: TextStyle(color: mainColor),
                        ),
                      ),
                    ),

                    // * Button submit
                    Container(
                      width: 150,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          showDialog<String>(
                            context: context,
                            builder: (BuildContext context) => AlertDialog(
                              title: const Text('ไม่อนุมัติ'),
                              content: const Text('ต้องการไม่อนุมัติหรือไม่'),
                              actions: <Widget>[
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, 'Cancel'),
                                  child: const Text(
                                    'ยกเลิก',
                                    style: TextStyle(color: mainColor),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () async {
                                    printLoggerDev("Not approve");

                                    // EWorkFlowThreads().notApproveThreads(
                                    //     params.toRawJson());

                                    Navigator.pop(context, 'OK');
                                    Navigator.of(context).pop();
                                  },
                                  child: const Text('ยืนยัน',
                                      style: TextStyle(color: mainColor)),
                                ),
                              ],
                            ),
                          );
                        },
                        // onPressed: () {
                        //   // not approve
                        //   EWorkFlowThreads()
                        //       .notApproveThreads(params.toRawJson());
                        // },
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all(
                            mainColor,
                          ),
                          shape: MaterialStateProperty.all(
                            RoundedRectangleBorder(
                              // Change your radius here
                              borderRadius: BorderRadius.circular(40),
                            ),
                          ),
                        ),
                        child: Text("Submit"),
                      ),
                    )
                  ],
                ))
              ],
            ),
          ),
          // Create work detail
          isCreateWorkDetail ? createWorkDetailWidget() : SizedBox(),
        ],
      ),

      // * Add reuest
      floatingActionButton: floatingActionButtonShow
          ? FloatingActionButton(
              // backgroundColor:
              //     listLeaveType.isEmpty ? Colors.grey[500] : const Color(0xffef582e),
              backgroundColor: const Color(0xffef582e),
              tooltip: 'Increment',
              onPressed: () {
                /// Create work detail
                setState(() {
                  isCreateWorkDetail = true;
                  floatingActionButtonShow = false;
                });
              },
              child: const Icon(Icons.add, color: Colors.white, size: 28),
            )
          : null,
    );
  }
}
