import 'package:easy_loading_button/easy_loading_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../common/constants/colors.dart';
import '../../common/helper/formatter_date_helper.dart';
import '../../common/helper/lang_helper.dart';
import '../../common/key_pref.dart';
import '../../common/tools/prefs_tools.dart';
import '../../gen/strings.g.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';
import '../otp/otp_screen.dart';
import '../widget/tools/show_snack_bar_widget.dart';

class KYCScreen extends StatefulWidget {
  const KYCScreen({super.key});

  @override
  State<KYCScreen> createState() => _KYCScreenState();
}

class _KYCScreenState extends State<KYCScreen> {
  bool isEmployeeIdValid(String employeeId) => employeeId.isNotEmpty;
  bool isIdCardValid(String idCard) => idCard.isNotEmpty;

  TextEditingController employeeController = TextEditingController();
  TextEditingController idCardController = TextEditingController();

  String? MSG_INVALID_EMPLOYEE_ID = "ห้ามเป็นค่าว่าง Employee Id";
  String? MSG_INVALID_IDCARD = "ห้ามเป็นค่าว่าง Id Card";

  // วันที่เริ่มทำงาน
  DateTime startDateInit = DateTime.now();
  DateTime firstDateInit =
      DateTime(DateTime.now().year - 60); // กำหนดไว้ไม่เกิน 60 ปี
  DateTime lastDateInit = DateTime.now();

  // วัน/เดือน/ปี
  DateTime startDateIdCardInit = DateTime.now();
  DateTime firstDateIdCardInit =
      DateTime(DateTime.now().year - 60); // กำหนดไว้ไม่เกิน 60 ปี
  DateTime lastDateIdCardInit = DateTime.now();

  String startDateStr = ""; //วันที่เริ่มทำงาน
  String startDateIdCardStr = ""; //วัน/เดือน/ปี idcard

  Widget? flagDisplay = const SizedBox();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // Start date string
    setState(() {
      startDateStr = formatterddMMyyyyHelper(startDateInit);
      startDateIdCardStr = formatterddMMyyyyHelper(startDateIdCardInit);
    });

    Future.delayed(const Duration(milliseconds: 100), () async {
      // Obtain shared preferences.
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      // Try reading data from the 'action' key. If it doesn't exist, returns null.
      final String _langSelected = prefs.getString(langSelected) ?? '';

      print("_langSelected get from prefs: ${_langSelected}");

      if (_langSelected.isNotEmpty) {
        /// Selected languge.
        ///
        setState(() {
          flagDisplay = flagDisplayKYCWidget(_langSelected);
        });
      } else {
        setState(() {
          flagDisplay = flagDisplayKYCWidget('en');
        });
      } // Prints after 1 second.
    });
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is disposed.
    employeeController.dispose();
    idCardController.dispose();
    super.dispose();
  }

  Widget _boxCalendarWidget(text, isFirst) {
    return InkWell(
      onTap: () {
        // print('DateTime.now().year : ${DateTime.now().year}');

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
          initialDate: isFirst ? startDateInit : startDateIdCardInit,
          firstDate: isFirst ? firstDateInit : firstDateIdCardInit,
          lastDate: isFirst ? lastDateInit : lastDateIdCardInit,
          // headerColor: mainColor,
          // selectedMonthBackgroundColor: mainColor,
          // unselectedMonthTextColor: mainColor,
        ).then((date) async {
          if (date != null) {
            // For set date string
            setState(() {
              if (isFirst) {
                // วันเริ่มทำงาน
                startDateInit = date;
                startDateStr = formatterddMMyyyyHelper(date);
              } else {
                // วันเกิด
                startDateIdCardInit = date;
                startDateIdCardStr = formatterddMMyyyyHelper(date);
              }
            });
          }
        });
      },
      child: Container(
        width: 150.0,
        padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffDCE6F7)),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text, style: TextStyle(fontSize: 12.0)),
            Icon(FontAwesomeIcons.calendar, color: mainColor)
          ],
        ),
      ),
    );
  }

  Widget employeeBoxWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // รหัสพนักงาน
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.t.employeeId,
                style: TextStyle(color: mainColor),
              ),
              SizedBox(height: 5.0),
              Container(
                width: 200.0,
                child: TextFormField(
                  controller: employeeController,
                  onSaved: (String? value) {
                    debugPrint('username onSaved "$value"');
                  },
                  validator: (_) {
                    // return null;
                    if (isEmployeeIdValid(_!))
                      return null;
                    else
                      return MSG_INVALID_EMPLOYEE_ID;
                  },
                  textAlign: TextAlign.start,
                  textAlignVertical: TextAlignVertical.center,
                  style: const TextStyle(
                    fontSize: 12.0,
                    color: Colors.black,
                  ),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 15.0, horizontal: 10.0),
                    filled: true,
                    hintStyle: const TextStyle(
                      color: Color.fromARGB(255, 250, 149, 149),
                    ),
                    hintText: context.t.enterEmployeeID,
                    fillColor: Colors.white,
                    isCollapsed: true,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        width: 1,
                        color: Color(0xffDCE6F7),
                      ),
                      borderRadius: BorderRadius.circular(10.0), //<-- SEE HERE
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        width: 1,
                        color: Color(0xffDCE6F7),
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        width: 2,
                        color: Colors.red,
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    errorStyle: const TextStyle(
                      fontSize: 14.0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 20.0),
        // วันที่เริ่มทำงาน
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.t.workStartDate,
                style: TextStyle(color: mainColor),
              ),
              SizedBox(height: 5.0),
              Container(
                width: 200.0,
                child: _boxCalendarWidget(startDateStr, true),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget idcardBoxWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // เลขบัตรประชาชน
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.t.iDCardNumber,
                style: TextStyle(color: mainColor),
              ),
              SizedBox(height: 5.0),
              Container(
                width: 200.0,
                child: TextFormField(
                  controller: idCardController,
                  onSaved: (String? value) {
                    debugPrint('username onSaved "$value"');
                  },
                  validator: (_) {
                    if (isIdCardValid(_!))
                      return null;
                    else
                      return MSG_INVALID_IDCARD;
                  },
                  textAlign: TextAlign.start,
                  textAlignVertical: TextAlignVertical.center,
                  style: const TextStyle(
                    fontSize: 12.0,
                    color: Colors.black,
                  ),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 15.0, horizontal: 10.0),
                    filled: true,
                    hintStyle: const TextStyle(
                      color: Color.fromARGB(255, 250, 149, 149),
                    ),
                    hintText: context.t.enterIDCardNumber,
                    fillColor: Colors.white,
                    isCollapsed: true,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        width: 1,
                        color: Color(0xffDCE6F7),
                      ),
                      borderRadius: BorderRadius.circular(10.0), //<-- SEE HERE
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        width: 1,
                        color: Color(0xffDCE6F7),
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        width: 2,
                        color: Colors.red,
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    errorStyle: const TextStyle(
                      fontSize: 14.0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(width: 20.0),

        // วัน/เดือน/ปี
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.t.dayMonthYear,
                style: TextStyle(color: mainColor),
              ),
              SizedBox(height: 5.0),
              Container(
                width: 200.0,
                child: _boxCalendarWidget(startDateIdCardStr, false),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Confirm dialog widget
  Widget confirmDialogWdget() {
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
                              // isFilter = false;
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
                    // Button
                    Container(
                      // padding: EdgeInsets.symmetric(horizontal: 20),
                      margin: EdgeInsets.only(bottom: 10),
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          // setState(() {
                          //   isFilter = false;

                          //   // Fetch load task type
                          //   _TaskIdCubit.loadTasks(
                          //     hasFilter: true,
                          //     taskType: int.parse(selectedTaskType.toString()),
                          //     statusIds: statusList,
                          //     startDate: startDate,
                          //     endDate: endDate,
                          //   );
                          // });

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
    return Stack(
      children: [
        Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            // leading: SizedBox(),
            flexibleSpace: const Image(
              image: AssetImage('assets/images/header_big.png'),
              fit: BoxFit.cover,
            ),
            title: Text(
              "KYC",
              style: TextStyle(fontSize: 16.0),
            ),
            centerTitle: true,
            backgroundColor: const Color.fromARGB(0, 70, 42, 42),
            elevation: 0.0,
            actions: [
              // เปลี่ยนภาษา
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: PopupMenuButton(
                    // add icon, by default "3 dot" icon
                    icon: flagDisplay,
                    itemBuilder: (context) {
                      return [
                        PopupMenuItem<String>(
                          value: 'en',
                          child: flagImageDropdownWidget('en'),
                        ),
                        PopupMenuItem<String>(
                          value: 'th',
                          child: flagImageDropdownWidget('th'),
                        ),
                        PopupMenuItem<String>(
                          value: 'vn',
                          child: flagImageDropdownWidget('vn'),
                        ),
                        PopupMenuItem<String>(
                          value: 'lo',
                          child: flagImageDropdownWidget('lo'),
                        ),
                        PopupMenuItem<String>(
                          value: 'cb',
                          child: flagImageDropdownWidget('cb'),
                        ),
                        PopupMenuItem<String>(
                          value: 'mm',
                          child: flagImageDropdownWidget('mm'),
                        ),
                      ];
                    },
                    onSelected: (value) async {
                      print(
                          'AppLocale.values : ${AppLocale.en.languageCode.runtimeType} = seleceted value : ${value.toString()}');
                      // Obtain shared preferences.
                      final SharedPreferences prefs =
                          await SharedPreferences.getInstance();
                      // Save an String value to 'langSelected' key.
                      await prefs.setString(langSelected, value.toString());

                      /// Selected languge.
                      selectedLang(value);

                      setState(() {
                        flagDisplay = flagDisplayKYCWidget(value);
                      });
                    }),
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(context.t.employeeDetails),
                    const SizedBox(height: 30),
                    // รหัสพนักงาน
                    employeeBoxWidget(),
                    const SizedBox(height: 20),
                    // เลขบัตรประชาชน
                    idcardBoxWidget(),
                    const SizedBox(height: 20),
                    // Details
                    Text(
                      "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged",
                      style: TextStyle(color: Colors.grey, fontSize: 12.0),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
                // Buttom confirm
                Container(
                  margin: EdgeInsets.only(bottom: 20.0),
                  child: EasyButton(
                    idleStateWidget: Text(
                      context.t.confirm,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                    loadingStateWidget: const CircularProgressIndicator(
                      strokeWidth: 3.0,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.white,
                      ),
                    ),
                    useEqualLoadingStateWidgetDimension: true,
                    useWidthAnimation: false,
                    width: 280.0,
                    height: 40.0,
                    borderRadius: 40.0,
                    elevation: 2.0,
                    contentGap: 6.0,
                    buttonColor: buttonColor,
                    onPressed: () async {
                      // After [onPressed], it will trigger animation running backwards, from end to beginning
                      String? employeeId = employeeController.text;
                      String? idCard = idCardController.text;

                      // print('kyc employee : ${employee}');
                      // print('kyc idCard : ${idCard}');

                      FocusScope.of(context).requestFocus(new FocusNode());
                      // Test system
                      String username = employeeId;
                      String password = idCard;

                      await Future.delayed(
                          const Duration(milliseconds: 4000), () => 42);

                      if (employeeId.isEmpty && idCard.isEmpty) {
                        // ignore: use_build_context_synchronously
                        showDialog<String>(
                            // barrierColor: Colors.white38,
                            context: context,
                            builder: (BuildContext context) {
                              return Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius:
                                            BorderRadius.circular(20.0)),
                                    width: double.infinity,
                                    height: 250.0,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Text(
                                          context.t.incorrectInformation,
                                          style: const TextStyle(
                                            fontFamily: 'Prompt',
                                            fontWeight: FontWeight.bold,
                                            decoration: TextDecoration.none,
                                            fontSize: 18.0,
                                          ),
                                        ),
                                        Center(
                                          child: Text(
                                            context.t
                                                .pleaseFillInYourInformationCorrectly,
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                                fontFamily: 'Prompt',
                                                fontWeight: FontWeight.bold,
                                                decoration: TextDecoration.none,
                                                fontSize: 18.0,
                                                color: Colors.grey),
                                          ),
                                        ),
                                        Center(
                                          child: SizedBox(
                                            width: 300.0,
                                            child: ElevatedButton(
                                              onPressed: () {
                                                Navigator.of(context).pop();
                                              },
                                              style: ButtonStyle(
                                                  backgroundColor:
                                                      const MaterialStatePropertyAll(
                                                          mainColor),
                                                  shape:
                                                      MaterialStateProperty.all<
                                                          RoundedRectangleBorder>(
                                                    RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              18.0),
                                                    ),
                                                  )),
                                              child: Text(context.t.back),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            });
                      } else {
                        // Get fcm token from pref.
                        var fcmToken = await prefsGetString(fcmTokenPref);

                        // params
                        // * Production
                        // var params = {
                        //   "employeeCode": employeeId,
                        //   "personalId": idCard,
                        //   "startWorkDate":
                        //       "${formatteryyyyMMddHelper(startDateInit)} 00:00:00",
                        //   "birthDate":
                        //       "${formatteryyyyMMddHelper(startDateIdCardInit)} 00:00:00",
                        //   "deviceId": fcmToken,
                        // };

                        // * Test
                        var params = {
                          "employeeCode": "70161201002",
                          "personalId": "1655020598121",
                          "startWorkDate": "2016-12-01 00:00:00",
                          "birthDate": "1985-10-02 00:00:00",
                          "deviceId": fcmToken,
                        };

                        printLoggerDev("kyc_screen params : $params");

                        // kyc login threads.
                        EWorkFlowThreads()
                            .kycThreads(username, password, params: params)
                            .then((value) async {
                          // printLoggerDev("value : ${value}");
                          // showSnackBarWidget('Login value : ${value}');
                          // setState(() {
                          //   loadingBool = false;
                          // });
                        });

                        await Future.delayed(
                            const Duration(milliseconds: 2000), () => 42);
                      }

                      return () {
                        // Optional returns is returning a VoidCallback that will be called
                        // after the animation is stopped at the beginning.
                        // A best practice would be to do time-consuming task in [onPressed],
                        // and do page navigation in the returned VoidCallback.
                        // So that user won't missed out the reverse animation.
                      };
                    },
                  ),
                ),
              ],
            ),
          ),
        ),

        // Comfirm dialog
        // confirmDialogWdget()
      ],
    );
  }
}
