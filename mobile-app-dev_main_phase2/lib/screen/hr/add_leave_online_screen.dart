import 'dart:convert';
import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/common/key_pref.dart';
import 'package:hi_tech_app/threads/eworkflow/eworkflow_threads.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';

import '../../common/constants/colors.dart';
import '../../common/helper/formatter_date_helper.dart';
import '../../common/helper/time_shift_helper.dart';
import '../../common/tools/prefs_tools.dart';
import '../../cubit/leave_permission/leave_permission_cubit.dart';
import '../../cubit/leave_shift/leave_shift_cubit.dart';
import '../../cubit/leave_type/leave_type_cubit.dart';
import '../../gen/strings.g.dart';
import '../../models/leave_permission_model.dart';
import '../../models/leave_shift_model.dart';
import '../../models/leave_type_model.dart';
import '../../service_locator.dart';
import '../../services/tools/fetch_api_cubit.dart';
import '../widget/iconButtonBack.dart';
import '../widget/tools/loading_widget.dart';
import 'overview_bar_screen.dart';

class AddLeaveOnlineScreen extends StatefulWidget {
  final List<Map> listLeaveType;
  AddLeaveOnlineScreen({super.key, required this.listLeaveType});

  @override
  State<AddLeaveOnlineScreen> createState() => _AddLeaveOnlineScreenState();
}

class _AddLeaveOnlineScreenState extends State<AddLeaveOnlineScreen> {
  List dataList = [];
  List<String> list = [];
  String? leaveFormatSeleced = "0";

  // Choose file on bottom sheet
  bool chooseFile = true;

  // Upload file loading
  bool uploadFileLoading = false;

  bool attrachFile = false;
  String filename = "";
  String filenameOrigin = "";
  String typeFilename = "";
  String logoFile = "assets/icons/default/default_file.png";

  TextEditingController textarea = TextEditingController();

  DateTime? _currentDate = DateTime.now();

  DateTime? selectedDate;
  DateTime? selectedDateTo;

  String displayDate = "";
  String displayDateTo = "";

  // DateTime _initialDate =
  //     DateTime(DateTime.now().year, DateTime.now().month, 1);
  DateTime _initialDate = DateTime.now();
  DateTime _initialDateTo = DateTime.now();

  // กำหนดไว้ไม่เกิน 10 ปี
  DateTime _firstDate = DateTime(DateTime.now().year - 10);

  DateTime _lastDate = DateTime.now();
  DateTime _lastDateTo = DateTime(DateTime.now().year + 2);
  // DateTime _lastDateTo = DateTime.now();

  List<Map> items = [
    {'leaveTypeId': "0", 'leaveTypeName': ''}
  ];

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

  List<Map> itemsTimeMinutes = [];

  String? selectedLeaveType = "0";

  String? selectedStartHour = "00";
  String? selectedStartMinute = "00";
  String? selectedEndHour = "00";
  String? selectedEndMinute = "00";

  String shiftName = "";
  var startDateShiftName = "";
  var endDateShiftName = "";

  int shiftId = 0;
  int employeeId = 0;
  int leaveTypeId = 0;
  String fileId = "";

  String totalDay = "";
  String totalHour = "";
  String startTime = "";
  String endTime = "";

  String in1 = "";
  String out1 = "";
  String in2 = "";
  String out2 = "";

  bool enableBtnSubmit = true;

  List<LeaveTypeItem>? leaveType;

  late LeaveShiftItem leaveShiftData;

  // Fetch api leave shift.
  LeaveShiftCubit _LeaveShiftCubit = BlocProvider.of<LeaveShiftCubit>(
      NavigationService.navigatorKey.currentContext!,
      listen: false);

  @override
  void initState() {
    // TODO: implement initState
    setState(() {
      list = <String>['One', 'Two', 'Three', 'Four'];
    });

    selectedDate = _initialDate;
    selectedDateTo = _initialDateTo;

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

    final DateFormat formatter = DateFormat('dd/MM/yyyy');
    final String formattedCurrent = formatter.format(_currentDate!);

    leaveShiftData = BlocProvider.of<LeaveShiftCubit>(
            NavigationService.navigatorKey.currentContext!,
            listen: false)
        .leaveShiftData;

    print("add leave online init listLeaveType : ${widget.listLeaveType} ");
    print("add leave online init leaveShiftData : ${leaveShiftData.toJson()} ");

    setState(() {
      // displayDate = "1/${(DateTime.now().month)}/${(DateTime.now().year)}";
      displayDate = formattedCurrent;
      displayDateTo = formattedCurrent;
      if (leaveShiftData.shiftName != null) {
        shiftId = leaveShiftData.shiftId ?? 0;
        shiftName = leaveShiftData.shiftName ?? "";

        in1 = leaveShiftData.in1 ?? "";
        out1 = leaveShiftData.out1 ?? "";
        in2 = leaveShiftData.in2 ?? "";
        out2 = leaveShiftData.out2 ?? "";

        // Full Day
        // Start Time = in1, End Time = out2
        selectedStartHour = splitedTimeHourString(in1);
        selectedStartMinute = splitedTimeMinuteString(in1);
        selectedEndHour = splitedTimeHourString(out2);
        selectedEndMinute = splitedTimeMinuteString(out2);

        // selectedStartHour = in1;
        // selectedStartMinute = out1;
        // selectedEndHour = in2;
        // selectedEndMinute = out2;
      }
    });

    print("add leave online init shiftId : ${shiftId}");
    print("add leave online init shiftName : ${shiftName}");
    print("add leave online init shiftId : ${shiftId}");
    print("add leave online init : in1 : ${in1} , out1 : ${out1}");
    print("add leave online init : in2 : ${in2} , out2 : ${out2}");
    print(
        "add leave online init set : selectedStartHour : ${selectedStartHour} , selectedStartMinute : ${selectedStartMinute}");
    print(
        "add leave online init set : selectedEndHour : ${selectedEndHour} , selectedEndMinute : ${selectedEndMinute}");

    Future.delayed(const Duration(milliseconds: 800), () async {
      // First load leave permssion.
      fetchLeavePermissionLoad();
    });
  }

  Future<void> fetachLeveShiftAgain({startDate, endDate}) async {
    _LeaveShiftCubit.fetchLeaveShiftApi(startDate: startDate, endDate: endDate);

    Future.delayed(const Duration(milliseconds: 1000), () {
      setState(() {
        shiftId = leaveShiftData.shiftId!;
        shiftName = leaveShiftData.shiftName!;

        in1 = leaveShiftData.in1!;
        out1 = leaveShiftData.out1!;
        in2 = leaveShiftData.in2!;
        out2 = leaveShiftData.out2!;
      });
    });
  }

  Future<void> fetchLeavePermissionLoad() async {
    String employeeId = await prefsGetString(employeeIdPref);

    final DateFormat formatter = DateFormat('yyyy-MM-dd');
    String startDateFormat = formatter.format(selectedDate!);
    String endDateFormat = formatter.format(selectedDateTo!);

    var startDate =
        "${startDateFormat} ${selectedStartHour}:${selectedStartMinute}:00";
    var endDate = "${endDateFormat} ${selectedEndHour}:${selectedEndMinute}:00";
    var paramsLeavePermission = {
      "shiftId": shiftId,
      "employeeId": int.parse(employeeId.toString()),
      "leaveTypeId": int.parse(selectedLeaveType.toString()),
      "leaveDayId": int.parse(leaveFormatSeleced.toString()),
      "startDate": startDate,
      "endDate": endDate
    };

    printLoggerDev(
        "fetchLeavePermissionLoad paramsLeavePermission json:  ${jsonEncode(paramsLeavePermission)} ");

    Future.delayed(const Duration(milliseconds: 800), () async {
      // Leave Permission
      await fetchLeavePermissionApiCubit(paramsLeavePermission);

      LeavePermissionItem leavePermission =
          BlocProvider.of<LeavePermissionCubit>(
                  NavigationService.navigatorKey.currentContext!,
                  listen: false)
              .leavePermissionItem;
      setState(() {
        totalDay = leavePermission.totalDay;
        totalHour = leavePermission.totalHour;
      });
      print(
          "fetchLeavePermissionLoad leavePermission :  ${leavePermission.totalDay} ");
      print(
          "fetchLeavePermissionLoad leavePermission totalDay :  ${totalDay} ");
      print(
          "fetchLeavePermissionLoad leavePermission totalHour :  ${totalHour} ");
    });
  }

  Future<void> uploadMediaToApi(File file) async {
    Future.delayed(const Duration(milliseconds: 0), () {
      // Close Sheetbuttom
      Navigator.pop(context);
      setState(() {
        uploadFileLoading = true;
      });
    });

    var paramsUpload = {"filePath": file};
    var uploadData = await EWorkFlowThreads().uploadMediaThreads(paramsUpload);
    printLoggerDev("file upload response :${uploadData}");
    if (uploadData.containsKey("item")) {
      setState(() {
        fileId = uploadData["item"]["fileId"];
        attrachFile = true;
        filename = uploadData["item"]["fileName"];
        filenameOrigin = uploadData["item"]["originalFileName"];
        typeFilename = uploadData["item"]["extensionFile"];

        if (typeFilename == ".png") {
          logoFile = "assets/icons/default/png.png";
        }

        if (typeFilename == ".pdf") {
          logoFile = "assets/icons/default/pdf1.png";
        }

        if (typeFilename == ".jpg") {
          logoFile = "assets/icons/default/jpg.png";
        }
        if (typeFilename == ".xlsx" || typeFilename == ".xls") {
          logoFile = "assets/icons/default/excel.png";
        }

        if (typeFilename == ".docx" || typeFilename == ".doc") {
          logoFile = "assets/icons/default/excel.png";
        }
      });
    }

    printLoggerDev("file upload fileId :${fileId}");
    setState(() {
      enableBtnSubmit = true;
      uploadFileLoading = false;
    });
  }

  Future<void> filePickupUpload() async {
    // Select file
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    print("FilePicker result : $result");

    if (result != null) {
      File file = File(result.files.single.path!);
      printLoggerDev("file upload :${file}");

      // Upload file to api
      await uploadMediaToApi(file);
    } else {
      // User canceled the picker
    }
  }

  Future<void> imagePickupUpload() async {
    // Select file
    // FilePickerResult? result = await FilePicker.platform.pickFiles();

    final ImagePicker picker = ImagePicker();

    // Pick an image.
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    print("ImagePicker image : $image");
    // image.path

    if (image != null) {
      File file = File(image.path);
      printLoggerDev("file upload image :${file}");
      // Upload file to api
      await uploadMediaToApi(file);
    } else {
      // User canceled the picker
    }
  }

  //Take Photo
  Future<void> takePhotoUpload() async {
    if (Platform.isAndroid) {
      // Allow permision camera
    }

    final ImagePicker picker = ImagePicker();
    // Capture a photo.
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);

    print("ImagePicker take photo : $photo");
    // image.path

    if (photo != null) {
      File file = File(photo.path);
      printLoggerDev("file upload take photo :${file}");
      // Upload file to api
      await uploadMediaToApi(file);
    } else {
      // User canceled the picker
    }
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
            initialDate: isFirst ? _initialDate : _initialDateTo,
            firstDate: isFirst ? _firstDate : _initialDate,
            lastDate: isFirst ? _lastDate : _lastDateTo,
            // headerColor: mainColor,
            // selectedMonthBackgroundColor: mainColor,
            // unselectedMonthTextColor: mainColor,
          ).then((date) async {
            if (date != null) {
              final DateFormat formatter = DateFormat('dd/MM/yyyy');
              final String formattedDateNew = formatter.format(date);

              // For server

              setState(() {
                if (isFirst) {
                  displayDate = formattedDateNew;
                  selectedDate = date;
                  // เลือกวัน
                  // selectedDate = date;
                  // เปลี่ยนวันที่ _initialDate
                  _initialDate = date;

                  // For shift name
                  startDateShiftName = formatterServerHelper(_initialDate);
                  endDateShiftName = formatterServerHelper(_initialDateTo);
                } else {
                  displayDateTo = formattedDateNew;
                  selectedDateTo = date;
                  // เปลี่ยนวันที่ _initialDateTo
                  _initialDateTo = date;
                  // เปลี่ยนวันที่อันแรกให้ไม่เกิน _initialDateTo
                  _lastDate = date;

                  // For shift name
                  startDateShiftName = formatterServerHelper(_initialDate);
                  endDateShiftName = formatterServerHelper(_initialDateTo);
                }
              });
              // fetch shift name
              fetachLeveShiftAgain(
                  startDate: startDateShiftName, endDate: endDateShiftName);
              // fech leave permission
              await fetchLeavePermissionLoad();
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

  Widget _radioLeaveFormatWdiget(txtRadio, value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 25.0,
          child: Radio(
            value: value,
            groupValue: leaveFormatSeleced,
            onChanged: (value) async {
              setState(() {
                leaveFormatSeleced = value!;
              });
              print("Leave Format leaveFormatSeleced: $leaveFormatSeleced");

              // Full Day
              // Start Time = in1, End Time = out2
              if (leaveFormatSeleced == "0") {
                selectedStartHour = splitedTimeHourString(in1);
                selectedStartMinute = splitedTimeMinuteString(in1);
                selectedEndHour = splitedTimeHourString(out2);
                selectedEndMinute = splitedTimeMinuteString(out2);
              }
              // Morning
              // Start Time = in1, End Time = out1
              if (leaveFormatSeleced == "1") {
                selectedStartHour = splitedTimeHourString(in1);
                selectedStartMinute = splitedTimeMinuteString(in1);
                selectedEndHour = splitedTimeHourString(out1);
                selectedEndMinute = splitedTimeMinuteString(out1);
              }
              // Afternoon
              // Start Time = in2, End Time = out2
              if (leaveFormatSeleced == "2") {
                selectedStartHour = splitedTimeHourString(in2);
                selectedStartMinute = splitedTimeMinuteString(in2);
                selectedEndHour = splitedTimeHourString(out2);
                selectedEndMinute = splitedTimeMinuteString(out2);
              }
              setState(() {});

              printLoggerDev(
                  "Radio selected selectedStartHour > ${leaveFormatSeleced} : ${selectedStartHour}");
              printLoggerDev(
                  "Radio selected selectedStartMinute > ${leaveFormatSeleced} : ${selectedStartMinute}");
              printLoggerDev(
                  "Radio selected selectedEndHour > ${leaveFormatSeleced} : ${selectedEndHour}");
              printLoggerDev(
                  "Radio selected selectedEndMinute > ${leaveFormatSeleced} : ${selectedEndMinute}");

              // fetch shift name
              await fetachLeveShiftAgain(
                  startDate: startDateShiftName, endDate: endDateShiftName);
              // agian fetch leave permission.
              await fetchLeavePermissionLoad();
            },
          ),
        ),
        SizedBox(width: 2),
        Flexible(
          child: Text(
            txtRadio,
            style: TextStyle(fontSize: 12),
          ),
        ),
        SizedBox(width: 4),
      ],
    );
  }

  Widget _timeWidget(title, flag) {
    String? selectedDefault = "01";
    Function(String?)? onChanged;
    // itemsTimeMinutes
    List<Map> _itemsTimes = itemsTimeHour;
    if (flag == "StartTimeHour") {
      selectedDefault = selectedStartHour;
      onChanged = (String? value) async {
        setState(() {
          selectedStartHour = value;
          printLoggerDev("selectedStartHour flag > $flag : $selectedStartHour");
          printLoggerDev(
              "selectedStartMinute flag > $flag : $selectedStartMinute");
          printLoggerDev("selectedEndHour flag > $flag : $selectedEndHour");
          printLoggerDev("selectedEndMinute flag > $flag : $selectedEndMinute");
        });
        // fetch shift name
        await fetachLeveShiftAgain(
            startDate: startDateShiftName, endDate: endDateShiftName);
        // agian fetch leave permission.
        await fetchLeavePermissionLoad();
      };
    }

    if (flag == "EndTimeHour") {
      selectedDefault = selectedEndHour;
      onChanged = (String? value) async {
        setState(() {
          selectedEndHour = value;
          printLoggerDev("selectedStartHour : $selectedStartHour");
          printLoggerDev("selectedStartMinute : $selectedStartMinute");
          printLoggerDev("selectedEndHour : $selectedEndHour");
          printLoggerDev("selectedEndMinute : $selectedEndMinute");
        });

        // fetch shift name
        await fetachLeveShiftAgain(
            startDate: startDateShiftName, endDate: endDateShiftName);
        // agian fetch leave permission.
        fetchLeavePermissionLoad();
      };
    }

    bool selectedOptionBool = false;

    if (flag == "StartTimeHour") {
      // Full day
      if (leaveFormatSeleced == "0") {
        // selectedOptionBool = false;
      }
      // Morning
      if (leaveFormatSeleced == "1") {
        // selectedOptionBool = true;
      }
      // Time Specify
      if (leaveFormatSeleced == "3") {
        selectedOptionBool = true;
      }
    }
    if (flag == "EndTimeHour") {
      // Full day
      if (leaveFormatSeleced == "0") {
        // selectedOptionBool = false;
      }
      // Afternoon
      if (leaveFormatSeleced == "2") {
        // selectedOptionBool = true;
      }
      // Time Specify
      if (leaveFormatSeleced == "3") {
        selectedOptionBool = true;
      }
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
                    color: selectedOptionBool ? Colors.white : Colors.grey[300],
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
                  width: 100,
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
        ],
      ),
    );
  }

  Widget _timeMinuteWidget(title, flag) {
    String? selectedDefault = "01";
    Function(String?)? onChanged;

    if (flag == "StartTimeMinute") {
      selectedDefault = selectedStartMinute;
      onChanged = (String? value) async {
        setState(() {
          selectedStartMinute = value;
          printLoggerDev("selectedStartHour flag > $flag : $selectedStartHour");
          printLoggerDev(
              "selectedStartMinute flag > $flag : $selectedStartMinute");
          printLoggerDev("selectedEndHour flag > $flag : $selectedEndHour");
          printLoggerDev("selectedEndMinute flag > $flag : $selectedEndMinute");
        });
        // fetch shift name
        await fetachLeveShiftAgain(
            startDate: startDateShiftName, endDate: endDateShiftName);
        // agian fetch leave permission.
        await fetchLeavePermissionLoad();
      };
    }

    if (flag == "EndTimeMinute") {
      selectedDefault = selectedEndMinute;
      onChanged = (String? value) async {
        setState(() {
          selectedEndMinute = value;
          printLoggerDev("selectedStartHour flag > $flag : $selectedStartHour");
          printLoggerDev(
              "selectedStartMinute flag > $flag : $selectedStartMinute");
          printLoggerDev("selectedEndHour flag > $flag : $selectedEndHour");
          printLoggerDev("selectedEndMinute flag > $flag : $selectedEndMinute");
        });
        // fetch shift name
        await fetachLeveShiftAgain(
            startDate: startDateShiftName, endDate: endDateShiftName);
        // agian fetch leave permission.
        await fetchLeavePermissionLoad();
      };
    }

    bool selectedOptionBool = false;
    if (flag == "StartTimeMinute") {
      // Full day
      if (leaveFormatSeleced == "0") {
        // selectedOptionBool = false;
      }
      // Morning
      if (leaveFormatSeleced == "1") {
        // selectedOptionBool = true;
      }
      // Time Specify
      if (leaveFormatSeleced == "3") {
        selectedOptionBool = true;
      }
    }
    if (flag == "EndTimeMinute") {
      // Full day
      if (leaveFormatSeleced == "0") {
        // selectedOptionBool = false;
      }
      // Afternoon
      if (leaveFormatSeleced == "2") {
        // selectedOptionBool = true;
      }
      // Time Specify
      if (leaveFormatSeleced == "3") {
        selectedOptionBool = true;
      }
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
                          Icons.keyboard_arrow_down_sharp,
                        ),
                        iconSize: 14,
                        iconEnabledColor: Color(0xff9D9D9D),
                        // iconDisabledColor: Colors.grey,
                      ),
                      dropdownStyleData: DropdownStyleData(
                        maxHeight: 200,
                        width: 100,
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
              ],
            )
          : const SizedBox(),
    );
  }

  Widget _iconChooseUploadWidget(
      {required String imageAssets, required String title}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Image.asset(width: 40.0, imageAssets),
        Text(title),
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
            style: TextStyle(fontSize: 16.0),
          ),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0.0,
        ),
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header text and bar graph
                    // Header and filter.
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          context.t.leaveDetail,
                          style: TextStyle(fontSize: 14.0),
                        ),
                        InkWell(
                          onTap: () {
                            // Goto time attendance screen.
                            Navigator.of(context, rootNavigator: true).push(
                              MaterialPageRoute(
                                builder: (context) => OverviewBarScreen(
                                  listLeaveType: widget.listLeaveType,
                                ),
                              ),
                            );
                          },
                          child: Text(
                            context.t.viewLeaveRemain,
                            style: TextStyle(
                                color: Color(0xffF9781B), fontSize: 14.0),
                          ),
                        ),
                      ],
                    ),

                    // Datetime
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${context.t.dateTime}',
                            style: TextStyle(
                                color: Color(0xffFFA25A), fontSize: 12),
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              _boxCalendarWidget(displayDate, true),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 5.0),
                                child: Text(
                                  context.t.to,
                                  style: TextStyle(fontSize: 12.0),
                                ),
                              ),
                              _boxCalendarWidget(displayDateTo, false),
                            ],
                          )
                        ],
                      ),
                    ),

                    // Shift name
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.t.shiftName,
                            style: TextStyle(fontSize: 14.0),
                          ),
                          Text(
                            shiftName,
                            style: TextStyle(
                                fontSize: 12.0, color: Color(0xffFFA25A)),
                          ),
                        ],
                      ),
                    ),

                    //Leave Type
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.t.leaveType,
                            style: TextStyle(fontSize: 14.0),
                          ),

                          /// Dropdown list
                          DropdownButtonHideUnderline(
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
                                        color: Colors.black,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              items: widget.listLeaveType
                                  .map((Map item) => DropdownMenuItem<String>(
                                        value: item['leaveTypeId'].toString(),
                                        child: Text(
                                          item['leaveTypeName'],
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.black,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ))
                                  .toList(),
                              value: selectedLeaveType,
                              onChanged: (String? value) {
                                setState(() {
                                  selectedLeaveType = value;
                                });

                                print(
                                    "selectedLeaveType : ${selectedLeaveType} ${selectedLeaveType.runtimeType}");

                                // Agian load leave permssion.
                                fetchLeavePermissionLoad();
                              },
                              buttonStyleData: ButtonStyleData(
                                height: 30,
                                width: 160,
                                padding:
                                    const EdgeInsets.only(left: 14, right: 14),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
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
                                  borderRadius: BorderRadius.circular(8),
                                  color: Colors.white,
                                ),
                                // offset: const Offset(-20, 0),
                                scrollbarTheme: ScrollbarThemeData(
                                  radius: const Radius.circular(40),
                                  thickness:
                                      MaterialStateProperty.all<double>(6),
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
                        ],
                      ),
                    ),

                    // Leave Format
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.t.leaveFormat,
                            style: TextStyle(fontSize: 14.0),
                          ),

                          // Radio leave format list
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Flexible(
                                child: SizedBox(
                                  width: 100.0,
                                  child:
                                      _radioLeaveFormatWdiget('Full Day', '0'),
                                ),
                              ),
                              SizedBox(width: 5),
                              Flexible(
                                  child:
                                      _radioLeaveFormatWdiget('Morning', '1')),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Flexible(
                                child: SizedBox(
                                  width: 100.0,
                                  child:
                                      _radioLeaveFormatWdiget('Afternoon', '2'),
                                ),
                              ),
                              SizedBox(width: 5),
                              _radioLeaveFormatWdiget('Time Specify', '3')
                            ],
                          )
                        ],
                      ),
                    ),

                    // Start Time / End Time
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.t.startTimeAndEndTime,
                            style: TextStyle(
                              fontSize: 14.0,
                            ),
                          ),

                          // Dropdown list hour
                          Container(
                            // width: 100,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                _timeWidget(
                                    '${context.t.hour}', 'StartTimeHour'),
                                SizedBox(width: 5),
                                _timeMinuteWidget(
                                    '${context.t.minute}', 'StartTimeMinute'),
                                SizedBox(width: 5),
                                Padding(
                                  padding: const EdgeInsets.only(top: 0),
                                  child: Text('to'),
                                ),
                                SizedBox(width: 5),
                                _timeWidget('${context.t.hour}', 'EndTimeHour'),
                                SizedBox(width: 5),
                                _timeMinuteWidget(
                                    '${context.t.minute}', 'EndTimeMinute'),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),

                    // Total Time
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Time (Hour)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${context.t.timeHour}',
                                style: TextStyle(
                                  fontSize: 14.0,
                                ),
                              ),
                              Text(
                                totalHour,
                                style: TextStyle(
                                  fontSize: 12.0,
                                  color: mainColor,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: 40),
                          // Total Time (Day)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${context.t.totalTimeDay}',
                                style: TextStyle(
                                  fontSize: 14.0,
                                ),
                              ),
                              Text(
                                totalDay,
                                style: TextStyle(
                                  fontSize: 12.0,
                                  color: mainColor,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),

                    // Remark
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${context.t.remark}',
                            // style: TextStyle(color: mainColor),
                          ),
                          TextField(
                            controller: textarea,
                            keyboardType: TextInputType.multiline,
                            maxLength: null,
                            maxLines: null,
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

                    // Attrach File
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${context.t.attachFIle}',
                            // style: TextStyle(color: mainColor),
                          ),

                          // There is a file.
                          Container(
                            child: attrachFile
                                ? Container(
                                    height: 40,
                                    decoration: BoxDecoration(
                                      border:
                                          Border.all(color: Color(0xffDCE6F7)),
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(5.0)),
                                    ),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 8),
                                                child: Image.asset(logoFile),
                                              ),
                                              SizedBox(width: 5),
                                              Text(filename,
                                                  style: TextStyle(
                                                      fontSize: 10.0)),
                                              SizedBox(width: 5),
                                              // Text(''),
                                            ],
                                          ),
                                          Flexible(
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 0),
                                              child: IconButton(
                                                icon: const Icon(
                                                  FontAwesomeIcons.trash,
                                                  color: Colors.red,
                                                  size: 16,
                                                ),
                                                onPressed: () {
                                                  setState(() {
                                                    // _volume += 10;
                                                    attrachFile = false;
                                                  });
                                                },
                                              ),
                                              // child: Icon(
                                              //   FontAwesomeIcons.trash,
                                              //   color: Colors.red,
                                              //   size: 20,
                                              // ),
                                            ),
                                          )
                                        ]),
                                  )
                                : GestureDetector(
                                    onTap: () async {
                                      // Is Android
                                      // if (Platform.isAndroid) {
                                      // File Pickup.
                                      // filePickupUpload();
                                      // Select file
                                      // FilePickerResult? result =
                                      //     await FilePicker.platform.pickFiles();

                                      // print("FilePicker result : $result");

                                      // if (result != null) {
                                      //   File file =
                                      //       File(result.files.single.path!);
                                      //   printLoggerDev("file upload :${file}");

                                      //   var paramsUpload = {"filePath": file};
                                      //   var uploadData = await EWorkFlowThreads()
                                      //       .uploadMediaThreads(paramsUpload);
                                      //   printLoggerDev(
                                      //       "file upload response :${uploadData}");
                                      //   if (uploadData.containsKey("item")) {
                                      //     setState(() {
                                      //       fileId = uploadData["item"]["fileId"];
                                      //       attrachFile = true;
                                      //       filename =
                                      //           uploadData["item"]["fileName"];
                                      //       filenameOrigin = uploadData["item"]
                                      //           ["originalFileName"];
                                      //       typeFilename = uploadData["item"]
                                      //           ["extensionFile"];

                                      //       if (typeFilename == ".png") {
                                      //         logoFile =
                                      //             "assets/icons/default/png.png";
                                      //       }

                                      //       if (typeFilename == ".pdf") {
                                      //         logoFile =
                                      //             "assets/icons/default/pdf1.png";
                                      //       }

                                      //       if (typeFilename == ".jpg") {
                                      //         logoFile =
                                      //             "assets/icons/default/jpg.png";
                                      //       }
                                      //       if (typeFilename == ".xlsx" ||
                                      //           typeFilename == ".xls") {
                                      //         logoFile =
                                      //             "assets/icons/default/excel.png";
                                      //       }

                                      //       if (typeFilename == ".docx" ||
                                      //           typeFilename == ".doc") {
                                      //         logoFile =
                                      //             "assets/icons/default/excel.png";
                                      //       }
                                      //     });
                                      //   }

                                      //   printLoggerDev(
                                      //       "file upload fileId :${fileId}");
                                      //   setState(() {
                                      //     enableBtnSubmit = true;
                                      //   });
                                      // } else {
                                      //   // User canceled the picker
                                      // }
                                      // Is iOS
                                      // } else {
                                      showModalBottomSheet<void>(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return Container(
                                            height: 180.0,
                                            width: double.infinity,
                                            padding: EdgeInsets.symmetric(
                                                vertical: 20.0),
                                            // margin: EdgeInsets.only(top: 20.0),
                                            color: Colors.white,
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                // Text(context.t.addAnAttachment),
                                                Text(
                                                  context.t.chooseUpload,
                                                  style: TextStyle(
                                                    color: Color.fromARGB(
                                                        255, 93, 93, 93),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Center(
                                                    child: Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 20.0),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: <Widget>[
                                                          // Take photo
                                                          InkWell(
                                                            onTap: chooseFile
                                                                ? () async {
                                                                    setState(
                                                                        () {
                                                                      chooseFile =
                                                                          false;
                                                                    });
                                                                    takePhotoUpload()
                                                                        .then(
                                                                            (value) {
                                                                      setState(
                                                                          () {
                                                                        chooseFile =
                                                                            true;
                                                                      });
                                                                      printLoggerDev(
                                                                          "chooseFile : $chooseFile");
                                                                    });
                                                                  }
                                                                : null,
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          30.0),
                                                              child: _iconChooseUploadWidget(
                                                                  imageAssets:
                                                                      'assets/icons/leave_online/camera.png',
                                                                  title: context
                                                                      .t
                                                                      .takePhoto),
                                                            ),
                                                          ),

                                                          // Image
                                                          InkWell(
                                                            onTap: chooseFile
                                                                ? () async {
                                                                    setState(
                                                                        () {
                                                                      chooseFile =
                                                                          false;
                                                                    });
                                                                    imagePickupUpload()
                                                                        .then(
                                                                            (value) {
                                                                      setState(
                                                                          () {
                                                                        chooseFile =
                                                                            true;
                                                                      });
                                                                      printLoggerDev(
                                                                          "chooseFile : $chooseFile");
                                                                    });
                                                                  }
                                                                : null,
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          30.0),
                                                              child: _iconChooseUploadWidget(
                                                                  imageAssets:
                                                                      'assets/icons/leave_online/gallery.png',
                                                                  title: context
                                                                      .t
                                                                      .gallery),
                                                            ),
                                                          ),

                                                          // Document
                                                          InkWell(
                                                            onTap: chooseFile
                                                                ? () async {
                                                                    setState(
                                                                        () {
                                                                      chooseFile =
                                                                          false;
                                                                    });
                                                                    // File Pickup.
                                                                    filePickupUpload()
                                                                        .then(
                                                                            (value) {
                                                                      setState(
                                                                          () {
                                                                        chooseFile =
                                                                            true;
                                                                      });
                                                                      printLoggerDev(
                                                                          "chooseFile : $chooseFile");
                                                                    });
                                                                  }
                                                                : null,
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          30.0),
                                                              child: _iconChooseUploadWidget(
                                                                  imageAssets:
                                                                      'assets/icons/leave_online/folder.png',
                                                                  title: context
                                                                      .t
                                                                      .document),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                          // return Container(
                                          //   height: 200,
                                          //   width: double.infinity,
                                          //   padding: EdgeInsets.symmetric(
                                          //       horizontal: 8.0),
                                          //   color: Colors.white,
                                          //   child: Column(
                                          //     mainAxisAlignment:
                                          //         MainAxisAlignment.center,
                                          //     crossAxisAlignment:
                                          //         CrossAxisAlignment.center,
                                          //     mainAxisSize: MainAxisSize.min,
                                          //     children: <Widget>[
                                          //       // Text(context.t.addAnAttachment),

                                          //       // Take photo
                                          //       InkWell(
                                          //         onTap: chooseFile
                                          //             ? () async {
                                          //                 setState(() {
                                          //                   chooseFile = false;
                                          //                 });
                                          //                 takePhotoUpload()
                                          //                     .then((value) {
                                          //                   setState(() {
                                          //                     chooseFile = true;
                                          //                   });
                                          //                   printLoggerDev(
                                          //                       "chooseFile : $chooseFile");
                                          //                 });
                                          //               }
                                          //             : null,
                                          //         child: Container(
                                          //           width: double.infinity,
                                          //           padding:
                                          //               const EdgeInsets.all(
                                          //                   16.0),
                                          //           decoration:
                                          //               const BoxDecoration(
                                          //             border: Border(
                                          //               bottom: BorderSide(
                                          //                 width: 2.0,
                                          //                 color: Color.fromARGB(
                                          //                     255,
                                          //                     222,
                                          //                     222,
                                          //                     222),
                                          //               ),
                                          //             ),
                                          //           ),
                                          //           child: Text("Take photo"),
                                          //         ),
                                          //       ),

                                          //       // Image
                                          //       InkWell(
                                          //         onTap: chooseFile
                                          //             ? () async {
                                          //                 setState(() {
                                          //                   chooseFile = false;
                                          //                 });
                                          //                 imagePickupUpload()
                                          //                     .then((value) {
                                          //                   setState(() {
                                          //                     chooseFile = true;
                                          //                   });
                                          //                   printLoggerDev(
                                          //                       "chooseFile : $chooseFile");
                                          //                 });
                                          //               }
                                          //             : null,
                                          //         child: Container(
                                          //           width: double.infinity,
                                          //           padding:
                                          //               const EdgeInsets.all(
                                          //                   16.0),
                                          //           decoration:
                                          //               const BoxDecoration(
                                          //             border: Border(
                                          //               bottom: BorderSide(
                                          //                 width: 2.0,
                                          //                 color: Color.fromARGB(
                                          //                     255,
                                          //                     222,
                                          //                     222,
                                          //                     222),
                                          //               ),
                                          //             ),
                                          //           ),
                                          //           child: Text(context.t
                                          //               .addAnAttachmentPicture),
                                          //         ),
                                          //       ),

                                          //       // Document
                                          //       InkWell(
                                          //         onTap: chooseFile
                                          //             ? () async {
                                          //                 setState(() {
                                          //                   chooseFile = false;
                                          //                 });
                                          //                 // File Pickup.
                                          //                 filePickupUpload()
                                          //                     .then((value) {
                                          //                   setState(() {
                                          //                     chooseFile = true;
                                          //                   });
                                          //                   printLoggerDev(
                                          //                       "chooseFile : $chooseFile");
                                          //                 });
                                          //               }
                                          //             : null,
                                          //         child: Container(
                                          //           width: double.infinity,
                                          //           padding:
                                          //               const EdgeInsets.all(
                                          //                   16.0),
                                          //           decoration:
                                          //               const BoxDecoration(
                                          //             border: Border(
                                          //               bottom: BorderSide(
                                          //                 width: 2.0,
                                          //                 color: Color.fromARGB(
                                          //                     255,
                                          //                     222,
                                          //                     222,
                                          //                     222),
                                          //               ),
                                          //             ),
                                          //           ),
                                          //           child: Text(context.t
                                          //               .addAnAttachmentDocument),
                                          //         ),
                                          //       ),
                                          //     ],
                                          //   ),
                                          // );
                                        },
                                      );
                                      // }
                                    },
                                    child: DottedBorder(
                                      borderType: BorderType.RRect,
                                      radius: Radius.circular(5),
                                      dashPattern: [10, 10],
                                      color: Colors.grey,
                                      strokeWidth: 2,
                                      child: Container(
                                        height: 50,
                                        width: double.infinity,
                                        child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Expanded(
                                                child: Icon(
                                                  Icons
                                                      .add_circle_outline_rounded,
                                                  color: Color(0xff8E8E8E),
                                                ),
                                              ),
                                              Text(
                                                context.t.addAnAttachment,
                                                style: TextStyle(
                                                    fontSize: 10,
                                                    color: Color(0xff8E8E8E)),
                                              ),
                                            ]),
                                      ),
                                    ),
                                  ),
                          ),
                        ],
                      ),
                    ),

                    // Button submit
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Container(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor: MaterialStatePropertyAll(
                              Color(0xffF9781B),
                            ),
                            shape: MaterialStateProperty.all<
                                RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18.0),
                              ),
                            ),
                          ),
                          onPressed: enableBtnSubmit
                              ? () {
                                  showDialog<String>(
                                    context: context,
                                    builder: (BuildContext context) =>
                                        AlertDialog(
                                      title: Text(context.t.submittingApproval),
                                      content:
                                          Text(context.t.wantToSubmitSpproval),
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
                                            printLoggerDev(
                                                "submit leave online startDateFormat ");
                                            // selectedStartHour;
                                            // selectedStartMinute;
                                            // selectedEndHour;
                                            // selectedEndMinute;

                                            // Condition
                                            // Full Day
                                            // Start Time = in1, End Time = out2
                                            // Morning
                                            // Start Time = in1, End Time = out1
                                            // Afternoon
                                            // Start Time = in2, End Time = out 2

                                            startTime =
                                                "${selectedStartHour}:${selectedStartMinute}";
                                            endTime =
                                                "${selectedEndHour}:${selectedEndMinute}";

                                            if (leaveFormatSeleced == "0") {
                                              startTime =
                                                  "${selectedStartHour}:${selectedStartMinute}";
                                              endTime =
                                                  "${selectedEndHour}:${selectedEndMinute}";
                                            }
                                            // Morning
                                            if (leaveFormatSeleced == "1") {
                                              startTime =
                                                  "${selectedStartHour}:${selectedStartMinute}";
                                              endTime =
                                                  "${selectedEndHour}:${selectedEndMinute}";
                                            }
                                            // Afternoon
                                            if (leaveFormatSeleced == "2") {
                                              startTime =
                                                  "${selectedStartHour}:${selectedStartMinute}";
                                              endTime =
                                                  "${selectedEndHour}:${selectedEndMinute}";
                                            }

                                            printLoggerDev(
                                                "submit leave online selectedDate : ${selectedDate}");

                                            final DateFormat formatter =
                                                DateFormat('yyyy-MM-dd');

                                            String startDateFormat =
                                                formatter.format(selectedDate!);
                                            String endDateFormat = formatter
                                                .format(selectedDateTo!);

                                            String employeeId =
                                                await prefsGetString(
                                                    employeeIdPref);

                                            printLoggerDev(
                                                "submit leave online employeeId : ${employeeId}");
                                            printLoggerDev(
                                                "submit leave online startDateFormat : ${startDateFormat}");
                                            printLoggerDev(
                                                "submit leave online endDateFormat : ${endDateFormat}");
                                            printLoggerDev(
                                                "submit leave online Remark : ${textarea.text}");

                                            var startDate =
                                                "${startDateFormat} ${selectedStartHour}:${selectedStartMinute}:00";
                                            var endDate =
                                                "${endDateFormat} ${selectedEndHour}:${selectedEndMinute}:00";
                                            var remark = textarea.text;

                                            var params = {
                                              "item": {
                                                "shiftId": shiftId,
                                                "employeeId": employeeId,
                                                "leaveTypeId":
                                                    selectedLeaveType,
                                                "startDate": startDate,
                                                "endDate": endDate,
                                                "startTime": startTime,
                                                "endTime": endTime,
                                                "totalHour": totalHour,
                                                "totalDay": totalDay,
                                                "remark": remark,
                                                "fileId": fileId
                                              }
                                            };
                                            printLoggerDev(
                                                "submit leave online params : ${params}");

                                            var res = await EWorkFlowThreads()
                                                .leaveSubmitThreads(params);

                                            Navigator.pop(context, 'OK');
                                            Navigator.of(context).pop();

                                            // if (res) {}
                                          },
                                          child: Text(context.t.confirm,
                                              style:
                                                  TextStyle(color: mainColor)),
                                        ),
                                      ],
                                    ),
                                  );
                                }
                              : null,
                          child: Text('${context.t.submit}'),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            if (uploadFileLoading) ...[
              const Opacity(
                opacity: 0.5,
                child: ModalBarrier(dismissible: false, color: Colors.black),
              ),
              loadingIndicator(),
            ]
          ],
        ));
  }
}
