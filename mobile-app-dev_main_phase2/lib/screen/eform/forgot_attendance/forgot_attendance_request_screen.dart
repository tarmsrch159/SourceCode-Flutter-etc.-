// ignore_for_file: prefer_const_literals_to_create_immutables

import 'dart:convert';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hi_tech_app/services/api/eform/eform_services.dart';
import 'package:hi_tech_app/threads/eform/eform_threads.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../common/constants/colors.dart';
import '../../../common/helper/formatter_date_helper.dart';
import '../../../common/helper/general_helper.dart';
import '../../../cubit/eform/time_attendance_forms/get_forms_attendance/cubit/get_forms_time_attendance_cubit.dart';
import '../../../cubit/eform/time_attendance_forms/time_attendance_forms_cubit.dart';
import '../../../gen/strings.g.dart';
import '../../../models/form/time_attendance/get_forms_time_attendance_model.dart';
import '../../../service_locator.dart';
import '../../../services/tools/fetch_eform_api_cubit.dart';
import '../../custom_dialog/show_dialog_request_form_widget.dart';
import '../../custom_dialog/show_dialog_slidable/show_dialog.dart';
import '../../widget/iconButtonBack.dart';
import '../../widget/tools/loading_widget.dart';

class ForgotAttendanceRequestScreen extends StatefulWidget {
  final int requestId;
  final DateTime submitDate;
  final int statusId;

  const ForgotAttendanceRequestScreen({
    super.key,
    required this.requestId,
    required this.submitDate,
    this.statusId = 0,
  });

  @override
  State<ForgotAttendanceRequestScreen> createState() =>
      _ForgotAttendanceRequestScreenState();
}

class _ForgotAttendanceRequestScreenState
    extends State<ForgotAttendanceRequestScreen> {
  final GetFormsTimeAttendanceCubit _GetFormsTimeAttendanceCubit =
      BlocProvider.of<GetFormsTimeAttendanceCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false);

  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  final TextEditingController textarea = TextEditingController();

  final TextEditingController textareaWorkDetailController =
      TextEditingController();

  TextEditingController timeInWorkController = TextEditingController();
  TextEditingController timeOutWorkController = TextEditingController();

  // loading
  bool loading = false;
  bool confirmLoading = false;
  bool loadingData = true;

  // modal create work detail
  bool isCreateWorkDetail = false;

  // Floating action button show
  bool floatingActionButtonShow = true;

  // * Create is true or Update is false
  bool createItemRequestDetail = false;

  // * Place to work focus
  bool placeToWorkFocus = false;

  // * One clicked alret
  bool clickedBool = true;

  // * Item time hour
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

  // working period
  // List dropdown
  List<Map> listDropdownData = [
    {
      'name':
          NavigationService.navigatorKey.currentContext!.t.chooseWorkingPeriod,
      "typeId": 0
    },
    {'name': 'Normal Time', "typeId": 1},
    {'name': 'Break Time', "typeId": 2},
    {'name': 'Over Time', "typeId": 3},
  ];

  String? selectedWorkingPeriodDefault =
      NavigationService.navigatorKey.currentContext!.t.chooseWorkingPeriod;
  String? selectedWorkingPeriod = "Normal Time";
  int? selectedWorkingPeriodTypeId = 0;

  String? selectedDefault =
      NavigationService.navigatorKey.currentContext!.t.chooseWorkingPeriod;
  String? selectedStartHour = "08";
  String? selectedEndMinute = "00";

  String? selectedTimeOfWorkStartHour = "17";
  String? selectedTimeOfWorkEndMinute = "00";

  // * Request data
  DateTime _requestDate = DateTime.now();
  String requestDateText = "";

  // Work date detail
  DateTime _selectedWorkDateDetailt = DateTime.now();
  DateTime _initialWorkDateDetail = DateTime.now();
  DateTime _firstWorkDateDetail = DateTime(DateTime.now().year - 1);
  DateTime _lastWorkDateDetail = DateTime(DateTime.now().year + 1);

  String _displayWorkDateDetail = "";

  // * Items request form
  List<ItemGetForm> listRequestFormItems = [];

  // * Update index;
  int updateIndexId = 0;

  // * รีเซ็ทค่า input
  _setDefaultValue() {
    setState(() {
      selectedWorkingPeriodDefault =
          NavigationService.navigatorKey.currentContext!.t.chooseWorkingPeriod;
      selectedWorkingPeriod = "Normal Time";
      selectedWorkingPeriodTypeId = 0;

      selectedDefault =
          NavigationService.navigatorKey.currentContext!.t.chooseWorkingPeriod;
      selectedStartHour = "08";
      selectedEndMinute = "00";

      selectedTimeOfWorkStartHour = "17";
      selectedTimeOfWorkEndMinute = "00";

      // Work date detail
      _selectedWorkDateDetailt = DateTime.now();
      _initialWorkDateDetail = DateTime.now();
      _firstWorkDateDetail = DateTime(DateTime.now().year - 1);
      _lastWorkDateDetail = DateTime(DateTime.now().year + 1);

      // วันที่เลือก วันทำงาน
      _selectedWorkDateDetailt = _initialWorkDateDetail;
      // วันที่ีแสดงใน text controller
      _displayWorkDateDetail = formatterddMMyyyyHelper(_initialWorkDateDetail);
    });
    textareaWorkDetailController.clear();
  }

  // * เซ็ทค่า input
  _setRequestValue({required ItemGetForm requestDetailItem}) {
    setState(() {
      // * ช่วงเวลาการทำงาน
      requestDetailItem.reriodType;
      List outputList = listDropdownData
          .where((o) => o['typeId'] == requestDetailItem.reriodType)
          .toList();
      var typeId = outputList[0]['typeId'];
      var typeName = outputList[0]['name'];
      selectedWorkingPeriodDefault = typeName;
      selectedWorkingPeriod = typeName;
      selectedWorkingPeriodTypeId = typeId;

      // selectedDefault = "เลือกช่วงเวลาการทำงาน";
      var _startTime = requestDetailItem.startTime ?? "08:00";

      var _endTime = requestDetailItem.endTime ?? "17:00";

      printLoggerDev("_startTime : ${_startTime.split(":").length}");

      // เวลาเข้างาน
      var _sStartHour =
          _startTime.split(":").length > 1 ? _startTime.split(":")[0] : "08";
      var _sStartMin =
          _startTime.split(":").length > 1 ? _startTime.split(":")[1] : "00";

      selectedStartHour = _sStartHour;
      selectedEndMinute = _sStartMin;
      // selectedStartHour = "09";
      // selectedEndMinute = "40";

      // เวลาออกงาน
      var _sEndHour =
          _endTime.split(":").length > 1 ? _endTime.split(":")[0] : "17";
      var _sEndMin =
          _endTime.split(":").length > 1 ? _endTime.split(":")[1] : "00";

      selectedTimeOfWorkStartHour = _sEndHour;
      selectedTimeOfWorkEndMinute = _sEndMin;

      printLoggerDev("requestDetailItem : ${requestDetailItem}");

      // วันที่ทำงาน
      // Work date detail
      _selectedWorkDateDetailt =
          requestDetailItem.timeAttendanceDate ?? DateTime.now();
      _initialWorkDateDetail =
          requestDetailItem.timeAttendanceDate ?? DateTime.now();
      // _firstWorkDateDetail = DateTime(DateTime.now().year - 1);
      // _lastWorkDateDetail = DateTime(DateTime.now().year + 1);

      // วันที่เลือก วันทำงาน
      _selectedWorkDateDetailt = _initialWorkDateDetail;
      // วันที่ีแสดงใน text controller
      _displayWorkDateDetail = formatterddMMyyyyHelper(_initialWorkDateDetail);
    });
    textareaWorkDetailController.text = requestDetailItem.remark ?? "";
  }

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

  Future loadingFunc() async {
    setState(() {
      loading = true;
    });

    await Future.delayed(const Duration(milliseconds: 1000), () {});

    // * close loading
    setState(() {
      loading = false;
    });
  }

  // * Dialog request e-form
  Future _showDialogRequestEform({
    required List<ItemGetForm> listRequestFormItems,
    requestId = 0,
    remark = "",
    save = false,
    submit = false,
  }) {
    return showDialog<bool>(
      context: NavigationService.navigatorKey.currentContext!,
      builder: (BuildContext context) => StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
        return AlertDialog(
          title: submit
              ? Text(
                  context.t.doYouWantToSubmitApproval,
                  style: TextStyle(fontSize: 14.0),
                )
              : Text(
                  context.t.doYouWantToSaveIt,
                  style: TextStyle(fontSize: 14.0),
                ),
          content: submit
              ? confirmLoading
                  ? SizedBox(
                      height: 100.0,
                      child: Column(
                        children: [
                          Text(
                            context.t.doYouWantToSubmitApproval,
                            style: TextStyle(fontSize: 14.0),
                          ),
                          const SizedBox(height: 30.0),
                          Expanded(
                            child: LoadingAnimationWidget.staggeredDotsWave(
                                color: mainColor, size: 40.0),
                          )
                        ],
                      ),
                    )
                  : Text(
                      context.t.doYouWantToSubmitApproval,
                      style: TextStyle(fontSize: 14.0),
                    )
              : Text(
                  context.t.doYouWantToSaveIt,
                  style: TextStyle(fontSize: 14.0),
                ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                setState(() {
                  clickedBool = true;
                  confirmLoading = false;
                });
                Navigator.of(context).pop(false);
              },
              child: Text(
                context.t.cancel,
                style: clickedBool
                    ? TextStyle(color: mainColor)
                    : TextStyle(color: Colors.grey),
              ),
            ),
            TextButton(
              onPressed: clickedBool
                  ? () async {
                      printLoggerDev("clickedBool first : ${clickedBool}");
                      if (clickedBool) {
                        setState(() {
                          clickedBool = false;
                        });
                        printLoggerDev("clickedBool in : ${clickedBool}");
                        printLoggerDev(
                            "ItemGetForm listRequestFormItems : ${listRequestFormItems}");

                        List itemsTemp = [];
                        for (var item in listRequestFormItems) {
                          printLoggerDev("ItemGetForm item : ${item.toJson()}");
                          itemsTemp.add(item.toJson());
                        }

                        if (requestId == 0) {
                          requestId = null;
                        }

                        // Save request
                        if (save) {
                          // * Save form attendance
                          var params = {
                            "requestId": requestId,
                            "items": itemsTemp,
                            "remark": remark
                          };

                          printLoggerDev("Save form : ${jsonEncode(params)}");

                          // * Save form attendance to api
                          await EFormThreads()
                              .saveFormTimeAttendace(params: params)
                              .then((value) {
                            // Open one click alert
                            setState(() {
                              clickedBool = true;
                            });
                          });

                          Navigator.of(context).pop(true);
                        }

                        if (submit) {
                          // * Confirm loading
                          setState(() {
                            confirmLoading = true;
                          });
                          // * Submit params form attendance
                          var params = {
                            "requestId": requestId,
                            "items": itemsTemp,
                            "remark": remark
                          };

                          printLoggerDev("Submit form : ${params}");

                          // * Loading
                          // loadingFunc();

                          // * Submit form attendance to api
                          await EFormThreads()
                              .submitFormTimeAttendace(params: params)
                              .then((value) {
                            // Time attendance forms get api first
                            fetchTimeAttendanceRequestFormsCubit(
                                firstLoad: true);
                            // Open one click alert
                            setState(() {
                              clickedBool = true;
                              confirmLoading = false;
                            });
                          });

                          // ignore: use_build_context_synchronously
                          Navigator.of(context).pop(true);
                        }
                      } else {
                        // Navigator.of(context).pop();
                      }
                    }
                  : null,
              child: Text(context.t.confirm,
                  style: clickedBool
                      ? TextStyle(color: mainColor)
                      : TextStyle(color: Colors.grey)),
            ),
          ],
        );
      }),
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

  Widget _boxItemDetailWidget(
      {required ItemGetForm requestDetailItem, required index}) {
    var dateText = formatterddMMyyyyHelper(
        requestDetailItem.timeAttendanceDate ?? DateTime.now());
    var remarkText = requestDetailItem.remark ?? "";
    var startTime = requestDetailItem.startTime;
    var endTime = requestDetailItem.endTime;
    var timeText = "$startTime - $endTime";

    // * ช่วงเวลาการทำงาน
    requestDetailItem.reriodType;
    List outputList = listDropdownData
        .where((o) => o['typeId'] == requestDetailItem.reriodType)
        .toList();
    var typeId = outputList[0]['typeId'];
    var typeName = typeId > 0 ? outputList[0]['name'] : "-";

    printLoggerDev(
        "_boxItemDetailWidget : $outputList , id : $typeId, typeName : $typeName");

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffDCE6F7)),
        borderRadius: BorderRadius.all(Radius.circular(5.0)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        // * Open Request
        child: InkWell(
          onTap: () {
            // * เซ็ทข้อมูลของ Request
            _setRequestValue(requestDetailItem: requestDetailItem);

            // * Create work detail
            setState(() {
              isCreateWorkDetail = true;
              // Floating action button show
              floatingActionButtonShow = false;

              // * ถ้า Create จะเป็น true หรือ Update เป็น false
              createItemRequestDetail = false;
              updateIndexId = index;
            });
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Date period
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                          width: 100,
                          child:
                              _dateWidget(dateText, mainColor, Colors.black)),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: 100,
                        child: Row(
                          children: [
                            const Icon(FontAwesomeIcons.clock,
                                color: mainColor),
                            const SizedBox(width: 5),
                            Text(timeText,
                                style: TextStyle(
                                    color: Colors.black, fontSize: 10.0)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Text(typeName,
                      style:
                          const TextStyle(color: Colors.black, fontSize: 10.0)),
                ],
              ),

              // Remark
              const SizedBox(height: 10),
              Text(
                context.t.remark,
                style: const TextStyle(color: mainColor, fontSize: 10.0),
              ),
              const SizedBox(height: 5.0),
              Text(
                remarkText,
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

  // * Time to work is hour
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

  // * Time to work is minute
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

  // * Time off work is hour
  Widget _timeOffWorkWidget(title, flag) {
    String? selectedDefault = "01";
    Function(String?)? onChanged;

    bool selectedOptionBool = false;

    if (flag == "StartTimeHour") {
      selectedOptionBool = true;

      selectedDefault = selectedTimeOfWorkStartHour;

      // * On changed
      onChanged = (String? value) async {
        setState(() {
          selectedTimeOfWorkStartHour = value;
          printLoggerDev(
              "selectedTimeOfWorkStartHour flag > $flag : $selectedTimeOfWorkStartHour");
        });
        // // fetch shift name
        // await fetachLeveShiftAgain(
        //     startDate: startDateShiftName, endDate: endDateShiftName);
        // // agian fetch leave permission.
        // await fetchLeavePermissionLoad();
      };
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

  // * Time to work is minute
  Widget _timeOfWorkMinuteWidget(title, flag) {
    String? selectedDefault = "01";
    Function(String?)? onChanged;

    bool selectedOptionBool = false;
    if (flag == "EndTimeMinute") {
      selectedOptionBool = true;

      selectedDefault = selectedTimeOfWorkEndMinute;
      onChanged = (String? value) async {
        setState(() {
          selectedTimeOfWorkEndMinute = value;
          printLoggerDev(
              "selectedTimeOfWorkEndMinute flag > $flag : $selectedTimeOfWorkEndMinute");
        });
        // // fetch shift name
        // await fetachLeveShiftAgain(
        //     startDate: startDateShiftName, endDate: endDateShiftName);
        // // agian fetch leave permission.
        // await fetchLeavePermissionLoad();
      };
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

  // * Create work detail.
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
                            Text(context.t.workingDetail),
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
                                  child: Text(context.t.workingDay,
                                      style: textStyleWorkDetail),
                                ),
                                _boxCalendarWorkDateWidget(
                                    _displayWorkDateDetail),
                              ],
                            ),
                          ),

                          // * เวลาเข้างาน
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
                                        // * เวลาเข้างานเป็นชั่วโมง
                                        _timeWidget(context.t.attendance,
                                            'StartTimeHour'),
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
                                        // * เวลาเข้างานเป็นนาที
                                        _timeMinuteWidget("", 'EndTimeMinute'),
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),

                          // * เวลาออกงาน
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
                                        // * เวลาออกงานเป็นช่วงโมง
                                        _timeOffWorkWidget(
                                            context.t.timeOffWork,
                                            'StartTimeHour'),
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
                                        // * เวลาออกงานเป็นนาที
                                        _timeOfWorkMinuteWidget(
                                            "", 'EndTimeMinute'),
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),

                          // * ช่วงเวลาทำงาน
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
                                    child: Text(context.t.workingPeriod,
                                        style: textStyleWorkDetail),
                                  ),

                                  /// Dropdown list
                                  SizedBox(
                                    width: double.infinity,
                                    height: 40.0,
                                    child: DropdownButtonHideUnderline(
                                      child: DropdownButton2<String>(
                                        // child: DropdownButtonFormField2<String>(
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
                                        value: selectedWorkingPeriodDefault,
                                        onChanged: (String? value) {
                                          printLoggerDev(
                                              "Working period : $value");

                                          List outputList = listDropdownData
                                              .where((o) => o['name'] == value)
                                              .toList();

                                          var id = outputList[0]['typeId'];
                                          printLoggerDev(
                                              "Working period listDropdownData : $listDropdownData");

                                          printLoggerDev(
                                              "Working period listDropdownData outputList: $outputList , id : $id");

                                          setState(() {
                                            selectedWorkingPeriodDefault =
                                                value;
                                            selectedWorkingPeriodTypeId = id;
                                          });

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
                                            border: placeToWorkFocus
                                                ? Border.all(
                                                    // color: Color(0xffDCE6F7),
                                                    color: mainColor,
                                                    width: 3,
                                                  )
                                                : Border.all(
                                                    color:
                                                        const Color(0xffDCE6F7),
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

                        var timeAttendanceDate =
                            formatterServerHelper(_selectedWorkDateDetailt);
                        var startTime = "$selectedStartHour:$selectedEndMinute";
                        var endTime =
                            "$selectedTimeOfWorkStartHour:$selectedTimeOfWorkEndMinute";
                        var reriodType = selectedWorkingPeriodTypeId;
                        var remark = textareaWorkDetailController.text;

                        if (reriodType != 0) {
                          if (createItemRequestDetail) {
                            var jsonEForm = {
                              "id": listRequestFormItems.length,
                              "timeAttendanceDate": timeAttendanceDate,
                              "startTime": startTime,
                              "endTime": endTime,
                              "reriodType": reriodType,
                              "remark": remark
                            };

                            printLoggerDev("Add jsonEForm : ${jsonEForm}");

                            // * Add tem request detail items
                            listRequestFormItems
                                .add(ItemGetForm.fromJson(jsonEForm));
                            // listRequestFormItems.sort();
                            // * เรียกค่าตั้งต้น
                            _setDefaultValue();
                          } else {
                            // * update items request detail.
                            // _setRequestValue(
                            //     requestDetailItem: requestDetailItem);

                            var jsonEForm = {
                              "id": updateIndexId,
                              "timeAttendanceDate": timeAttendanceDate,
                              "startTime": startTime,
                              "endTime": endTime,
                              "reriodType": reriodType,
                              "remark": remark
                            };

                            printLoggerDev(
                                "listRequestFormItems old : ${listRequestFormItems[updateIndexId].toRawJson()}");

                            printLoggerDev(
                                "listRequestFormItems new : ${jsonEForm}");

                            listRequestFormItems[updateIndexId] =
                                ItemGetForm.fromJson(jsonEForm);

                            // listRequestFormItems.add(ItemGetForm.fromJson(
                            //   {
                            //     "id": 1,
                            //     "timeAttendanceDate": "2024-02-06T02:57:22.738Z",
                            //     "startTime": "string",
                            //     "endTime": "string",
                            //     "reriodType": 0,
                            //     "remark": "string"
                            //   },
                            // ));
                          }

                          // * Area create work detail and floating button
                          Future.delayed(Duration(milliseconds: 800), () {
                            setState(() {
                              isCreateWorkDetail = false;
                              floatingActionButtonShow = true;
                            });
                          });
                          // * Hide focus list dropdown
                          setState(() {
                            placeToWorkFocus = false;
                          });
                        } else {
                          if (reriodType == 0) {
                            // * Validate focus list dropdown
                            setState(() {
                              placeToWorkFocus = true;
                            });
                          }
                        }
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
                      child: createItemRequestDetail
                          ? Text(context.t.save)
                          : Text(context.t.save),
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

  // * Request detail item
  Widget requestDetailItem({key}) {
    ItemGetForm requestDetailItem = listRequestFormItems[key];
    // printLoggerDev("requestDetailItem : $requestDetailItem");
    return SizedBox(
        child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      // child: _boxItemDetailWidget(),
      child: Slidable(
        // Specify a key if the Slidable is dismissible.
        key: ValueKey(key),

        // The start action pane is the one at the left or the top side.
        startActionPane: null,

        // The end action pane is the one at the right or the bottom side.
        endActionPane: ActionPane(
          motion: const ScrollMotion(),
          extentRatio: 0.2,
          // A pane can dismiss the Slidable.
          // dismissible: DismissiblePane(
          //     closeOnCancel: false,
          //     confirmDismiss: () async {
          //       // * Show Dialog Delete
          //       // return await showDialogDelete();
          //     },
          //     onDismissed: () {}),
          children: [
            // ignore: prefer_const_constructors
            Builder(builder: (context) {
              return SlidableAction(
                autoClose: false,
                onPressed: (BuildContext conext) async {
                  // Slidable Controller
                  final slidableController = Slidable.of(context);
                  // * Show Dialog Delete
                  await showDialogDelete().then((value) {
                    printLoggerDev("showDialogDelete : $value");

                    // * ถ้าเป็น true ให้ลบข้อมูล
                    if (value == true) {
                      listRequestFormItems[key];
                      printLoggerDev(
                          "Delete >>> key $key >>  $value >> ${listRequestFormItems[key]}");

                      // Close slidable control
                      slidableController?.close();
                      listRequestFormItems.removeAt(key);

                      setState(() {});
                    } else {
                      // Close slidable control
                      slidableController?.close();
                    }
                  });
                  // return
                },
                flex: 1,
                padding: const EdgeInsets.symmetric(vertical: 30.0),
                backgroundColor: const Color(0xFFFE4A49),
                foregroundColor: Colors.white,
                icon: Icons.delete,
                label: '',
              );
            }),
          ],
        ),

        // The child of the Slidable is what the user sees when the
        // component is not dragged.
        child: _boxItemDetailWidget(
            requestDetailItem: requestDetailItem, index: key),
      ),
    ));
  }

  // * Set form request item
  Future<void> setFormRequestItem(
      GetFormsTimeAttendanceModel formItemsDetail) async {
    printLoggerDev(
        "setFormRequestItem formItemsDetail : ${formItemsDetail.toRawJson()}");
    setState(() {
      // * Set loading data
      loadingData = false;
      // * Add time attendace detail
      listRequestFormItems.addAll(formItemsDetail.items ?? []);

      printLoggerDev(
          "setFormRequestItem formItemsDetail listRequestFormItems : ${listRequestFormItems}");
    });
    textarea.text = formItemsDetail.remark ?? "";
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

    // printLoggerDev("itemsTimeMinutes : ${itemsTimeMinutes}");

    setState(() {
      // วันที่ร้องขอ
      if (widget.requestId > 0) {
        requestDateText = formatterddMMyyyHHmmHelper(widget.submitDate);
      } else {
        requestDateText = formatterddMMyyyHHmmHelper(_requestDate);
        loadingData = false;
      }

      // วันที่เลือก วันทำงาน
      _selectedWorkDateDetailt = _initialWorkDateDetail;
      // วันที่ีแสดงใน text controller
      _displayWorkDateDetail = formatterddMMyyyyHelper(_initialWorkDateDetail);
    });

    printLoggerDev("widget.requestId : ${widget.requestId}");

    // * Load get form request time attendace
    if (widget.requestId > 0) {
      printLoggerDev("Get Forms Request");
      Future.delayed(Duration(milliseconds: 800), () async {
        // * Fetch load form request detail
        await fetchGetFormsTimeAttendanceCubit(requestId: widget.requestId);

        // Get forms items detil
        GetFormsTimeAttendanceModel formItemsDetail =
            _GetFormsTimeAttendanceCubit.formItemsDetail;

        printLoggerDev("formItemsDetail : $formItemsDetail");

        await setFormRequestItem(formItemsDetail);
      });
    }

    // * Set Request detail list

    // listRequestFormItems.add(ItemGetForm.fromJson(
    //   {
    //     "id": 0,
    //     "timeAttendanceDate": "2024-02-06T02:57:22.738Z",
    //     "startTime": "string",
    //     "endTime": "string",
    //     "reriodType": 0,
    //     "remark": "string"
    //   },
    // ));

    // listRequestFormItems.add(ItemGetForm.fromJson(
    //   {
    //     "id": 1,
    //     "timeAttendanceDate": "2024-02-06T02:57:22.738Z",
    //     "startTime": "string",
    //     "endTime": "string",
    //     "reriodType": 0,
    //     "remark": "string"
    //   },
    // ));
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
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
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(context.t.requestHeader),
                          SizedBox(height: 10.0),

                          // Title request
                          Row(
                            children: [
                              Text(context.t.requestDate,
                                  style: TextStyle(
                                      color: mainColor, fontSize: 10.0)),
                              SizedBox(width: 40.0),
                              Text(requestDateText,
                                  style: TextStyle(
                                      color: mainColor, fontSize: 10.0)),
                            ],
                          ),
                          SizedBox(height: 10.0),

                          // Remark
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('${context.t.remark}',
                                    style: TextStyle(
                                        color: mainColor, fontSize: 10.0)),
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
                          const SizedBox(height: 10.0),
                          Text(context.t.requestDetail),
                          // List Detail
                          Stack(
                            children: [
                              Container(
                                height: MediaQuery.of(context).size.height * .4,
                                child: SlidableAutoCloseBehavior(
                                  closeWhenOpened: true,
                                  child: SmartRefresher(
                                    enablePullDown: true,
                                    enablePullUp: false,
                                    controller: _refreshController,
                                    onRefresh: _onRefresh,
                                    onLoading: _onLoading,
                                    child: ListView.builder(
                                        padding: const EdgeInsets.fromLTRB(
                                            0.0, 10.0, 0.0, 0.0),
                                        itemCount: listRequestFormItems.length,
                                        shrinkWrap: true,
                                        physics: const ScrollPhysics(),
                                        itemBuilder: (context, index) {
                                          return requestDetailItem(key: index);
                                        }),
                                  ),
                                ),
                              ),
                              loadingData
                                  ? Container(
                                      margin: EdgeInsets.only(top: 60.0),
                                      child: Align(
                                        alignment: Alignment.center,
                                        child: Center(
                                          child: loadingIndicator(),
                                        ),
                                      ),
                                    )
                                  : listRequestFormItems.isEmpty
                                      ? Positioned(
                                          top: 0,
                                          left: 0,
                                          right: 0,
                                          bottom: 0,
                                          child: Align(
                                            alignment: Alignment.center,
                                            child: Text(
                                                context.t.pleaseAddInformation),
                                          ),
                                        )
                                      : const SizedBox(),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // button save and submit
                  Container(
                    child: widget.statusId != 105
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Container(
                                width: 150,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    // * Save dialog
                                    await _showDialogRequestEform(
                                      listRequestFormItems:
                                          listRequestFormItems,
                                      requestId: widget.requestId,
                                      remark: textarea.text,
                                      save: true,
                                    ).then((value) async {
                                      printLoggerDev("value save : $value");
                                      // * open loading
                                      if (value) {
                                        // * Loading
                                        loadingFunc();

                                        // Load again
                                        BlocProvider.of<
                                                    TimeAttendanceFormsCubit>(
                                                NavigationService.navigatorKey
                                                    .currentContext!,
                                                listen: false)
                                            .loadTimeAttendanceEform(
                                                refresh: true);

                                        if (widget.requestId == 0) {
                                          // Navigator.of(context).pop();
                                        }
                                      }
                                    });
                                  },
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
                                    context.t.save,
                                    style: TextStyle(color: mainColor),
                                  ),
                                ),
                              ),

                              // * Button submit
                              Container(
                                width: 150,
                                child: ElevatedButton(
                                  onPressed: listRequestFormItems.isNotEmpty
                                      ? () async {
                                          // * Submit dialog
                                          await _showDialogRequestEform(
                                            listRequestFormItems:
                                                listRequestFormItems,
                                            requestId: widget.requestId,
                                            remark: textarea.text,
                                            submit: true,
                                          ).then((value) {
                                            // setState(() {});
                                            // Navigator.pop(context, 'OK');
                                            printLoggerDev(
                                                "value xxxx: $value");
                                            if (value) {
                                              Navigator.of(context).pop();
                                            }
                                          });
                                        }
                                      : null,
                                  style: ButtonStyle(
                                    backgroundColor:
                                        listRequestFormItems.isNotEmpty
                                            ? MaterialStateProperty.all(
                                                mainColor,
                                              )
                                            : MaterialStateProperty.all(
                                                Colors.grey[300],
                                              ),
                                    shape: MaterialStateProperty.all(
                                      RoundedRectangleBorder(
                                        // Change your radius here
                                        borderRadius: BorderRadius.circular(40),
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    context.t.submit,
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              )
                            ],
                          )
                        : const SizedBox(),
                  )
                ],
              ),
            ),
            // Create work detail
            isCreateWorkDetail ? createWorkDetailWidget() : SizedBox(),

            if (loading) ...[
              const Opacity(
                opacity: 0.5,
                child: ModalBarrier(dismissible: false, color: Colors.black),
              ),
              loadingIndicator(),
            ]
          ],
        ),

        // * Add reuest
        floatingActionButton: floatingActionButtonShow
            ? widget.statusId != 105
                ? Container(
                    margin: const EdgeInsets.only(bottom: 60.0),
                    child: FloatingActionButton(
                      // backgroundColor:
                      //     listLeaveType.isEmpty ? Colors.grey[500] : const Color(0xffef582e),
                      backgroundColor: const Color(0xffef582e),
                      tooltip: 'Increment',
                      onPressed: () {
                        // * เซ็ทให้เป็นค่า default
                        _setDefaultValue();

                        /// Create work detail
                        setState(() {
                          isCreateWorkDetail = true;
                          floatingActionButtonShow = false;
                          // * ถ้า Create จะเป็น true หรือ Update เป็น false
                          createItemRequestDetail = true;
                        });
                      },
                      child:
                          const Icon(Icons.add, color: Colors.white, size: 28),
                    ),
                  )
                : null
            : null,
      ),
    );
  }
}
