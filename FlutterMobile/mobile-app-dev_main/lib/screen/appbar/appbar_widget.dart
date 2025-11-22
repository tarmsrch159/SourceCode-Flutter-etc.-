import 'package:flutter/material.dart';
import 'package:hi_tech_app/service_locator.dart';

import '../widget/profile_widget.dart';

PreferredSize appbarWidget({title = ""}) {
  return PreferredSize(
    preferredSize: Size.fromHeight(80.0),
    child: AppBar(
      // leading: profileWidget(context),
      flexibleSpace: const Image(
        image: AssetImage('assets/images/header_big.png'),
        fit: BoxFit.cover,
      ),
      // leading: profileWidget(NavigationService.navigatorKey.currentContext!),
      // title: Text(
      //   title,
      //   style: TextStyle(fontSize: 14.0),
      // ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          SizedBox(
            width: 50.0,
            child:
                profileWidget(NavigationService.navigatorKey.currentContext!),
          ),
          Expanded(
            child: Center(
              child: Container(
                margin: EdgeInsets.only(left: 10),
                child: Text(
                  title,
                  style: TextStyle(fontSize: 16.0),
                ),
              ),
            ),
          ),
          const SizedBox(
            width: 50,
          ),
        ],
      ),
      automaticallyImplyLeading: false,
      centerTitle: true,
      actions: [
        // noticationsBadgeWidget(5),
      ],
      backgroundColor: Colors.transparent,
      elevation: 0.0,
    ),
  );
}
