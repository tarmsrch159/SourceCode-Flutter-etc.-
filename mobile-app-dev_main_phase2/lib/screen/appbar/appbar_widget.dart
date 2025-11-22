import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/service_locator.dart';

import '../../cubit/notification/cubit/nofication_list_cubit.dart';
import '../widget/notification_bage_widget.dart';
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
            width: 0,
          ),
        ],
      ),
      automaticallyImplyLeading: false,
      centerTitle: true,
      actions: [
        BlocBuilder<NoficationListCubit, NoficationListState>(
          builder: (context, state) {
            if (state is NotificationLoadedData) {
              return noticationsBadgeWidget(state.amountDontRead);
            }
            return noticationsBadgeWidget(0);
          },
        ),
      ],
      backgroundColor: Colors.transparent,
      elevation: 0.0,
    ),
  );
}
