import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../common/helper/general_helper.dart';
import '../../../common/key_pref.dart';
import '../../../common/tools/prefs_tools.dart';
import '../../../cubit/pincode_login/cubit/pincode_login_cubit.dart';
import '../../../event/core/notification_events.dart';
import '../../../event/model/notification_events_args.dart';
import '../../../screen/notification/notification_screen.dart';
import '../../../service_locator.dart';
import '../main.dart';

class NavigatorNotificationApp {
  static void rootTab() {
    /// sub-scribed events-change
    NotificationEvents.events.subscribe((NotificationEventsArgs? state) {
      String? payloadStr = state!.payload;
      printLoggerDev("NotificationEvents state : ${payloadStr}");
      Navigator.of(NavigationService.navigatorKey.currentContext!,
              rootNavigator: false)
          .push(
        MaterialPageRoute(
          builder: (context) => const NotificationScreen(),
        ),
      );
    });
  }

  static void goToInboxScreen() {
    Navigator.of(NavigationService.navigatorKey.currentContext!,
            rootNavigator: false)
        .push(
      MaterialPageRoute(
        builder: (context) => const NotificationScreen(),
      ),
    );
  }

  // * Click match
  // * คลิกเข้ามาก tray notification ขณะที่ application ปิดอยู่
  Future<void> notificationThreadsBackground() async {
    Future.delayed(Duration.zero, () async {
      // await prefsSetBool(notificationBackgroundPref, false);
      // * set pref notification background
      // * ค่าถูกเก็บมากจาก handle background
      bool threadsNotificationBackground =
          await prefsGetNewBool(notificationBackgroundPref);

      // * ค่านี้เรียก notification home
      bool isNotificationHome = BlocProvider.of<PincodeLoginCubit>(
              NavigationService.navigatorKey.currentContext!,
              listen: false)
          .isNotificationHome;

      print(
          "notificationThreadsBackground threadsNotificationBackground : $threadsNotificationBackground");
      print(
          "notificationThreadsBackground isNotificationHome : $isNotificationHome");

      // * ค่า isNotificationHome ต้องเป็น false
      if (isNotificationHome == false) {
        // * ค่า pref threads background
        if (threadsNotificationBackground) {
          print(
              "notificationThreadsBackground threadsNotificationBackground set ");
          // * ใช้สำหรับหลังจาก login pincode
          // * เซ็ทค่าให้ใช้ notification in root screen
          BlocProvider.of<PincodeLoginCubit>(
                  NavigationService.navigatorKey.currentContext!,
                  listen: false)
              .notificationHome(isNotificationHome: true);

          // * Go to notification inbox
          NavigatorNotificationApp.goToInboxScreen();

          // * คืนค่า threads background of pref
          await prefsSetBool(notificationBackgroundPref, false);
          // * คืน is notification home
          BlocProvider.of<PincodeLoginCubit>(
                  NavigationService.navigatorKey.currentContext!,
                  listen: false)
              .notificationHome(isNotificationHome: false);
        }
      }
    });
  }

  // * Click match
  // * คลิกเข้ามาจาก tray notification ขณะที่ application เปิดอยู่
  Future<void> notificationThreadsStream() async {
    NotificationEvents.streamController.stream.listen((event) {
      printLoggerDev(
          "NotificationEvents.streamController.stream.listen stream.listen : ");
      bool isNotificationHome = BlocProvider.of<PincodeLoginCubit>(
              NavigationService.navigatorKey.currentContext!,
              listen: false)
          .isNotificationHome;

      printLoggerDev(
          "NotificationEvents.streamController.stream.listen isNotificationHome : $isNotificationHome");

      if (isNotificationHome) {
        // * --
        BlocProvider.of<PincodeLoginCubit>(
                NavigationService.navigatorKey.currentContext!,
                listen: false)
            .notificationHome(isNotificationHome: false);
        // * Go to notification inbox
        NavigatorNotificationApp.goToInboxScreen();
      }
    });
  }
}
