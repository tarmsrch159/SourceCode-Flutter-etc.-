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

class TravelAllowanceRequestScreen extends StatefulWidget {
  TravelAllowanceRequestScreen({super.key});

  @override
  State<TravelAllowanceRequestScreen> createState() =>
      _TravelAllowanceRequestScreenState();
}

class _TravelAllowanceRequestScreenState
    extends State<TravelAllowanceRequestScreen> {
  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  final TextEditingController textarea = TextEditingController();

  final TextEditingController textareaWorkDetailController =
      TextEditingController();
  TextEditingController textWorkDayListController = TextEditingController();
  TextEditingController textPlaceOtherController = TextEditingController();
  TextEditingController textTotalDayController = TextEditingController();
  TextEditingController textAllowanceController = TextEditingController();
  TextEditingController textPlaceController = TextEditingController();

  // modal create work detail
  bool isCreateWorkDetail = false;

  // Floating action button show
  bool floatingActionButtonShow = true;

  // Place other.
  bool placeOtherBool = false;

  // Work date detail
  DateTime _selectedWorkDateDetailt = DateTime.now();
  DateTime _initialWorkDateDetail = DateTime.now();
  DateTime _firstWorkDateDetail = DateTime(DateTime.now().year - 1);
  DateTime _lastWorkDateDetail = DateTime(DateTime.now().year + 1);

  String _displayWorkDateDetail = "";

  //  Request filter date
  DateTime _initialDateRequestStartDate = DateTime.now();
  DateTime _firstDateRequestStartDate = DateTime(DateTime.now().year - 1);
  DateTime _lastDateRequestStartDate = DateTime.now();

  DateTime _initialDateRequestEndDate = DateTime.now();
  DateTime _firstDateRequestEndDate = DateTime.now();
  DateTime _lastDateRequestEndDate = DateTime(DateTime.now().year + 1);

  String displayDateStart = "";
  String displayDateEnd = "";

  // List dropdown
  List<Map> listDropdownData = [
    {'name': 'เลือกช่วงเวลาการทำงาน'},
    {'name': 'ช่วงเช้า'},
    {'name': 'ช่วงบ่าย'},
    {'name': 'อื่นๆ'},
  ];
  String? selectedDefault = "เลือกช่วงเวลาการทำงาน";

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
        border: Border.all(color: mainColor),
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
              // วันที่
              const SizedBox(height: 10),
              Row(
                children: [
                  SizedBox(
                    width: 80.0,
                    child: Text(
                      "วันที่",
                      style: TextStyle(color: mainColor, fontSize: 10.0),
                    ),
                  ),
                  const SizedBox(width: 5.0),
                  Text(
                    "23/09/2022",
                    style: TextStyle(fontSize: 10.0),
                  ),
                ],
              ),

              // จำนวนวัน
              const SizedBox(height: 10),
              Row(
                children: [
                  SizedBox(
                    width: 80.0,
                    child: Text(
                      "จำนวนวัน",
                      style: TextStyle(color: mainColor, fontSize: 10.0),
                    ),
                  ),
                  const SizedBox(width: 5.0),
                  Text(
                    "1 วัน",
                    style: TextStyle(fontSize: 10.0),
                  ),
                ],
              ),

              // ค่าเบี้ยนเลี้ยง/วัน
              const SizedBox(height: 10),
              Row(
                children: [
                  SizedBox(
                    width: 80.0,
                    child: Text(
                      "ค่าเบี้ยนเลี้ยง/วัน",
                      style: TextStyle(color: mainColor, fontSize: 10.0),
                    ),
                  ),
                  const SizedBox(width: 5.0),
                  Text(
                    "30 บาท",
                    style: TextStyle(fontSize: 10.0),
                  ),
                ],
              ),

              // รายการ/วันที่ทำงาน
              const SizedBox(height: 10),
              Text(
                "รายการ/วันที่ทำงาน",
                style: TextStyle(color: mainColor, fontSize: 10.0),
              ),
              SizedBox(height: 5.0),
              Text(
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                style: TextStyle(fontSize: 10.0),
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
              // For server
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

  TextStyle textStyleWorkDetail = TextStyle(color: mainColor, fontSize: 12.0);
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
                        padding: const EdgeInsets.symmetric(vertical: 15),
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
                            // width: 200.0,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // * วันที่ไป
                                Flexible(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 6),
                                        child: Text("วันที่ไป",
                                            style: textStyleWorkDetail),
                                      ),
                                      _boxCalendarWorkDateWidget(
                                          _displayWorkDateDetail),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 10.0,
                                ),
                                // * วันที่กลับ
                                Flexible(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 6),
                                        child: Text("วันที่กลับ",
                                            style: textStyleWorkDetail),
                                      ),
                                      _boxCalendarWorkDateWidget(
                                          _displayWorkDateDetail),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          //สถานที่ไปทำงาน
                          SizedBox(
                            height: 80.0,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                                  child: Text("สถานที่ไปทำงาน",
                                      style: textStyleWorkDetail),
                                ),

                                // สถานที่ไปทำงาน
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
                                          SizedBox(width: 4),
                                          Expanded(
                                            child: Text(
                                              'สถานที่ไปทำงาน',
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
                                                value: item['name'].toString(),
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
                                        setState(() {
                                          if (value == "อื่นๆ") {
                                            placeOtherBool = true;
                                          } else {
                                            placeOtherBool = false;
                                          }
                                        });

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
                                          thickness:
                                              MaterialStateProperty.all<double>(
                                                  6),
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

                          // ระบุสถานที่กรณีเป็นเลือกอื่นๆ
                          const SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 6),
                                  child: Text(
                                    "ระบุสถานที่กรณีเป็นเลือกอื่นๆ",
                                    style: textStyleWorkDetail,
                                  ),
                                ),
                                textFormFieldPlaceOtherWidget(),
                              ],
                            ),
                          ),

                          // รายการ
                          const SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 6),
                                  child: Text(
                                    "รายการ",
                                    style: textStyleWorkDetail,
                                  ),
                                ),
                                textFormFieldWorkDayListWidget(),
                              ],
                            ),
                          ),

                          // จำนวนวันและค่าเบี้ยเลี้ยง/วัน
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              // จำนวนวัน
                              SizedBox(
                                width: 80.0,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 6),
                                      child: Text("เวลาเข้างาน",
                                          style: textStyleWorkDetail),
                                    ),
                                    textFormFieldTotalDayWidget(),
                                  ],
                                ),
                              ),

                              //ค่าเบี้ยเลี้ยง/วัน
                              const SizedBox(width: 10),
                              SizedBox(
                                width: 150,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 6),
                                      child: Text(
                                        "ค่าเบี้ยเลี้ยง/วัน",
                                        style: textStyleWorkDetail,
                                      ),
                                    ),
                                    textFormFieldAllowanceWidget(),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          // วัตถุประสงค์ในการเดินทาง
                          SizedBox(height: 10.0),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: SizedBox(
                              // height: 200,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'วัตถุประสงค์ในการเดินทาง',
                                    style: TextStyle(color: mainColor),
                                  ),
                                  SizedBox(height: 5.0),
                                  TextField(
                                    controller: textarea,
                                    keyboardType: TextInputType.multiline,
                                    maxLength: null,
                                    maxLines: 2,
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
                          SizedBox(height: 10.0),
                          // Remark
                          Padding(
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

  // จำนวนวัน
  Widget textFormFieldTotalDayWidget() {
    return TextFormField(
      controller: textTotalDayController,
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
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        filled: true,
        hintStyle: const TextStyle(color: Color.fromARGB(255, 250, 149, 149)),
        hintText: "จำนวนวัน",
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

  // ค่าเบี้ย/เลี้ยง
  Widget textFormFieldAllowanceWidget() {
    return TextFormField(
      controller: textAllowanceController,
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
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        filled: true,
        hintStyle: const TextStyle(color: Color.fromARGB(255, 250, 149, 149)),
        hintText: "ค่าเบี้ยเลี้ยง/วัน",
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

  // รายการวันที่ทำงาน
  Widget textFormFieldWorkDayListWidget() {
    return TextFormField(
      // enabled: false,
      readOnly: true,
      controller: textWorkDayListController,
      onSaved: (String? value) {
        // debugPrint('time in work onSaved "$value"');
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
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        filled: true,
        hintStyle: const TextStyle(color: Color.fromARGB(255, 250, 149, 149)),
        hintText: "เบิกค่าเบี้ยเลี้ยง",
        fillColor: Colors.grey.shade200,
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

  // รายการวันที่ทำงาน
  Widget textFormFieldPlaceOtherWidget() {
    return TextFormField(
      // enabled: false,
      readOnly: placeOtherBool == false ? true : false,
      controller: textPlaceOtherController,
      onSaved: (String? value) {
        // debugPrint('time in work onSaved "$value"');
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
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        filled: true,
        hintStyle: const TextStyle(color: Color.fromARGB(255, 250, 149, 149)),
        // hintText: "เบิกค่าเบี้ยเลี้ยง",
        fillColor:
            placeOtherBool == false ? Colors.grey.shade200 : Colors.white,
        isCollapsed: true,
        border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(10.0)),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            width: 1,
            color: Color.fromARGB(255, 206, 203, 203),
          ),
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

    // setState(() {
    //   listDropdownData = [
    //     {'name': 'ช่วงเช้า'},
    //   ];
    // });

    setState(() {
      // วันที่เลือก วันทำงาน
      _selectedWorkDateDetailt = _initialWorkDateDetail;
      // วันที่ีแสดงใน text controller
      _displayWorkDateDetail = formatterddMMyyyyHelper(_initialWorkDateDetail);

      displayDateStart = formatterddMMyyyyHelper(_initialDateRequestStartDate);
      displayDateEnd = formatterddMMyyyyHelper(_initialDateRequestEndDate);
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
          context.t.travelAllowance,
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
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // วันที่เดินทางไปกลับ
                      // const SizedBox(height: 10.0),
                      // Column(
                      //   mainAxisAlignment: MainAxisAlignment.start,
                      //   crossAxisAlignment: CrossAxisAlignment.start,
                      //   children: [
                      //     Text(
                      //       "วันที่เดินทางไปกลับ",
                      //       style: TextStyle(color: mainColor),
                      //     ),
                      //     Row(
                      //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //       children: [
                      //         _boxCalendarWidget(displayDateStart, true),
                      //         Text(context.t.to),
                      //         _boxCalendarWidget(displayDateEnd, false),
                      //       ],
                      //     )
                      //   ],
                      // ),

                      // สถานที่ไป
                      // SizedBox(height: 10.0),
                      // Text(
                      //   'สถานที่ไป',
                      //   style: TextStyle(color: mainColor),
                      // ),
                      // TextFormField(
                      //   controller: textPlaceController,
                      //   onSaved: (String? value) {
                      //     debugPrint('time in work onSaved "$value"');
                      //   },
                      //   validator: (_) {
                      //     return null;
                      //     // if (isUsernameValid(_!))
                      //     //   return null;
                      //     // else
                      //     //   return MSG_INVALID_USERNAME;
                      //   },
                      //   textAlign: TextAlign.start,
                      //   textAlignVertical: TextAlignVertical.center,
                      //   style: const TextStyle(
                      //       fontSize: 12.0, color: Colors.black),
                      //   decoration: InputDecoration(
                      //     contentPadding: const EdgeInsets.symmetric(
                      //       horizontal: 10,
                      //       vertical: 10.0,
                      //     ),
                      //     // suffixIcon: const Icon(Icons.watch_later_outlined,
                      //     //     color: mainColor),
                      //     filled: true,
                      //     hintStyle: const TextStyle(
                      //         color: Color.fromARGB(255, 250, 149, 149)),
                      //     hintText: "กรอกสถานที่ไป",
                      //     fillColor: Colors.white,
                      //     isCollapsed: true,
                      //     border: OutlineInputBorder(
                      //         borderSide: BorderSide.none,
                      //         borderRadius: BorderRadius.circular(10.0)),
                      //     enabledBorder: OutlineInputBorder(
                      //       borderSide: const BorderSide(
                      //           width: 1,
                      //           color: Color.fromARGB(255, 206, 203, 203)),
                      //       borderRadius:
                      //           BorderRadius.circular(10.0), //<-- SEE HERE
                      //     ),
                      //     focusedBorder: OutlineInputBorder(
                      //       borderSide: const BorderSide(
                      //         width: 1,
                      //         color: Color.fromARGB(255, 206, 203, 203),
                      //       ),
                      //       borderRadius: BorderRadius.circular(10.0),
                      //     ),
                      //     errorBorder: OutlineInputBorder(
                      //       borderSide:
                      //           const BorderSide(width: 2, color: Colors.red),
                      //       borderRadius: BorderRadius.circular(10.0),
                      //     ),
                      //     errorStyle: const TextStyle(fontSize: 14.0),
                      //   ),
                      // ),

                      // List Detail
                      SizedBox(height: 10.0),
                      Text(
                        "รายการเบิกค่าเดินทาง",
                        style: TextStyle(color: mainColor),
                      ),
                      Container(
                        // height: 250,
                        child: Flexible(
                          child: SmartRefresher(
                            enablePullDown: true,
                            enablePullUp: false,
                            controller: _refreshController,
                            onRefresh: _onRefresh,
                            onLoading: _onLoading,
                            child: ListView.builder(
                                padding: const EdgeInsets.fromLTRB(
                                    0.0, 0.0, 0.0, 0.0),
                                itemCount: 3,
                                shrinkWrap: true,
                                physics: const ScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 4),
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
                      ),
                    ],
                  ),
                ),

                // button save and submit

                Container(
                    height: 50,
                    margin: EdgeInsets.only(bottom: 10),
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
                        Flexible(
                          child: Container(
                            width: 150,
                            child: ElevatedButton(
                              onPressed: () {
                                showDialog<String>(
                                  context: context,
                                  builder: (BuildContext context) =>
                                      AlertDialog(
                                    title: const Text('ไม่อนุมัติ'),
                                    content:
                                        const Text('ต้องการไม่อนุมัติหรือไม่'),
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
                  // Floating action button show
                  floatingActionButtonShow = false;
                });
              },
              child: const Icon(Icons.add, color: Colors.white, size: 28),
            )
          : null,
    );
  }
}
