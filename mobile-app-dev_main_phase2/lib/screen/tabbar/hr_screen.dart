import 'package:flutter/material.dart';
import 'package:hi_tech_app/screen/appbar/appbar_widget.dart';

import '../../common/constants/colors.dart';
import '../../gen/strings.g.dart';
import '../base_screen.dart';
import '../header/header_large.dart';
import '../hr/leave_online_screen.dart';
import '../hr/time_attendance_screen.dart';
import '../widget/notification_bage_widget.dart';
import '../widget/profile_widget.dart';

class HRScreen extends StatefulWidget {
  const HRScreen({super.key});

  @override
  State<HRScreen> createState() => _HRScreenState();
}

class _HRScreenState extends State<HRScreen> {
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
            color: Color(0xffC5DCFF),
          ),
          borderRadius: BorderRadius.all(Radius.circular(8)),
          boxShadow: [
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
      AssetImage iconImageData, onTap) {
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
      appBarWidget: appbarWidget(title: context.t.humanResource),
      // appBarWidget: PreferredSize(
      //   preferredSize: Size.fromHeight(80.0),
      //   child: AppBar(
      //     // leading: profileWidget(context),
      //     flexibleSpace: const Image(
      //       image: AssetImage('assets/images/header_big.png'),
      //       fit: BoxFit.cover,
      //     ),
      //     // title: Text(
      //     //   'Human Resourse',
      //     //   style: TextStyle(fontSize: 14.0),
      //     // ),
      //     leading: Padding(
      //       padding: const EdgeInsets.symmetric(horizontal: 2),
      //       child: profileWidget(context),
      //     ),
      //     title: Text(
      //       context.t.humanResource,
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
      //     //             context.t.humanResource,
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
                          context.t.leaveOnline,
                          iconMenuColor,
                          iconMenuTextColor,
                          AssetImage('assets/icons/home/leave_online.png'), () {
                        // Goto time attendance screen.
                        Navigator.of(context, rootNavigator: true).push(
                          MaterialPageRoute(
                            builder: (context) => const LeaveOnlineScreen(),
                          ),
                        );
                      }),
                      _iconImageMenu(
                          context.t.timeAttendance,
                          // Disable
                          iconMenuDisableColor,
                          iconMenuTextColor,
                          // Enable
                          // iconMenuColor,
                          // iconMenuTextColor,
                          AssetImage('assets/icons/home/time_attendance.png'),
                          () {
                        // Goto time attendance screen.
                        // Navigator.of(context, rootNavigator: true).push(
                        //   MaterialPageRoute(
                        //     builder: (context) => const TimeAttendanceScreen(),
                        //   ),
                        // );
                      }),
                      _iconImageMenu(
                          context.t.epaySlip,
                          iconMenuDisableColor,
                          iconMenuTextColor,
                          AssetImage('assets/icons/home/e_pay_slip.png'),
                          () {}),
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
