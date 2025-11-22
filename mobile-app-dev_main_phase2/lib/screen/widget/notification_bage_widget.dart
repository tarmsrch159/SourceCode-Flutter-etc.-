import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:hi_tech_app/screen/notification/notification_screen.dart';
import 'package:hi_tech_app/service_locator.dart';

import '../../common/constants/colors.dart';

Widget noticationsBadgeWidget(notiBadgeAmount) {
  // notiBadgeAmount = 11;
  bool _showNotiBadge = notiBadgeAmount > 0;

  return InkWell(
    onTap: () {
      Navigator.of(NavigationService.navigatorKey.currentContext!,
              rootNavigator: false)
          .push(
        MaterialPageRoute(
          builder: (context) => const NotificationScreen(),
        ),
      );
    },
    child: Padding(
      padding: const EdgeInsets.all(10.0),
      child: badges.Badge(
        position: badges.BadgePosition.topEnd(top: 0, end: 0),
        showBadge: _showNotiBadge,
        badgeStyle: const badges.BadgeStyle(
          badgeColor: notiColor,
        ),
        badgeContent: notiBadgeAmount <= 99
            ? notiBadgeAmount < 10
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Text(
                      notiBadgeAmount.toString(),
                      // "1",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10.0,
                      ),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: Text(
                      notiBadgeAmount.toString(),
                      // "13",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10.0,
                      ),
                    ),
                  )
            : const Text(
                "99",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 1.0,
                ),
              ),
        child: IconButton(
            icon: Container(
                margin: EdgeInsets.only(top: 2, right: 6),
                child: const Icon(Icons.notifications_none)),
            onPressed: () {
              Navigator.of(NavigationService.navigatorKey.currentContext!,
                      rootNavigator: false)
                  .push(
                MaterialPageRoute(
                  builder: (context) => const NotificationScreen(),
                ),
              );
            }),
      ),
    ),
  );
}
