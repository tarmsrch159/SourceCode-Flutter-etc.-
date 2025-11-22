import 'dart:convert';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hi_tech_app/services/tools/fetch_eform_api_cubit.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../common/constants/colors.dart';
import '../../../common/helper/formatter_date_helper.dart';
import '../../../common/helper/general_helper.dart';
import '../../../common/key_pref.dart';
import '../../../common/tools/prefs_tools.dart';
import '../../../cubit/eform/common_location_list/cubit/common_location_list_cubit.dart';
import '../../../cubit/eform/travel_allowance_forms/get_forms_travel_allowance/cubit/get_forms_travel_allowance_cubit.dart';
import '../../../gen/strings.g.dart';
import '../../../models/form/travel_allowance/common_location_list_model.dart';
import '../../../models/form/travel_allowance/get_forms_travel_allowance_model.dart';
import '../../../service_locator.dart';
import '../../../threads/eform/eform_threads.dart';
import '../../custom_dialog/show_dialog_slidable/show_dialog.dart';
import '../../widget/iconButtonBack.dart';
import '../../widget/tools/loading_widget.dart';

class TravelAllowanceRequestScreen extends StatefulWidget {
  final int requestId;
  final DateTime submitDate;
  final int statusId;
  TravelAllowanceRequestScreen(
      {super.key,
      required this.requestId,
      required this.submitDate,
      this.statusId = 0});

  @override
  State<TravelAllowanceRequestScreen> createState() =>
      _TravelAllowanceRequestScreenState();
}

class _TravelAllowanceRequestScreenState
    extends State<TravelAllowanceRequestScreen> {
  final GetFormsTravelAllowanceCubit _GetFormsTravelAllowanceCubit =
      BlocProvider.of<GetFormsTravelAllowanceCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false);
  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  final TextEditingController textareaPurpose = TextEditingController();

  final TextEditingController textareaWorkDetailController =
      TextEditingController();

  TextEditingController textRemark = TextEditingController();
  TextEditingController textSubject = TextEditingController();
  TextEditingController textPlaceOtherController = TextEditingController();
  TextEditingController textTotalDayController = TextEditingController();
  TextEditingController textAllowanceController = TextEditingController();
  TextEditingController textPlaceController = TextEditingController();

  // loading
  bool loading = false;
  bool saveLoading = false;
  bool confirmLoading = false;
  bool loadingData = true;

  // modal create work detail
  bool isCreateWorkDetail = false;

  // Floating action button show
  bool floatingActionButtonShow = true;

  // * Create is true or Update is false
  bool createItemRequestDetail = false;

  // Place other.
  bool placeOtherBool = false;

  // Clicked.
  bool clickedBool = true;

  // Work date detail
  DateTime _selectedWorkDateDetailt = DateTime.now();
  DateTime _initialWorkDateDetail = DateTime.now();
  DateTime _firstWorkDateDetail = DateTime(DateTime.now().year - 1);
  DateTime _lastWorkDateDetail = DateTime(DateTime.now().year + 1);

  // * วันที่ไปและวันที่กลับ
  // * วันที่ไป
  DateTime _initialDateRequestStartDate = DateTime.now();
  DateTime _firstDateRequestStartDate = DateTime(DateTime.now().year - 1);
  DateTime _lastDateRequestStartDate = DateTime.now();
  // *วันที่กลับ
  DateTime _initialDateRequestEndDate = DateTime.now();
  DateTime _firstDateRequestEndDate = DateTime.now();
  DateTime _lastDateRequestEndDate = DateTime(DateTime.now().year + 1);

  String displayDateStart = "";
  String displayDateEnd = "";

  // List dropdown
  List<Map> listDropdownData = [
    {
      'name': NavigationService.navigatorKey.currentContext!.t.chooseWorkplace,
      'locationId': 0
    }
  ];

  String? selectedDefault =
      NavigationService.navigatorKey.currentContext!.t.chooseWorkplace;
  int? selectedDefaultId = 0;
  // * Items request form
  List<ItemTravelGetForm> listRequestFormItems = [];

  // * Item common location list
  List<ItemCommonLocation> commonLocationList = [];

  // * Update index;
  int updateIndexId = 0;

  // * auto focus
  bool autofocus = false;

  // * focus สถานที่ทำงาน
  bool placeWorkFocus = false;
  // * focus วัตถุประสงค์
  bool purposeFocus = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // * initialValue
    textSubject.text = "เบิกค่าเบี้ยเลี้ยง";

    setState(() {
      // วันที่เลือก วันทำงาน
      // _selectedWorkDateDetailt = _initialWorkDateDetail;
      // วันที่ีแสดงใน text controller
      // _displayWorkDateDetail = formatterddMMyyyyHelper(_initialWorkDateDetail);

      // * วันที่ไป
      displayDateStart = formatterddMMyyyyHelper(_initialDateRequestStartDate);
      // * วันที่กลับ
      displayDateEnd = formatterddMMyyyyHelper(_initialDateRequestEndDate);
    });

    Future.delayed(Duration.zero, () async {
      // * Fetch load common location.
      await fetchGetCommonLocationListCubit().then((value) {
        // * common location list
        commonLocationList = BlocProvider.of<CommonLocationListCubit>(
                NavigationService.navigatorKey.currentContext!,
                listen: false)
            .itemsCommon;

        printLoggerDev("commonLocationList cc: $commonLocationList");
        // เพิ่มข้อมูลเข้าไปใน list drop down สถานที่ทำงาน
        // listDropdownData
        for (var eleLocation in commonLocationList) {
          Future(() async {
            var lang = await prefsGetString(langSelected);

            printLoggerDev("eleLocation : $eleLocation , lang : $lang");
            var location_name = lang == 'th'
                ? eleLocation.locationThaiName
                : eleLocation.locationEngName;

            var itemLocation = {
              'name': location_name,
              'locationId': eleLocation.locationId
            };

            listDropdownData.add(itemLocation);

            printLoggerDev(
                "eleLocation commonLocationList itemLocation: $itemLocation");
          });
        }
      });
    });

    // * Load get form request travel
    if (widget.requestId > 0) {
      printLoggerDev("Get Forms Request");
      Future.delayed(const Duration(milliseconds: 200), () async {
        printLoggerDev("commonLocationList : $commonLocationList");

        // * Fetch load form request detail
        await fetchGetFormsTravelAllowanceCubit(requestId: widget.requestId);

        // Get forms items detil
        GetFormsTravelAllowanceModel formItemsDetail =
            _GetFormsTravelAllowanceCubit.formItemsDetail;

        printLoggerDev("formItemsDetail : $formItemsDetail");

        // * เซ็ทข้อมูล
        await setFormRequestItem(formItemsDetail);
      });
    } else {
      setState(() {
        loadingData = false;
      });
    }
  }

  @override
  void dispose() {
    // Clean up the focus node when the Form is disposed.

    super.dispose();
  }

  // * Dialog request e-form
  Future _showDialogRequestTravelAllowanceEform({
    required List<ItemTravelGetForm> listRequestFormItems,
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
              onPressed: () => Navigator.pop(context, false),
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
                        printLoggerDev(
                            "clickedBool save : ${save}, submit :${submit}");
                        printLoggerDev(
                            "clickedBool first : ${clickedBool}, requestId : ${requestId}");

                        if (clickedBool) {
                          setState(() {
                            clickedBool = false;
                          });

                          printLoggerDev("clickedBool in : ${clickedBool}, ");

                          List itemsTemp = [];
                          for (var item in listRequestFormItems) {
                            printLoggerDev(
                                "ItemTravelGetForm item : ${item.toJson()}");
                            itemsTemp.add(item.toJson());
                          }

                          if (requestId == 0) {
                            requestId = null;
                          }

                          // Save request
                          if (save) {
                            setState(() {
                              clickedBool = false;
                              // loading
                              // saveLoading = true;
                            });
                            // * Save form attendance
                            var params = {
                              "requestId": requestId,
                              "items": itemsTemp,
                              "remark": remark
                            };

                            printLoggerDev("Save form : ${jsonEncode(params)}");

                            // * Save form attendance to api
                            await EFormThreads()
                                .saveFormTravelAllowance(params: params)
                                .then((value) async {
                              // Open one click alert
                              setState(() {
                                clickedBool = true;
                              });
                            });

                            // ignore: use_build_context_synchronously
                            Navigator.of(context).pop(true);
                          }

                          if (submit) {
                            // * open loading
                            // * Confirm loading
                            setState(() {
                              confirmLoading = true;
                            });
                            printLoggerDev("submit : $submit");
                            // * Submit params form attendance
                            var params = {
                              "requestId": requestId,
                              "items": itemsTemp,
                              "remark": remark
                            };

                            printLoggerDev(
                                "Submit form : ${jsonEncode(params)}");

                            // * Submit form attendance to api
                            await EFormThreads()
                                .submitFormTravelAllowance(params: params)
                                .then((value) {
                              // Reload data
                              fetchTravelAllowanceRequestFormsCubit(
                                  firstLoad: true);
                              // Open one click alert
                              setState(() {
                                clickedBool = true;
                                confirmLoading = false;
                              });
                              // Navigator.of(context).pop();
                            });

                            // ignore: use_build_context_synchronously
                            Navigator.of(context).pop(true);
                          }
                        } else {
                          // Navigator.of(context).pop();
                        }

                        // if (res) {}
                      }
                    : null,
                child: Text(
                  context.t.confirm,
                  style: clickedBool
                      ? TextStyle(color: mainColor)
                      : TextStyle(color: Colors.grey),
                )),
          ],
        );
      }),
    );
  }

  // * Set form request item
  Future<void> setFormRequestItem(
      GetFormsTravelAllowanceModel formItemsDetail) async {
    printLoggerDev(
        "setFormRequestItem formItemsDetail : ${formItemsDetail.toRawJson()}");
    setState(() {
      // * Set loading data
      loadingData = false;
      // * Add travel allowance detail
      listRequestFormItems.addAll(formItemsDetail.items ?? []);

      printLoggerDev(
          "setFormRequestItem formItemsDetail listRequestFormItems : ${listRequestFormItems}");
    });
  }

  // * รีเซ็ทค่า input
  _setDefaultValue() {
    setState(() {
      // * จำนวนวัน
      textTotalDayController.text = "";
      // * ค่าเบี้ยเลี้ยง/วัน
      textAllowanceController.text = "";
      // * รายการ
      // textSubject.text = requestDetailItem.subject.toString();
      // * วัตถุประสงค์ในการเดินทาง
      textareaPurpose.text = "";
      // * หมายเหตุ
      textRemark.text = "";

      // * เลือกสถานที่ทำงาน
      selectedDefault =
          NavigationService.navigatorKey.currentContext!.t.chooseWorkplace;
      selectedDefaultId = 0;

      // วันที่ไปและวันที่กลับ
      // * วันที่ไป
      DateTime departureDate = DateTime.now();
      // * วันที่กลับ
      DateTime returnDate = DateTime.now();

      // * วันที่ไป
      _initialDateRequestStartDate = departureDate;
      displayDateStart = formatterddMMyyyyHelper(_initialDateRequestStartDate);
      _lastDateRequestStartDate = returnDate;

      // * วันที่กลับ
      _initialDateRequestEndDate = returnDate;
      _firstDateRequestEndDate = returnDate;
      displayDateEnd = formatterddMMyyyyHelper(_initialDateRequestEndDate);
    });
  }

  // * เซ็ทค่า input
  _setRequestValue({required ItemTravelGetForm requestDetailItem}) {
    printLoggerDev("requestDetailItem : ${requestDetailItem.toJson()}");
    setState(() {
      // * จำนวนวัน
      textTotalDayController.text = requestDetailItem.days.toString();
      // * ค่าเบี้ยเลี้ยง/วัน
      textAllowanceController.text = requestDetailItem.allowance.toString();
      // * รายการ
      textSubject.text = requestDetailItem.subject.toString();
      // * วัตถุประสงค์ในการเดินทาง
      textareaPurpose.text = requestDetailItem.purpose ?? "";
      // * หมายเหตุ
      textRemark.text = requestDetailItem.remark ?? "";
      // * สถานที่ทำงานอื่น
      textPlaceOtherController.text = requestDetailItem.location ?? "";

      // * เลือกสถานที่ทำงาน
      Future.delayed(const Duration(milliseconds: 400), () {
        List outputList = listDropdownData
            .where((o) => o['locationId'] == requestDetailItem.locationId)
            .toList();
        if (outputList.isNotEmpty) {
          setState(() {
            // selectedDefault = "โรงงานสาขา70";
            selectedDefault = outputList[0]["name"];
            selectedDefaultId = requestDetailItem.locationId ?? 0;

            if (selectedDefaultId! < 0) {
              placeOtherBool = true;
            } else {
              placeOtherBool = false;
            }
          });
        }
      });

      // วันที่ไปและวันที่กลับ
      // * วันที่ไป
      DateTime departureDate =
          requestDetailItem.departureDate ?? DateTime.now();
      // * วันที่กลับ
      DateTime returnDate = requestDetailItem.returnDate ?? DateTime.now();

      // * วันที่ไป
      _initialDateRequestStartDate = departureDate;
      displayDateStart = formatterddMMyyyyHelper(_initialDateRequestStartDate);
      _lastDateRequestStartDate = returnDate;

      // * วันที่กลับ
      printLoggerDev("returnDate : $returnDate");
      _initialDateRequestEndDate = returnDate;
      _firstDateRequestEndDate = returnDate;
      displayDateEnd = formatterddMMyyyyHelper(_initialDateRequestEndDate);
    });
  }

  _onRefresh() async {
    // Fetch api load travel allowance
    // BlocProvider.of<LeaveCubit>(NavigationService.navigatorKey.currentContext!,
    //         listen: false)
    //     .loadLeave(refresh: true);
    await Future.delayed(Duration(milliseconds: 1000));

    print("_onRefresh : _onRefresh");
    _refreshController.refreshCompleted();
    _refreshController.loadComplete();
  }

  _onLoading() async {
    // Fetch api load travel allowance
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

  Widget _boxItemDetailWidget(
      {required ItemTravelGetForm requestDetailItem, required index}) {
    DateTime? departureDate = requestDetailItem.departureDate;
    DateTime? returnDate = requestDetailItem.returnDate;

    var departureDateText =
        departureDate != null ? formatterddMMyyyyHelper(departureDate) : "";
    var returnDateText =
        returnDate != null ? formatterddMMyyyyHelper(returnDate) : "";

    // * วันที่
    var dateText = "$departureDateText - $returnDateText";
    // * จำนวนวัน
    var days = requestDetailItem.days;
    var daysText = "$days ${context.t.days}";
    // * ค่าเบี้ยเลี้ยง
    var allowance = requestDetailItem.allowance ?? 0.0;
    var total = requestDetailItem.total.toString();
    var sequenceText = requestDetailItem.sequence.toString();

    var totalText = "$total ${context.t.baht}";
    var allowanceText = "${allowance.toStringAsFixed(2)} ${context.t.baht}";

    // * สถานที่ไปทำงาน
    var locationName = requestDetailItem.location ?? "";

    // * วัตถุประสงค์ในการเดินทาง
    var subjectText = requestDetailItem.subject ?? "";
    var purposeText = requestDetailItem.purpose ?? "";

    // * หมายเหตุ
    var remarkText = requestDetailItem.remark ?? "";

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: mainColor),
        borderRadius: BorderRadius.all(Radius.circular(5.0)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        // * Open Request
        child: InkWell(
          onTap: () {
            _setRequestValue(requestDetailItem: requestDetailItem);

            /// Create work detail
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
              // วันที่
              // const SizedBox(height: 10),
              Row(
                children: [
                  SizedBox(
                    width: 80.0,
                    child: Text(
                      context.t.dateTxt,
                      style: const TextStyle(color: mainColor, fontSize: 10.0),
                    ),
                  ),
                  const SizedBox(width: 5.0),
                  Text(
                    dateText,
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
                      context.t.numberOfDays,
                      style: const TextStyle(color: mainColor, fontSize: 10.0),
                    ),
                  ),
                  const SizedBox(width: 5.0),
                  Text(
                    daysText,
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
                      context.t.travelAllowance,
                      style: const TextStyle(color: mainColor, fontSize: 10.0),
                    ),
                  ),
                  const SizedBox(width: 5.0),
                  Text(
                    allowanceText,
                    style: TextStyle(fontSize: 10.0),
                  ),
                ],
              ),

              // สถานที่ไปทำงาน
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 80.0,
                    child: Text(
                      context.t.placeToWork,
                      style: TextStyle(color: mainColor, fontSize: 10.0),
                    ),
                  ),
                  const SizedBox(width: 5.0),
                  Flexible(
                    child: Container(
                      height: 30.0,
                      constraints: const BoxConstraints(
                        maxWidth: 350,
                      ),
                      child: Text(
                        locationName,
                        style: const TextStyle(fontSize: 10.0),
                        maxLines: 2,
                        softWrap: true,
                      ),
                    ),
                  ),
                ],
              ),

              // รายการ
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 80.0,
                    child: Text(
                      context.t.listText,
                      style: const TextStyle(color: mainColor, fontSize: 10.0),
                    ),
                  ),
                  const SizedBox(width: 5.0),
                  Flexible(
                    child: Container(
                      // height: 50.0,
                      constraints: const BoxConstraints(
                        maxWidth: 350,
                      ),
                      child: Text(
                        subjectText,
                        style: const TextStyle(fontSize: 10.0),
                        softWrap: true,
                      ),
                    ),
                  ),
                ],
              ),

              // * วัตถุประสงค์ในการเดินทาง
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 80.0,
                    child: Text(
                      context.t.purposeOfTravel,
                      style: const TextStyle(color: mainColor, fontSize: 10.0),
                    ),
                  ),
                  const SizedBox(width: 5.0),
                  Flexible(
                    child: Container(
                      // height: 50.0,
                      constraints: const BoxConstraints(
                        maxWidth: 350,
                      ),
                      child: Text(
                        purposeText,
                        style: const TextStyle(fontSize: 10.0),
                        softWrap: true,
                        maxLines: 3,
                      ),
                    ),
                  ),
                ],
              ),

              // * หมายเหตุ
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 80.0,
                    child: Text(
                      context.t.remark,
                      style: const TextStyle(color: mainColor, fontSize: 10.0),
                    ),
                  ),
                  const SizedBox(width: 5.0),
                  Flexible(
                    child: Container(
                      // height: 50.0,
                      constraints: const BoxConstraints(
                        maxWidth: 350,
                      ),
                      child: Text(
                        remarkText,
                        style: const TextStyle(fontSize: 10.0),
                        softWrap: true,
                        maxLines: 3,
                      ),
                    ),
                  ),
                ],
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
              // _displayWorkDateDetail = formatterddMMyyyyHelper(date);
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
          initialDate: isFirst
              ? _initialDateRequestStartDate
              : _initialDateRequestEndDate,
          firstDate:
              isFirst ? _firstDateRequestStartDate : _firstDateRequestEndDate,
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
                // * วันที่กลับ
                _firstDateRequestEndDate = date;
              } else {
                displayDateEnd = formatterddMMyyyyHelper(date);
                _lastDateRequestStartDate = date;
                // * วันที่กลับ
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
                                        child: Text(context.t.departureDate,
                                            style: textStyleWorkDetail),
                                      ),
                                      _boxCalendarWidget(displayDateStart, true)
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
                                        child: Text(context.t.returnDate,
                                            style: textStyleWorkDetail),
                                      ),
                                      _boxCalendarWidget(displayDateEnd, false)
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
                                // สถานที่ไปทำงาน
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                                  child: Text(context.t.placeToWork,
                                      style: textStyleWorkDetail),
                                ),
                                SizedBox(
                                  width: double.infinity,
                                  height: 40.0,
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton2<String>(
                                      isExpanded: true,
                                      hint: Row(
                                        children: [
                                          const Icon(
                                            Icons.list,
                                            size: 16,
                                            color: Colors.black,
                                          ),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(
                                              context.t.placeToWork,
                                              style: const TextStyle(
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
                                        printLoggerDev(
                                            "listDropdownData value : $value");

                                        List outputList = listDropdownData
                                            .where((o) => o['name'] == value)
                                            .toList();

                                        printLoggerDev(
                                            "listDropdownData selectedDefault outputList : $outputList");

                                        var id = outputList[0]['locationId'];
                                        printLoggerDev(
                                            "listDropdownData selectedDefault listDropdownData : $listDropdownData");

                                        printLoggerDev(
                                            "listDropdownData selectedDefaultId listDropdownData outputList: $outputList , id : $id");

                                        setState(() {
                                          selectedDefault = value;
                                          selectedDefaultId = id;

                                          if (id < 0) {
                                            placeOtherBool = true;
                                          } else {
                                            placeOtherBool = false;
                                            textPlaceOtherController.text = "";
                                          }
                                        });
                                      },
                                      buttonStyleData: ButtonStyleData(
                                        height: 30,
                                        width: 160,
                                        padding: const EdgeInsets.only(
                                            left: 14, right: 14),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border: placeWorkFocus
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
                                        width: 280,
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
                                    context.t.chooseAnotherLocation,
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
                                    context.t.listText,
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
                                width: 140.0,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 6),
                                      child: Text(context.t.numberOfDays,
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
                                        context.t.allowanceDay,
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
                                    '${context.t.purposeOfTravel} *',
                                    style: textStyleWorkDetail,
                                  ),
                                  SizedBox(height: 5.0),
                                  TextField(
                                    // purposeFocus
                                    controller: textareaPurpose,
                                    autofocus: autofocus,
                                    keyboardType: TextInputType.multiline,
                                    maxLength: null,
                                    maxLines: 2,
                                    decoration: InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: purposeFocus
                                            ? const BorderSide(
                                                width: 3, color: mainColor)
                                            : const BorderSide(
                                                width: 1,
                                                color: Color(
                                                    0xffD6D6D6)), //<-- SEE HERE
                                      ),
                                      border: const OutlineInputBorder(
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
                                  controller: textRemark,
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
                        List outputList = listDropdownData
                            .where((o) => o['locationId'] < 0)
                            .toList();

                        int? locationId = selectedDefaultId ?? 0;

                        // * วันที่ไป
                        String departureDate =
                            formatterServerHelper(_initialDateRequestStartDate);
                        // * วันที่กลับ
                        String returnDate =
                            formatterServerHelper(_initialDateRequestEndDate);
                        String subject = textSubject.text;
                        String remark = textRemark.text;
                        String purpose = textareaPurpose.text;
                        int days = int.parse(textTotalDayController.text);
                        double allowance =
                            double.parse(textAllowanceController.text);

                        String location = locationId > 0
                            ? selectedDefault ?? ''
                            : textPlaceOtherController.text;

                        if (textareaPurpose.text.isNotEmpty &&
                            locationId != 0) {
                          if (createItemRequestDetail) {
                            // * Create item request

                            var jsonEForm = {
                              "id": listRequestFormItems.length,
                              "departureDate": departureDate,
                              "returnDate": returnDate,
                              "locationId": selectedDefaultId,
                              "location": location,
                              "subject": "เบิกค่าเบี้ยเลี้ยง",
                              "purpose": purpose,
                              "days": days,
                              "allowance": allowance,
                              "total": 0.0,
                              "remark": remark,
                              "sequence": 0
                            };

                            // * Add request item
                            // * การเพิ่ม Request
                            listRequestFormItems
                                .add(ItemTravelGetForm.fromJson(jsonEForm));

                            // * เรียกค่าตั้งต้น
                            _setDefaultValue();
                          } else {
                            // * Update item request

                            var jsonEForm = {
                              "id": updateIndexId,
                              "departureDate": departureDate,
                              "returnDate": returnDate,
                              "locationId": selectedDefaultId,
                              "location": location,
                              "subject": "เบิกค่าเบี้ยเลี้ยง",
                              "purpose": purpose,
                              "days": days,
                              "allowance": allowance,
                              "total": 0.0,
                              "remark": remark,
                              "sequence": 0
                            };

                            printLoggerDev("jsonEForm : update : $jsonEForm");

                            setState(() {
                              // Update request item
                              listRequestFormItems[updateIndexId] =
                                  ItemTravelGetForm.fromJson(jsonEForm);
                            });
                          }

                          // * Area create work detail and floating button
                          Future.delayed(Duration(milliseconds: 800), () {
                            setState(() {
                              isCreateWorkDetail = false;
                              floatingActionButtonShow = true;
                            });
                          });

                          setState(() {
                            placeWorkFocus = false;
                            purposeFocus = false;
                          });
                        } else {
                          printLoggerDev(
                              "outputList locationId  : $locationId");
                          printLoggerDev("Purpose  : ${textareaPurpose.text}");
                          // setState(() {
                          //   autofocus = true;
                          // });
                          setState(() {
                            if (locationId == 0) {
                              placeWorkFocus = true;
                            }

                            if (textareaPurpose.text.isEmpty) {
                              purposeFocus = true;
                            }
                          });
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

  // จำนวนวัน
  Widget textFormFieldTotalDayWidget() {
    return TextFormField(
      controller: textTotalDayController,
      keyboardType: TextInputType.number,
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
      keyboardType: TextInputType.number,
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
      // initialValue: "เบิกค่าเบี้ยเลี้ยง",
      readOnly: true,
      controller: textSubject,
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

  // * Request detail item
  Widget requestDetailItem({key}) {
    ItemTravelGetForm requestDetailItem = listRequestFormItems[key];
    // printLoggerDev("requestDetailItem : $requestDetailItem");
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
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
          //     closeOnCancel: true,
          //     confirmDismiss: () async {
          //       // * Show Dialog Delete
          //       return await showDialogDelete();
          //     },
          //     onDismissed: () {}),
          children: [
            Builder(builder: (context) {
              // Slidable Controller
              final slidableController = Slidable.of(context);
              return SlidableAction(
                autoClose: false,
                onPressed: (BuildContext conext) async {
                  // * Show Dialog Delete
                  // return await showDialogDelete();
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
                },
                backgroundColor: Color(0xFFFE4A49),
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
    );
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
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Title and body
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // List Detail
                      const SizedBox(height: 10.0),
                      Text(
                        context.t.travelExpenseDisbursementList,
                      ),
                      Container(
                        // height: 250,
                        child: Flexible(
                          child: Stack(
                            children: [
                              Container(
                                child: SmartRefresher(
                                  enablePullDown: true,
                                  enablePullUp: false,
                                  controller: _refreshController,
                                  onRefresh: _onRefresh,
                                  onLoading: _onLoading,
                                  child: SlidableAutoCloseBehavior(
                                    closeWhenOpened: true,
                                    child: ListView.builder(
                                        padding: const EdgeInsets.fromLTRB(
                                            0.0, 0.0, 0.0, 0.0),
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
                        ),
                      ),
                    ],
                  ),
                ),

                // button save and submit
                SizedBox(
                    height: 50,
                    // margin: EdgeInsets.only(bottom: 10),
                    child: widget.statusId != 105
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              // * Button save
                              SizedBox(
                                width: 140,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    printLoggerDev(
                                        "Save widget.requestId: ${widget.requestId}");
                                    // * Save dialog
                                    await _showDialogRequestTravelAllowanceEform(
                                            listRequestFormItems:
                                                listRequestFormItems,
                                            requestId: widget.requestId,
                                            save: true)
                                        .then((value) async {
                                      // * เป็น true close
                                      if (value) {
                                        // * open loading
                                        setState(() {
                                          loading = true;
                                        });

                                        await Future.delayed(
                                            Duration(milliseconds: 1000),
                                            () {});

                                        // * close loading
                                        setState(() {
                                          loading = false;
                                        });
                                        // * Fetch refresh data
                                        fetchTravelAllowanceRequestFormsCubit(
                                            refresh: true);

                                        if (widget.requestId == 0) {
                                          Navigator.of(context).pop();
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
                                width: 140,
                                child: ElevatedButton(
                                  onPressed: listRequestFormItems.isNotEmpty
                                      ? () async {
                                          // * Submit dialog
                                          await _showDialogRequestTravelAllowanceEform(
                                            listRequestFormItems:
                                                listRequestFormItems,
                                            requestId: widget.requestId,
                                            submit: true,
                                          ).then((value) async {
                                            if (value) {
                                              Navigator.of(context).pop();
                                              // if (widget.requestId == 0) {
                                              //   Navigator.of(context).pop();
                                              // }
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
                        : const SizedBox())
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
                      // * Set default
                      // * เรียกค่าตั้งต้น
                      _setDefaultValue();

                      /// Create work detail
                      setState(() {
                        isCreateWorkDetail = true;
                        // Floating action button show
                        floatingActionButtonShow = false;
                        // * ถ้า Create จะเป็น true หรือ Update เป็น false
                        createItemRequestDetail = true;
                      });
                    },
                    child: const Icon(Icons.add, color: Colors.white, size: 28),
                  ),
                )
              : null
          : null,
    );
  }
}
