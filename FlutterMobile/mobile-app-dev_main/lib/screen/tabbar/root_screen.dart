import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hi_tech_app/screen/pdpa_screen.dart';
import 'package:hi_tech_app/screen/tabbar/home_screen.dart';
import 'package:hi_tech_app/screen/tabbar/task_screen.dart';

import '../../common/constants/colors.dart';
import '../../common/key_pref.dart';
import '../../common/tools/prefs_tools.dart';
import '../../event/core/tabbar_events.dart';
import '../../event/model/tabbar_events_args.dart';
import '../../gen/strings.g.dart';
import '../personal/setting/setting_screen.dart';
import 'eform_screen.dart';
import 'hr_screen.dart';
import 'personal_screen.dart';
import 'dart:io' show Platform;

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int _selectedIndex = 0;
  static const TextStyle optionStyle =
      TextStyle(fontSize: 30, fontWeight: FontWeight.bold);
  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    PersonalScreen(),
    HRScreen(),
    EFormScreen(),
    TaskScreen(),
    SettingScreen()
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    /// sub-scribed events-change
    TabbarEvents.events.subscribe((TabbarEventsArgs? state) {
      if (state != null) {
        Future.delayed(const Duration(milliseconds: 50), () {
          if (mounted) {
            setState(() {
              _selectedIndex = state.selectedIndex;
            });
          }
        });
      }
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
          child: _widgetOptions.elementAt(_selectedIndex),
        ),
        bottomNavigationBar: SizedBox(
          height: Platform.isAndroid ? 70 : 120,
          child: BottomNavigationBar(
            showSelectedLabels: true,
            showUnselectedLabels: true,
            // selectedLabelStyle: const TextStyle(color: tabbarOnSelectedColor),
            unselectedItemColor: tabbarUnselectedColor,
            backgroundColor: tabbarColor,
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                // icon: Icon(Icons.home),
                icon: const FaIcon(FontAwesomeIcons.house),
                label: context.t.menuHome,
                backgroundColor: tabbarColor,
              ),
              BottomNavigationBarItem(
                // icon: Icon(Icons.person),
                icon: FaIcon(FontAwesomeIcons.user),
                label: context.t.menuPersonal,
                backgroundColor: tabbarColor,
              ),
              BottomNavigationBarItem(
                // icon: Icon(Icons.grid_on_outlined),
                icon: FaIcon(FontAwesomeIcons.peopleGroup),
                label: context.t.menuHr,
                backgroundColor: tabbarColor,
              ),
              BottomNavigationBarItem(
                // icon: Icon(Icons.edit_document),
                icon: FaIcon(FontAwesomeIcons.filePen),
                label: context.t.menuEFrom,
                backgroundColor: tabbarColor,
              ),
              BottomNavigationBarItem(
                // icon: Icon(Icons.task_outlined),
                icon: FaIcon(FontAwesomeIcons.clipboardList),
                label: context.t.menuTask,
                backgroundColor: tabbarColor,
              ),
            ],
            currentIndex: _selectedIndex,
            selectedItemColor: tabbarOnSelectedColor,
            onTap: _onItemTapped,
          ),
        ));
  }
}
