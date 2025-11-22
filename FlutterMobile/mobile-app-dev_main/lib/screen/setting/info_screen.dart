import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/common/tools/secure_tools.dart';
import 'package:hi_tech_app/models/profile_model.dart';
import 'package:hi_tech_app/screen/login_screen.dart';
import 'package:hi_tech_app/screen/pincode/pincode_login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../common/key_flutter_secure.dart';
import '../../common/key_pref.dart';
import '../../common/tools/hive_tools.dart';
import '../../cubit/profile/profile_cubit.dart';
import '../../gen/strings.g.dart';
import '../base_screen.dart';
import '../header/header_profile.dart';
import '../kyc/kyc_screen.dart';
import '../widget/profile_widget.dart';

class InfoScreen extends StatefulWidget {
  const InfoScreen({super.key});

  @override
  State<InfoScreen> createState() => _InfoScreenState();
}

class _InfoScreenState extends State<InfoScreen> {
  bool kycScreenRender = true;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // Fetch api Info.
    // BlocProvider.of<TaskHomeCubit>(
    //         NavigationService.navigatorKey.currentContext!,
    //         listen: false)
    //     .fetchProfileApi();
  }

  Widget textBoxLabel(titleLabel, text) {
    return Container(
      padding: EdgeInsets.all(4.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 5.0),
          Text(
            titleLabel,
            style: TextStyle(fontSize: 14, color: Color(0xffA4A4A4)),
          ),
          Text(
            text,
            style: TextStyle(fontSize: 14, color: Color(0xff282828)),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(width: 1, color: Color(0xffE3E3E3)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      appBarWidget: AppBar(
        title: Text(
          context.t.personalInfo,
          style: TextStyle(fontSize: 16.0),
        ),
        centerTitle: true,
        actions: [
          Container(
              margin: EdgeInsets.only(right: 10.0),
              child: InkWell(
                child: Icon(Icons.power_settings_new_rounded),
                onTap: () async {
                  // Obtain shared preferences.
                  final SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                  // Save an String value to 'langSelected' key.
                  // await prefs.setString(langSelected, '');

                  if (kycScreenRender) {
                    String pincode = await HiveTools().getPincode();
                    if (pincode.isNotEmpty) {
                      // * Go to pin code login
                      // ignore: use_build_context_synchronously
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (BuildContext context) =>
                              const PinCodeLogin(),
                        ),
                      );
                    } else {
                      // await prefs.clear();
                      // * Go to pin code screen
                      // ignore: use_build_context_synchronously
                      Navigator.of(context, rootNavigator: true)
                          .pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (BuildContext context) {
                            return const PinCodeLogin();
                          },
                        ),
                        (_) => false,
                      );
                    }
                  } else {
                    await prefs.clear();
                    // * Go to login screen
                    // ignore: use_build_context_synchronously
                    Navigator.of(context, rootNavigator: true)
                        .pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (BuildContext context) {
                          return const LoginScreen();
                        },
                      ),
                      (_) => false,
                    );
                  }
                },
              )),
        ],
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      child: Column(
        children: [
          Stack(
            children: [
              headerProfile(context),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(30, 10, 30, 30),
              child: SingleChildScrollView(
                child: BlocBuilder<ProfileCubit, ProfileState>(
                  builder: (context, state) {
                    // bu2 = BOD
                    // bu5 = Division
                    // bu6 = Department
                    // bu7 = Function
                    // bu8 = Sub Function
                    if (state is ProfileLoaded) {
                      Map item = state.item;
                      ProfileModel dataItem = item['item'];

                      var bod = dataItem.bu2Name ?? '-';
                      var division = dataItem.bu5Name ?? '-';
                      var department = dataItem.bu6Name ?? '-';
                      var functionTxt = dataItem.bu7Name ?? '-';
                      var subFunctionTxt = dataItem.bu8Name ?? '-';
                      var positionName = dataItem.positionName ?? '-';
                      var jobLevelName = dataItem.jobLevelName ?? '-';
                      var serviceYear = dataItem.serviceYear ?? '-';

                      return Column(
                        children: [
                          textBoxLabel(context.t.bod, bod),
                          textBoxLabel(context.t.division, division),
                          textBoxLabel(context.t.department, department),
                          textBoxLabel(context.t.function, functionTxt),
                          textBoxLabel(context.t.subFunction, subFunctionTxt),
                          textBoxLabel(context.t.position, positionName),
                          textBoxLabel(context.t.jobLevel, jobLevelName),
                          textBoxLabel(context.t.serviceYear, serviceYear)
                        ],
                      );
                    }
                    return Container();
                  },
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
