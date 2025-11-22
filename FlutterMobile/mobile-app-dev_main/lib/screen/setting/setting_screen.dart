import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:hi_tech_app/screen/kyc/kyc_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../common/helper/lang_helper.dart';
import '../../common/key_flutter_secure.dart';
import '../../common/key_pref.dart';
import '../../common/tools/secure_tools.dart';
import '../../cubit/task_home/task_home_cubit.dart';
import '../../gen/strings.g.dart';
import '../../service_locator.dart';
import '../base_screen.dart';
import '../header/header_large.dart';
import '../pincode/pincode_change_screen.dart';
import '../widget/iconButtonBack.dart';
import '../widget/notification_bage_widget.dart';
import '../widget/profile_widget.dart';
import 'info_screen.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  Widget? flagDisplay = SizedBox();

  String pincodeCurrent = "";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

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
          flagDisplay = flagDisplayWidget(_langSelected);
        });
      } else {
        setState(() {
          flagDisplay = flagDisplayWidget('en');
        });
      } // Prints after 1 second.
    });

    Future.delayed(const Duration(milliseconds: 500), () async {
      // setState(() async {
      pincodeCurrent = await FlutterSecureTools()
          .secureReadValue(key: KeyFlutterSecure().pincode);
      print("pincodeCurrent : ${pincodeCurrent}");
      // });
    });
  }

  Widget langTileWidget(BuildContext context) {
    var langContextApp = context.t;
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(width: 1.5, color: Color(0xffBDBDBD)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                Icons.language,
                color: Colors.black54,
              ),
              SizedBox(width: 10),
              Text(
                langContextApp.changeLanguage,
                style: TextStyle(fontSize: 10.0, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Flexible(
            child: Container(
              // width: 100,
              child: DropdownButton(
                isExpanded: true,
                // itemHeight: 10.0,
                // underline: ,
                underline: SizedBox(),
                padding: EdgeInsets.all(8),
                icon: flagDisplay,
                items: [
                  DropdownMenuItem(
                    value: const Locale('en'),
                    child: flagImageDropdownWidget('en'),
                  ),
                  DropdownMenuItem(
                    value: const Locale('th'),
                    child: flagImageDropdownWidget('th'),
                  ),
                  DropdownMenuItem(
                    value: const Locale('vn'),
                    child: flagImageDropdownWidget('vn'),
                  ),
                  DropdownMenuItem(
                    value: const Locale('lo'),
                    child: flagImageDropdownWidget('lo'),
                  ),
                  DropdownMenuItem(
                    value: const Locale('cb'),
                    child: flagImageDropdownWidget('cb'),
                  ),
                  DropdownMenuItem(
                    value: const Locale('mm'),
                    child: flagImageDropdownWidget('mm'),
                  ),
                ],
                onChanged: (value) async {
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
                    flagDisplay = flagDisplayWidget(value);
                  });
                  // Fetch api task for home
                  BlocProvider.of<TaskHomeCubit>(
                          NavigationService.navigatorKey.currentContext!,
                          listen: false)
                      .fetchTaskApi();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget personTileWidget(BuildContext context) {
    var langContextApp = context.t;
    return InkWell(
      onTap: () {
        Navigator.of(context, rootNavigator: false).push(
          MaterialPageRoute(
            builder: (context) => const InfoScreen(),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(width: 1.5, color: Color(0xffBDBDBD)),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                children: [
                  Icon(
                    Icons.account_circle_outlined,
                    color: Colors.black45,
                  ),
                  SizedBox(width: 10),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 2),
                        child: Text(
                          langContextApp.personalInformation,
                          style: TextStyle(
                              fontSize: 10.0, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(
                        "${langContextApp.picture} ${langContextApp.position}",
                        style: TextStyle(fontSize: 10.0),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios)
          ],
        ),
      ),
    );
  }

  // Change PIN Code
  Widget changePincodeTileWidget(BuildContext context) {
    var langContextApp = context.t;
    return InkWell(
      onTap: () {
        Navigator.of(context, rootNavigator: false).push(
          MaterialPageRoute(
            builder: (context) => const PinCodeChangeScreen(),
          ),
        );
      },
      child: Container(
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(width: 1.5, color: Color(0xffBDBDBD)),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                children: [
                  const Icon(
                    Icons.lock_rounded,
                    color: Colors.black45,
                  ),
                  const SizedBox(width: 10),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 2),
                        child: Text(
                          langContextApp.changePincode,
                          style: const TextStyle(
                              fontSize: 10.0, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(
                        langContextApp.pINCode,
                        style: const TextStyle(fontSize: 10.0),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios)
          ],
        ),
      ),
    );
  }

  // KYC Screen
  Widget kYCTileWidget(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context, rootNavigator: false).push(
          MaterialPageRoute(
            builder: (context) => const KYCScreen(),
          ),
        );
      },
      child: Container(
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(width: 1.5, color: Color(0xffBDBDBD)),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                children: [
                  Icon(
                    Icons.login,
                    color: Colors.black45,
                  ),
                  SizedBox(width: 10),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(bottom: 2),
                        child: Text(
                          "KYC",
                          style: TextStyle(
                              fontSize: 10.0, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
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
          context.t.setting,
          style: TextStyle(fontSize: 16.0),
        ),
        centerTitle: true,
        actions: [
          // noticationsBadgeWidget(5),
        ],
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  langTileWidget(context),
                  personTileWidget(context),

                  // Change pincode
                  changePincodeTileWidget(context),

                  // KYC
                  kYCTileWidget(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
