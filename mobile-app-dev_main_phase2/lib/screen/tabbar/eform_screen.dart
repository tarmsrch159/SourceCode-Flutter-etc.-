import 'package:flutter/material.dart';
import 'package:hi_tech_app/screen/base_screen.dart';
import 'package:hi_tech_app/screen/eform/forgot_attendance/forgot_attendance_screen.dart';
import 'package:hi_tech_app/screen/eform/travel_allowance/travel_allowance_screen.dart';

import '../../common/constants/colors.dart';
import '../../gen/strings.g.dart';
import '../appbar/appbar_widget.dart';
import '../widget/profile_widget.dart';

class EFormScreen extends StatefulWidget {
  const EFormScreen({super.key});

  @override
  State<EFormScreen> createState() => _EFormScreenState();
}

class _EFormScreenState extends State<EFormScreen> {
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
      appBarWidget: appbarWidget(
        title: "E-form",
      ),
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
                      // * ใบรับรองเงินเดือน
                      _iconImageMenu(
                        "ใบรับรองเงินเดือน",
                        iconMenuDisableColor,
                        iconMenuTextColor,
                        const AssetImage(
                            'assets/icons/home/slary_certificate.png'),
                        () {
                          print('Role and Responsible');
                        },
                      ),

                      // * ใบรับรองการทำงาน
                      _iconImageMenu(
                          "ใบรับรองการทำงาน",
                          iconMenuDisableColor,
                          iconMenuTextColor,
                          const AssetImage(
                              'assets/icons/home/work_certificate.png'),
                          null),

                      // * ใบลืมรูดบัตร
                      _iconImageMenu(
                          context.t.forgotAttendance,
                          iconMenuColor,
                          iconMenuTextColor,
                          const AssetImage(
                              'assets/icons/home/forgot_swipe_card.png'), () {
                        Navigator.of(context, rootNavigator: true).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                const ForgotAttendanceScreen(),
                          ),
                        );
                      }),

                      // * ใบเบิกค่าเดินทาง / เบี้ยเลี้ยง
                      _iconImageMenu(
                          context.t.travelAllowance,
                          iconMenuColor,
                          iconMenuTextColor,
                          const AssetImage(
                              'assets/icons/home/requesting_travel_allowance.png'),
                          () {
                        Navigator.of(context, rootNavigator: false).push(
                          MaterialPageRoute(
                            builder: (context) => const TravelAllowanceScreen(),
                          ),
                        );
                      }),

                      // * ใบเบิกเงินสดย่อย
                      _iconImageMenu(
                          "ใบเบิกเงินสดย่อย",
                          iconMenuDisableColor,
                          iconMenuTextColor,
                          const AssetImage(
                              'assets/icons/home/petty_cash_receipt.png'),
                          null),

                      // * ขอใช้บริการด้าน IT
                      _iconImageMenu(
                          "ขอใช้บริการด้าน IT",
                          iconMenuDisableColor,
                          iconMenuTextColor,
                          const AssetImage('assets/icons/home/it.png'),
                          null),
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
