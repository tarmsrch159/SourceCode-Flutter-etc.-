import 'package:flutter/material.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/helper/lang_helper.dart';
import '../../../common/key_pref.dart';
import '../../../gen/strings.g.dart';
import '../../widget/iconButtonBack.dart';
import '../../widget/notification_bage_widget.dart';
import 'info_screen.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  Widget? flagDisplay = SizedBox();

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
          flagDisplay = flagDisplayWidget('EN');
        });
      } // Prints after 1 second.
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
      // child: ListTile(
      //   leading: Icon(
      //     Icons.language,
      //   ),
      //   title: Text(
      //     langContextApp.changeLanguage,
      //     style: TextStyle(fontSize: 10.0, fontWeight: FontWeight.bold),
      //   ),
      //   trailing: Row(
      //     mainAxisSize: MainAxisSize.min,
      //     mainAxisAlignment: MainAxisAlignment.start,
      //     children: [
      //       Container(
      //         width: 100,
      //         child: DropdownButton(
      //           // isExpanded: true,
      //           // itemHeight: 10.0,
      //           // underline: ,
      //           underline: SizedBox(),
      //           padding: EdgeInsets.all(8),
      //           icon: flagDisplay,
      //           items: [
      //             DropdownMenuItem(
      //               value: const Locale('en'),
      //               child: flagImageDropdownWidget('en'),
      //             ),
      //             DropdownMenuItem(
      //               value: const Locale('th'),
      //               child: flagImageDropdownWidget('th'),
      //             ),
      //             DropdownMenuItem(
      //               value: const Locale('vi'),
      //               child: flagImageDropdownWidget('vi'),
      //             ),
      //             DropdownMenuItem(
      //               value: const Locale('la'),
      //               child: flagImageDropdownWidget('la'),
      //             ),
      //             DropdownMenuItem(
      //               value: const Locale('kh'),
      //               child: flagImageDropdownWidget('kh'),
      //             ),
      //           ],
      //           onChanged: (value) async {
      //             print(
      //                 'AppLocale.values : ${AppLocale.en.languageCode.runtimeType} = seleceted value : ${value.toString()}');
      //             // Obtain shared preferences.
      //             final SharedPreferences prefs =
      //                 await SharedPreferences.getInstance();
      //             // Save an String value to 'langSelected' key.
      //             await prefs.setString(langSelected, value.toString());

      //             /// Selected languge.
      //             selectedLang(value);

      //             setState(() {
      //               flagDisplay = flagDisplayWidget(value);
      //             });
      //           },
      //         ),
      //       ),
      //     ],
      //   ),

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
                    value: const Locale('vi'),
                    child: flagImageDropdownWidget('vi'),
                  ),
                  DropdownMenuItem(
                    value: const Locale('la'),
                    child: flagImageDropdownWidget('la'),
                  ),
                  DropdownMenuItem(
                    value: const Locale('kh'),
                    child: flagImageDropdownWidget('kh'),
                  ),
                ],
                onChanged: (value) async {
                  print(
                      'AppLocale.values : ${AppLocale.en.languageCode} = seleceted value : ${value.toString()}');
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
                        langContextApp.position,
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

        // child: ListTile(
        //   leading: Icon(Icons.account_circle_outlined),
        //   title: Column(
        //     mainAxisAlignment: MainAxisAlignment.start,
        //     crossAxisAlignment: CrossAxisAlignment.start,
        //     children: [
        //       Padding(
        //         padding: const EdgeInsets.only(bottom: 2),
        //         child: Text(
        //           langContextApp.personalInformation,
        //           style: TextStyle(fontSize: 10.0, fontWeight: FontWeight.bold),
        //         ),
        //       ),
        //       Text(
        //         langContextApp.picturePosition,
        //         style: TextStyle(fontSize: 10.0),
        //       ),
        //     ],
        //   ),
        //   trailing: Icon(Icons.arrow_forward_ios),
        // ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var langContextApp = context.t;

    return Scaffold(
      appBar: AppBar(
        leading: iconButtonBack(context),
        flexibleSpace: const Image(
          image: AssetImage('assets/images/header_big.png'),
          fit: BoxFit.cover,
        ),
        title: const Text(
          'Setting',
          style: TextStyle(fontSize: 14.0),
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
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
