import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_app_badger/flutter_app_badger.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/screen/kyc/kyc_screen.dart';
import 'package:hi_tech_app/screen/login_screen.dart';
import 'package:hi_tech_app/screen/pdpa_screen.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../common/helper/app_badge_helper.dart';
import '../common/key_pref.dart';
import '../common/tools/hive_tools.dart';
import '../common/tools/prefs_tools.dart';
import '../cubit/pincode_login/cubit/pincode_login_cubit.dart';
import '../event/core/notification_events.dart';
import '../service_locator.dart';
import '../services/firebase/controller/navigator_notification_app.dart';
import 'pincode/pincode_login_screen.dart';
import 'tabbar/root_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String version = "";
  bool kycScreenRender = true;

  String _appBadgeSupported = 'Unknown';

  initPlatformUPdateBadgeStateX() async {
    String appBadgeSupported;
    try {
      bool res = await FlutterAppBadger.isAppBadgeSupported();
      if (res) {
        appBadgeSupported = 'Supported';
        // Update app badger
        FlutterAppBadger.updateBadgeCount(5);
      } else {
        appBadgeSupported = 'Not supported';
      }
    } on PlatformException {
      appBadgeSupported = 'Failed to get badge support.';
    }

    printLoggerDev("appBadgeSupported xx : ${appBadgeSupported}");

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) return;

    setState(() {
      _appBadgeSupported = appBadgeSupported;
    });
  }

  @override
  void initState() {
    // initPlatformUPdateBadgeStateX();
    initPlatformUPdateBadgeState();
    // * Display version application
    Future.delayed(const Duration(milliseconds: 500), () async {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      setState(() {
        version = "${packageInfo.version}(${packageInfo.buildNumber})";
      });
    });

    // * Stream controller of notification
    // NotificationEvents.streamController.stream.listen((event) {
    //   printLoggerDev(
    //       "NotificationEvents.streamController.stream.listen stream.listen : ");
    //   bool isNotificationHome = BlocProvider.of<PincodeLoginCubit>(
    //           NavigationService.navigatorKey.currentContext!,
    //           listen: false)
    //       .isNotificationHome;

    //   printLoggerDev(
    //       "NotificationEvents.streamController.stream.listen isNotificationHome : $isNotificationHome");

    //   // if (isNotificationHome) {
    //   //   // * --
    //   //   BlocProvider.of<PincodeLoginCubit>(
    //   //           NavigationService.navigatorKey.currentContext!,
    //   //           listen: false)
    //   //       .notificationHome(isNotificationHome: false);
    //   //   // * Go to notification inbox
    //   //   NavigatorNotificationApp.goToInboxScreen();
    //   // }
    // });

    // * Display PDPA
    Future.delayed(const Duration(milliseconds: 1000), () async {
      String accessToken = await prefsGetString(accessTokenPref);
      String refreshToken = await prefsGetString(refreshTokenPref);

      printLoggerDev("splash accessToken : $accessToken");
      printLoggerDev("splash refreshToken : $refreshToken");

      await Future.delayed(const Duration(milliseconds: 1000), () {});

      if (accessToken.isNotEmpty && refreshToken.isNotEmpty) {
        if (!mounted) return;
        bool pdpa = await prefsGetBool(pdpaPref);
        print("pdpa : $pdpa");
        if (!mounted) return;
        // * Go to KYC Screen.
        if (kycScreenRender) {
          // * From Hive
          // String pincode = await HiveTools().getPincode();
          // * From Pref
          String accessTokenPrefData = await prefsGetString(accessTokenPref);

          if (accessTokenPrefData.isEmpty) {
            // ignore: use_build_context_synchronously
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (BuildContext context) => const KYCScreen(),
              ),
            );
          }
        }
        if (pdpa == true) {
          // * Go to PDPA
          // ignore: use_build_context_synchronously
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (BuildContext context) => const PdpaScreen(),
            ),
          );
        } else {
          if (kycScreenRender) {
            // * From Hive
            // String pincode = await HiveTools().getPincode();
            // * From Pref
            String accessTokenPrefData = await prefsGetString(accessTokenPref);
            if (accessTokenPrefData.isNotEmpty) {
              // ignore: use_build_context_synchronously
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) => const PinCodeLogin(),
                ),
              );
            }
          } else {
            // Root screen
            Navigator.pushReplacement(
              NavigationService.navigatorKey.currentContext!,
              MaterialPageRoute(
                builder: (BuildContext context) => const RootScreen(),
              ),
            );
          }
        }

        // Navigator.pushReplacement(
        //   NavigationService.navigatorKey.currentContext!,
        //   MaterialPageRoute(
        //     builder: (BuildContext context) => const RootScreen(),
        //   ),
        // );
      }
    });

    // * ถ้าไม่มี access token pref
    // * ไปหน้า login หรือ kyc
    // * ให้ไปหน้า login
    Future.delayed(const Duration(milliseconds: 2000), () async {
      if (!mounted) return;

      if (kycScreenRender) {
        // String pincode = await HiveTools().getPincode();
        // if (pincode.isNotEmpty) {
        //   // ignore: use_build_context_synchronously
        //   Navigator.pushReplacement(
        //     context,
        //     MaterialPageRoute(
        //       builder: (BuildContext context) => const PinCodeLogin(),
        //     ),
        //   );
        // } else {
        // * Go to kyc screen
        // ignore: use_build_context_synchronously
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) => const KYCScreen(),
          ),
        );
        // }
      } else {
        // * Go to login screen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) => const LoginScreen(),
          ),
        );
      }
    });

    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          color: Colors.white,
          child: Center(
            child: Container(
                width: 200.0,
                child: Image.asset('assets/images/splash_screen_logo.png')),
          ),
        ),
        Align(
          alignment: Alignment.bottomRight,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              margin: const EdgeInsets.only(right: 10.0),
              child: Text(
                version,
                style: const TextStyle(
                  decoration: TextDecoration.none,
                  fontSize: 12,
                  color: mainColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}
