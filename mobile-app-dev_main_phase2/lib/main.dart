import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_app_badger/flutter_app_badger.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/cubit/competency_list/competency_list_cubit.dart';
import 'package:hi_tech_app/cubit/competency_type/competency_type_cubit.dart';
import 'package:hi_tech_app/cubit/eform/approver/search_self_task/cubit/search_self_task_cubit.dart';
import 'package:hi_tech_app/cubit/leave_permission/leave_permission_cubit.dart';
import 'package:hi_tech_app/cubit/leave_shift/leave_shift_cubit.dart';
import 'package:hi_tech_app/cubit/leave_type/leave_type_cubit.dart';
import 'package:hi_tech_app/cubit/otp/otp_cubit.dart';
import 'package:hi_tech_app/screen/splash_screen.dart';
import 'package:hi_tech_app/service_locator.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:slang/slang.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'common/helper/lang_helper.dart';
import 'common/key_pref.dart';
import 'common/tools/hive_tools.dart';
import 'common/tools/prefs_tools.dart';
import 'cubit/attendance_history/attendance_history_cubit.dart';
import 'cubit/attendance_summary/attendance_summary_cubit.dart';
import 'cubit/eform/common_location_list/cubit/common_location_list_cubit.dart';
import 'cubit/eform/get_approver/cubit/get_approver_cubit.dart';
import 'cubit/eform/time_attendance_forms/get_forms_attendance/cubit/get_forms_time_attendance_cubit.dart';
import 'cubit/eform/time_attendance_forms/time_attendance_forms_cubit.dart';
import 'cubit/eform/travel_allowance_forms/cubit/travel_allowance_forms_cubit.dart';
import 'cubit/eform/travel_allowance_forms/get_forms_travel_allowance/cubit/get_forms_travel_allowance_cubit.dart';
import 'cubit/kpisType/kpis_type_cubit.dart';
import 'cubit/kpis_list/kpis_list_cubit.dart';
import 'cubit/leave/leave_cubit.dart';
import 'cubit/leave_detail/leave_detail_cubit.dart';
import 'cubit/leave_history/leave_history_cubit.dart';
import 'cubit/leave_history_month_list/leave_history_month_list_cubit.dart';
import 'cubit/leave_timeline/leave_timeline_cubit.dart';
import 'cubit/nine_box/nine_box_cubit.dart';
import 'cubit/nine_box_id/nine_box_id_cubit.dart';
import 'cubit/notification/cubit/nofication_list_cubit.dart';
import 'cubit/pincode_login/cubit/pincode_login_cubit.dart';
import 'cubit/pms/pms_cubit.dart';
import 'cubit/profile/profile_cubit.dart';
import 'cubit/task_home/task_home_cubit.dart';
import 'cubit/task_id/task_id_cubit.dart';
import 'gen/strings.g.dart';
import 'repositories/pincode/pincode_repository.dart';
import 'services/firebase/firebase_remote_config_service.dart';
import 'services/firebase/main.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // เพิ่มการเรียก http global สำหรับ cert
  Future.delayed(const Duration(seconds: 0), () async {
    if (Platform.isAndroid) {
      var androidInfo = await DeviceInfoPlugin().androidInfo;
      var sdkInt = androidInfo.version.sdkInt;
      if (sdkInt <= 24) {
        ByteData data =
            await PlatformAssetBundle().load('assets/ca/lets-encrypt-r3.pem');
        SecurityContext.defaultContext
            .setTrustedCertificatesBytes(data.buffer.asUint8List());
      }
    }
  });

  // Run init firebase
  await runFlutterNotifications();

  // Firebase config service.
  Future.delayed(const Duration(milliseconds: 200), () async {
    await FirebaseRemoteConfigService().initialize();
  });

  runApp(const MyApp());
  // runApp(
  //   DevicePreview(
  //     enabled: false,
  //     tools: [
  //       ...DevicePreview.defaultTools,
  //       // const CustomPlugin(),
  //     ],
  //     builder: (context) => const MyApp(),
  //   ),
  // );

  Future.delayed(const Duration(milliseconds: 200), () async {
    // await prefsSetBool(notificationBackgroundPref, false);
    // * set pref notification background
    bool threadsNotificationBackground =
        await prefsGetNewBool(notificationBackgroundPref);
    print("Threads Notification Background xxx ");
    print("Threads Notification Background : ${threadsNotificationBackground}");
  });

  /// Check selected language.
  Future.delayed(const Duration(milliseconds: 500), () async {
    // Here you can write your code
    // Obtain shared preferences.
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    // Try reading data from the 'action' key. If it doesn't exist, returns null.
    final String _langSelected = prefs.getString(langSelected) ?? '';

    print("_langSelected get from prefs: ${_langSelected}");

    print("AppLocale.values : ${AppLocale.values}");

    if (_langSelected.isNotEmpty) {
      /// Selected languge.
      selectedLang(_langSelected);
    }
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // * ตั้งค่าไม่ให้หมุนจอ
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    // Register bloc provider.
    return MultiBlocProvider(
      providers: [
        // * แสดง Task ในหน้า Home
        BlocProvider<TaskHomeCubit>(
          create: (context) => TaskHomeCubit(),
        ),
        // * แสดง Task list ในหน้า Task
        BlocProvider<TaskIdCubit>(
          create: (context) => TaskIdCubit(),
        ),
        // * เรียก Profile แสดงในหน้า Personal Info
        // * แสดงรูปในส่วนของ APP Bar
        BlocProvider<ProfileCubit>(
          create: (context) => ProfileCubit(),
        ),
        // * แสดงใน Attendance Summary ในหน้า Personal
        BlocProvider<AttendanceSummaryCubit>(
          create: (context) => AttendanceSummaryCubit(),
        ),
        // * แสดงใน PMS ในหน้า Personal
        BlocProvider<PmsCubit>(
          create: (context) => PmsCubit(),
        ),
        // * แสดงใน Performance ในหน้า Personal
        // * แสดง KPIs list
        BlocProvider<KpisListCubit>(
          create: (context) => KpisListCubit(),
        ),
        // * แสดงใน Performance ในหน้า Personal
        // * แสดง KPIs type
        BlocProvider<KpisTypeCubit>(
          create: (context) => KpisTypeCubit(),
        ),
        // * แสดงใน 9box ในหน้า Personal
        // * แสดง List select box
        BlocProvider<NineBoxCubit>(
          create: (context) => NineBoxCubit(),
        ),
        // * แสดงใน 9box ในหน้า Personal
        // * แสดง 9box detail
        BlocProvider<NineBoxIdCubit>(
          create: (context) => NineBoxIdCubit(),
        ),
        // * แสดงใน Potentail ในหน้า Personal
        // * แสดง Competency type
        BlocProvider<CompetencyTypeCubit>(
          create: (context) => CompetencyTypeCubit(),
        ),
        // * แสดงใน Potentail ในหน้า Personal
        // * แสดง Competency list
        BlocProvider<CompetencyListCubit>(
          create: (context) => CompetencyListCubit(),
        ),

        // * แสดงใน Time Attendace
        BlocProvider<AttendanceHistoryCubit>(
          create: (context) => AttendanceHistoryCubit(),
        ),

        // * แสดงใน Leave online ในหน้า HR
        // * แสดง Leave online list.
        // * for search leave.
        BlocProvider<LeaveCubit>(
          create: (context) => LeaveCubit(),
        ),
        // * แสดงใน Leave online ในหน้า HR
        // * ประเภทการชองการลา เช่น ลาป่วย ลากิจ
        // * Create leave และ Filter leave
        BlocProvider<LeaveTypeCubit>(
          create: (context) => LeaveTypeCubit(),
        ),
        // * แสดงใน Leave online ในหน้า HR
        // * แสดง Shift name และ Start time / End time
        BlocProvider<LeaveShiftCubit>(
          create: (context) => LeaveShiftCubit(),
        ),
        // * แสดงใน Leave online ในหน้า HR
        // * แสดง Time hour และ Total time day
        BlocProvider<LeavePermissionCubit>(
          create: (context) => LeavePermissionCubit(),
        ),
        // * แสดงใน Leave online ในหน้า HR
        // * แสดง Graph bar.
        BlocProvider<LeaveHistoryCubit>(
          create: (context) => LeaveHistoryCubit(),
        ),
        // * แสดงใน Leave online ในหน้า HR
        // * แสดง Graph bar detail.
        BlocProvider<LeaveHistoryMonthListCubit>(
          create: (context) => LeaveHistoryMonthListCubit(),
        ),
        // * แสดงใน Leave online detatil ในหน้า HR
        // * แสดง Leave detail
        BlocProvider<LeaveDetailCubit>(
          create: (context) => LeaveDetailCubit(),
        ),
        // * แสดงใน Leave online detatil ในหน้า HR
        // * แสดง Leave timeline
        BlocProvider<LeaveTimelineCubit>(
          create: (context) => LeaveTimelineCubit(),
        ),

        // * แสดง otp
        BlocProvider<OtpCubit>(
          create: (context) => OtpCubit(),
        ),

        // * แสดงใน Forgot time attendance
        BlocProvider<TimeAttendanceFormsCubit>(
          create: (context) => TimeAttendanceFormsCubit(),
        ),

        // * แสดงใน Get forms time attendance
        BlocProvider<GetFormsTimeAttendanceCubit>(
          create: (context) => GetFormsTimeAttendanceCubit(),
        ),

        // * แสดง Approver
        BlocProvider<GetApproverCubit>(
          create: (context) => GetApproverCubit(),
        ),

        // * แสดง Notification
        BlocProvider<NoficationListCubit>(
          create: (context) => NoficationListCubit(),
        ),

        // * Travel allowance
        // * Travel allowance request
        BlocProvider<TravelAllowanceFormsCubit>(
          create: (context) => TravelAllowanceFormsCubit(),
        ),

        // * Forms Travel allowance
        BlocProvider<GetFormsTravelAllowanceCubit>(
          create: (context) => GetFormsTravelAllowanceCubit(),
        ),

        // * Common location list
        BlocProvider<CommonLocationListCubit>(
          create: (context) => CommonLocationListCubit(),
        ),

        // * Task approver
        // * Search self task
        BlocProvider<SearchSelfTaskCubit>(
          create: (context) => SearchSelfTaskCubit(),
        ),

        // *Pincode login state
        BlocProvider<PincodeLoginCubit>(
          create: (context) => PincodeLoginCubit(),
        ),
      ],
      child: TranslationProvider(
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
          child: MaterialApp(
            title: 'Hi Touch',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              useMaterial3: false,
              fontFamily: 'Prompt',
            ),
            home: const MyHomePage(title: 'Flutter Demo Home Page'),
            supportedLocales: AppLocaleUtils.supportedLocales,
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            navigatorKey: NavigationService.navigatorKey,
          ),
        ),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    // * Go to splash screen.
    return const SplashScreen();
  }
}
