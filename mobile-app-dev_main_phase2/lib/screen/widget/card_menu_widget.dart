import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/screen/eform/travel_allowance/travel_allowance_screen.dart';

import '../../common/constants/colors.dart';
import '../../cubit/task_home/task_home_cubit.dart';
import '../../gen/strings.g.dart';
import '../../service_locator.dart';
import '../eform/forgot_attendance/forgot_attendance_screen.dart';
import '../hr/leave_online_screen.dart';
import '../personal/attendance_summary_screen.dart';
import '../personal/performance_screen.dart';
import '../personal/pms_screen.dart';

import 'dart:io' show Platform;

class CardMenuWidget extends StatefulWidget {
  const CardMenuWidget({super.key});

  @override
  State<CardMenuWidget> createState() => _CardMenuWidgetState();
}

List menuHome = [
  {'name': 'Leave online'},
  {'name': 'ลืมรูดบัตร'},
  {'name': 'เดินทาง/เปี้ยเลี้ยง'},
  {'name': 'E-pay Slip'},
  {'name': 'Attendance'},
  {'name': 'Role'},
  {'name': 'PMS'},
  {'name': 'Performance'},
];

class _CardMenuWidgetState extends State<CardMenuWidget> {
  List? menuHomeBox;
  List<Widget>? menuBoxSliders;

  int _current = 0;
  final CarouselController _controller = CarouselController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    menuHomeBox = [
      {'name': 'Box 1'}
    ];

    setState(() {
      // menuBoxSliders = menuHomeBox!.map(
      //   (item) {
      //     return Container(
      //       padding: EdgeInsets.all(8),
      //       height: double.infinity,
      //       width: double.infinity,
      //       child: Text("${item['name']} xx xxx"),
      //     );
      //   },
      // ).toList();

      menuBoxSliders = [iconsMenuGrid()];
    });
  }

  Widget _iconMenu(label, Color color, onTap, iconData, Color colorText) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: ImageIcon(
                size: 24.0,
                AssetImage('assets/icons/home/forgot_swipe_card.png'),
              ),
            ),
            // Container(
            //   height: 130.0,
            //   decoration: const BoxDecoration(
            //     image: DecorationImage(
            //       fit: BoxFit.fill,
            //       image: AssetImage('assets/icons/home/leave_online.png'),
            //     ),
            //   ),
            // ),
            // Icon(
            //   iconData,
            //   color: color,
            // ),
            Center(
              child: Text(
                label.toString(),
                style: TextStyle(
                  fontSize: 10.0,
                  color: colorText,
                ),
                textAlign: TextAlign.center,
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _iconImageMenu(
      label, Color color, onTap, AssetImage iconImageData, Color colorText) {
    return Padding(
      padding: const EdgeInsets.all(2.0),
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: ImageIcon(
                size: 36.0,
                iconImageData,
                color: color,
              ),
            ),
            Flexible(
              child: Center(
                child: Text(
                  label.toString(),
                  style: TextStyle(
                    fontSize: 10.0,
                    color: colorText,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget iconsMenuGrid() {
    return BlocBuilder<TaskHomeCubit, TaskHomeState>(
      builder: (context, state) {
        return CustomScrollView(
          primary: false,
          slivers: <Widget>[
            SliverPadding(
              padding: const EdgeInsets.all(10),
              sliver: SliverGrid.count(
                crossAxisSpacing: 6,
                mainAxisSpacing: 6,
                crossAxisCount: 4,
                children: <Widget>[
                  _iconImageMenu(
                    NavigationService
                        .navigatorKey.currentContext!.t.leaveOnline, //For checking the use is still online or
                        //leave 
                    iconMenuColor, //adjust color
                    () {
                      // Go to time attendance screen.
                      //When users tap callback function will execute to leaveOnline Screen
                      Navigator.of(context, rootNavigator: true).push(
                        MaterialPageRoute(
                          builder: (context) => const LeaveOnlineScreen(),
                        ),
                      );
                    },
                    AssetImage('assets/icons/home/leave_online.png'), 
                    iconMenuTextColor, //Color of the text icon menu
                  ),
                  _iconImageMenu(
                    NavigationService
                        .navigatorKey.currentContext!.t.forgotAttendance,
                    iconMenuColor,
                    () {
                      // Goto time attendance screen.
                      Navigator.of(context, rootNavigator: true).push(
                        MaterialPageRoute(
                          builder: (context) => const ForgotAttendanceScreen(),
                        ),
                      );
                    },
                    AssetImage('assets/icons/home/forgot_swipe_card.png'),
                    iconMenuTextColor,
                  ),
                  _iconImageMenu(
                    NavigationService
                        .navigatorKey.currentContext!.t.travelAllowance,
                    iconMenuColor,
                    () {
                      // Goto time attendance screen.
                      Navigator.of(context, rootNavigator: true).push(
                        MaterialPageRoute(
                          builder: (context) => const TravelAllowanceScreen(),
                        ),
                      );
                    },
                    AssetImage(
                        'assets/icons/home/requesting_travel_allowance.png'),
                    iconMenuTextColor,
                  ),
                  _iconImageMenu(
                    NavigationService.navigatorKey.currentContext!.t.epaySlip,
                    iconMenuDisableColor,
                    null,
                    AssetImage('assets/icons/home/e_pay_slip.png'),
                    iconMenuDisableColor,
                  ),
                  _iconImageMenu(
                    NavigationService.navigatorKey.currentContext!.t.attendance,
                    // Disable
                    iconMenuDisableColor,
                    null,
                    const AssetImage(
                        'assets/icons/home/attendance_summary.png'),
                    iconMenuDisableColor,
                    // Enable
                    // iconMenuColor,
                    // () {
                    //   Navigator.of(context, rootNavigator: true).push(
                    //     MaterialPageRoute(
                    //       builder: (context) => const AttendanceSummaryScreen(),
                    //     ),
                    //   );
                    // },
                    // AssetImage('assets/icons/home/attendance_summary.png'),
                    // iconMenuTextColor,
                  ),
                  _iconImageMenu(
                    NavigationService.navigatorKey.currentContext!.t.role,
                    iconMenuDisableColor,
                    null,
                    AssetImage('assets/icons/home/role_rsponsible.png'),
                    iconMenuDisableColor,
                  ),
                  _iconImageMenu(
                    NavigationService.navigatorKey.currentContext!.t.pms,
                    // Disable
                    iconMenuDisableColor,
                    null,
                    AssetImage('assets/icons/home/PMS.png'),
                    iconMenuDisableColor,
                    // Enable
                    // iconMenuColor,
                    // () {
                    //   Navigator.of(context, rootNavigator: true).push(
                    //     MaterialPageRoute(
                    //       builder: (context) => const PmsScreen(),
                    //     ),
                    //   );
                    // },
                    // AssetImage('assets/icons/home/PMS.png'),
                    // iconMenuTextColor,
                  ),
                  _iconImageMenu(
                    NavigationService
                        .navigatorKey.currentContext!.t.performance,
                    // Disable
                    iconMenuDisableColor,
                    null,
                    const AssetImage('assets/icons/home/performance.png'),
                    iconMenuDisableColor,
                    // Enable
                    // iconMenuColor,
                    // () {
                    //   Navigator.of(context, rootNavigator: true).push(
                    //     MaterialPageRoute(
                    //       builder: (context) => const PerformanceScreen(),
                    //     ),
                    //   );
                    // },
                    // AssetImage('assets/icons/home/performance.png'),
                    // iconMenuTextColor,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        margin: EdgeInsets.only(top: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CarouselSlider( //it is used to display especially banners or rotating list of items
              options: CarouselOptions(
                  enlargeCenterPage: true,
                  enableInfiniteScroll: false,
                  viewportFraction: 1.0,
                  scrollDirection: Axis.horizontal,
                  height: Platform.isAndroid ? 180.0 : 210.0,
                  autoPlay: false,
                  onPageChanged: (index, reason) {
                    setState(() {
                      _current = index;
                    });
                  }),
              items: menuBoxSliders, // list for displaying to in carousel 
            ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: menuHomeBox!.asMap().entries.map((entry) {
            //     return GestureDetector(
            //       onTap: () => _controller.animateToPage(entry.key),
            //       child: Container(
            //         width: 12.0,
            //         height: 12.0,
            //         margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
            //         decoration: BoxDecoration(
            //             shape: BoxShape.circle,
            //             color: mainColor
            //                 .withOpacity(_current == entry.key ? 0.9 : 0.4)),
            //       ),
            //     );
            //   }).toList(),
            // ),
          ],
        ),
      ),
    );
  }
}
