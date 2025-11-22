import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:hi_tech_app/screen/notification/notification_screen.dart';
import 'package:hi_tech_app/service_locator.dart';

import '../../common/constants/colors.dart';

Widget noticationsBadgeWidget(notiBadgeAmount) {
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
      padding: const EdgeInsets.all(0.0),
      child: badges.Badge(
        position: badges.BadgePosition.topEnd(top: 0, end: 3),
        showBadge: _showNotiBadge,
        badgeStyle: const badges.BadgeStyle(
          badgeColor: notiColor,
        ),
        badgeContent: Text(
          notiBadgeAmount.toString(),
          style: const TextStyle(color: Colors.white),
        ),
        child: IconButton(
            icon: const Icon(Icons.notifications_none), onPressed: () {}),
      ),
    ),
  );
}
