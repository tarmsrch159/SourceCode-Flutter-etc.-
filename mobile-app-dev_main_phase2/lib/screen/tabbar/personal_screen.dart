import 'package:flutter/material.dart';
import 'package:hi_tech_app/screen/personal/attendance_summary_screen.dart';
import 'package:hi_tech_app/screen/personal/performance_screen.dart';
import 'package:hi_tech_app/screen/personal/pms_screen.dart';

import '../../common/constants/colors.dart';
import '../../gen/strings.g.dart';
import '../appbar/appbar_widget.dart';
import '../base_screen.dart';
import '../header/header_large.dart';
import '../personal/nine_box_screen.dart';
import '../personal/potential_screen.dart';
import '../widget/notification_bage_widget.dart';
import '../widget/profile_widget.dart';

class PersonalScreen extends StatefulWidget {
  const PersonalScreen({super.key});

  @override
  State<PersonalScreen> createState() => _PersonalScreenState();
}

class _PersonalScreenState extends State<PersonalScreen> {
  List menuListData = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    menuListData = [];
  }

  Widget iconMenu(label, Color iconColor, Color textColor) {
    return GestureDetector(
      onTap: () {
        print('object');
      },
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            width: 1.0,
            color: const Color(0xffC5DCFF),
          ),
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          boxShadow: const [
            BoxShadow(
              color: Color(0xffEEAE56),
              blurRadius: 4,
              offset: Offset(1, 1), // Shadow position
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.account_box,
              size: 80.0,
              color: iconColor,
            ),
            Text(
              label.toString(),
              style: TextStyle(color: textColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconImageMenu(label, Color iconColor, Color textColor,
      AssetImage iconImageData, void Function() onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(2.0),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            width: 1.0,
            color: const Color(0xffC5DCFF),
          ),
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          boxShadow: const [
            BoxShadow(
              color: Color(0xffEEAE56),
              blurRadius: 4,
              offset: Offset(0.5, 1), // Shadow position
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ImageIcon(
              size: 80.0,
              iconImageData,
              color: iconColor,
            ),
            Flexible(
              child: Text(
                label.toString(),
                style: TextStyle(color: textColor),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      extendBodyBehindAppBar: false,
      appBarWidget: appbarWidget(
        title: context.t.personalInfo,
      ),
      // appBarWidget: PreferredSize(
      //   preferredSize: Size.fromHeight(80.0),
      //   child: AppBar(
      //     // leading: profileWidget(context),
      //     flexibleSpace: const Image(
      //       image: AssetImage('assets/images/header_big.png'),
      //       fit: BoxFit.cover,
      //     ),
      //     leading: profileWidget(context),
      //     title: Text(
      //       context.t.personalInfo,
      //       style: TextStyle(fontSize: 14.0),
      //     ),
      //     // title: Row(
      //     //   mainAxisAlignment: MainAxisAlignment.start,
      //     //   crossAxisAlignment: CrossAxisAlignment.center,
      //     //   children: <Widget>[
      //     //     Padding(
      //     //       padding: const EdgeInsets.symmetric(horizontal: 2),
      //     //       child: profileWidget(context),
      //     //     ),
      //     //     Expanded(
      //     //       child: Center(
      //     //         child: Container(
      //     //           margin: EdgeInsets.only(left: 30),
      //     //           child: Text(
      //     //             context.t.personalInfo,
      //     //             style: TextStyle(fontSize: 14.0),
      //     //           ),
      //     //         ),
      //     //       ),
      //     //     )
      //     //   ],
      //     // ),
      //     automaticallyImplyLeading: false,
      //     centerTitle: true,
      //     actions: [
      //       // noticationsBadgeWidget(5),
      //     ],
      //     backgroundColor: Colors.transparent,
      //     elevation: 0.0,
      //   ),
      // ),
      child: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              primary: false,
              slivers: <Widget>[
                SliverPadding(
                  padding: const EdgeInsets.all(20),
                  sliver: SliverGrid.count(
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    crossAxisCount: 2,
                    children: <Widget>[
                      _iconImageMenu(
                        context.t.roleAndResponsible,
                        iconMenuDisableColor,
                        iconMenuTextColor,
                        const AssetImage(
                            'assets/icons/home/role_rsponsible.png'),
                        () {
                          print('Role and Responsible');
                        },
                      ),
                      _iconImageMenu(
                          context.t.attendanceSummary,
                          // Disable
                          iconMenuDisableColor,
                          iconMenuTextColor,
                          // Enable
                          // iconMenuColor,
                          // iconMenuTextColor,
                          const AssetImage(
                              'assets/icons/home/attendance_summary.png'), () {
                        // Navigator.of(context, rootNavigator: true).push(
                        //   MaterialPageRoute(
                        //     builder: (context) =>
                        //         const AttendanceSummaryScreen(),
                        //   ),
                        // );
                      }),
                      _iconImageMenu(
                          context.t.pms,
                          // Disable
                          iconMenuDisableColor,
                          iconMenuTextColor,
                          // Enable
                          // iconMenuColor,
                          // iconMenuTextColor,
                          const AssetImage('assets/icons/home/PMS.png'), () {
                        // Navigator.of(context, rootNavigator: true).push(
                        //   MaterialPageRoute(
                        //     builder: (context) => const PmsScreen(),
                        //   ),
                        // );
                      }),
                      _iconImageMenu(
                          context.t.performance,
                          // Disable
                          iconMenuDisableColor,
                          iconMenuTextColor,
                          // Enable
                          // iconMenuColor,
                          // iconMenuTextColor,
                          const AssetImage('assets/icons/home/performance.png'),
                          () {
                        // Navigator.of(context, rootNavigator: false).push(
                        //   MaterialPageRoute(
                        //     builder: (context) => const PerformanceScreen(),
                        //   ),
                        // );
                      }),
                      _iconImageMenu(
                          context.t.potential,
                          // Disable
                          iconMenuDisableColor,
                          iconMenuTextColor,
                          // Enable
                          // iconMenuColor,
                          // iconMenuTextColor,
                          const AssetImage('assets/icons/home/potentail.png'),
                          () {
                        // Navigator.of(context, rootNavigator: false).push(
                        //   MaterialPageRoute(
                        //     builder: (context) => const PotentialScreen(),
                        //   ),
                        // );
                      }),
                      _iconImageMenu(
                          context.t.nineBox,
                          // Disable
                          iconMenuDisableColor,
                          iconMenuTextColor,
                          // Enable
                          // iconMenuColor,
                          // iconMenuTextColor,
                          const AssetImage('assets/icons/home/9box.png'), () {
                        // Navigator.of(context, rootNavigator: false).push(
                        //   MaterialPageRoute(
                        //     builder: (context) => const NineBoxScreen(),
                        //   ),
                        // );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
