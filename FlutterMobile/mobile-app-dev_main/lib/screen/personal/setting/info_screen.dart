import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/models/profile_model.dart';
import 'package:hi_tech_app/screen/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../cubit/profile/profile_cubit.dart';
import '../../base_screen.dart';
import '../../header/header_profile.dart';

class InfoScreen extends StatefulWidget {
  const InfoScreen({super.key});

  @override
  State<InfoScreen> createState() => _InfoScreenState();
}

class _InfoScreenState extends State<InfoScreen> {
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
          Text(
            titleLabel,
            style: TextStyle(fontSize: 10, color: Color(0xffA4A4A4)),
          ),
          Text(
            text,
            style: TextStyle(fontSize: 10, color: Color(0xff282828)),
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
          'Infomation',
          style: TextStyle(fontSize: 14.0),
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
                  await prefs.clear();

                  Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return const LoginScreen();
                      },
                    ),
                    (_) => false,
                  );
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
              padding: const EdgeInsets.all(30.0),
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
                          textBoxLabel("BOD", bod),
                          textBoxLabel("Division", division),
                          textBoxLabel("Department", department),
                          textBoxLabel("Function", functionTxt),
                          textBoxLabel("Sub Function", subFunctionTxt),
                          textBoxLabel("Position", positionName),
                          textBoxLabel("Job Level", jobLevelName),
                          textBoxLabel("Service Year", serviceYear)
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
