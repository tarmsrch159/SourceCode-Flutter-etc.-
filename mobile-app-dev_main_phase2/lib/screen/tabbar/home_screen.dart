import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/screen/base_screen.dart';
import 'package:hi_tech_app/screen/widget/profile_widget.dart';
import 'package:hi_tech_app/screen/widget/task_widget.dart';
import 'package:hi_tech_app/service_locator.dart';

import '../../common/helper/app_badge_helper.dart';
import '../../cubit/notification/cubit/nofication_list_cubit.dart';
import '../../cubit/profile/profile_cubit.dart';
import '../../cubit/task_home/task_home_cubit.dart';
import '../../event/core/notification_events.dart';
import '../../event/core/tabbar_events.dart';
import '../../event/model/notification_events_args.dart';
import '../../event/model/tabbar_events_args.dart';
import '../../gen/strings.g.dart';
import '../../services/tools/fetch_api_cubit.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';
import '../header/header_large.dart';
import '../widget/card_menu_widget.dart';
import '../widget/notification_bage_widget.dart';
import 'dart:io' show Platform;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    printLoggerDev("connected home_screen");
    // Fetch api refresh.

    // Fetch api task for home
    BlocProvider.of<TaskHomeCubit>(
            NavigationService.navigatorKey.currentContext!,
            listen: false)
        .fetchTaskApi();

    // Fetch api info profile
    BlocProvider.of<ProfileCubit>(
            NavigationService.navigatorKey.currentContext!,
            listen: false)
        .fetchProfileApi();

    // fetch nine box type.
    fetchNineBoxApiCubit();

    // * update badge icon total
    initPlatformUPdateBadgeState();
    // String pincodeFromHive = await HiveTools().getPincode();
    // NotificationEvents.events.subscribe((NotificationEventsArgs? state) {
    //   String? payloadStr = state!.payload;
    //   printLoggerDev(
    //       "selectNotificationStream NotificationEvents state : ${payloadStr}");
    //   printLoggerDev(
    //       "selectNotificationStream NotificationEvents state : ${payloadStr.runtimeType}");
    // });
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      appBarWidget: AppBar(
        // leading: profileWidget(context),
        // title: Text(
        //   context.t.personalInfo,
        //   style: TextStyle(fontSize: 14.0),
        // ),
        // title: Container(
        //   height: 100.0,
        //   margin: EdgeInsets.only(right: 50),
        //   decoration: const BoxDecoration(
        //     image: DecorationImage(
        //       image: AssetImage('assets/images/logo_header.png'),
        //     ),
        //   ),
        // ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Container(
              width: 50.0,
              child: profileWidget(context),
            ),
            Expanded(
              child: Center(
                child: Container(
                  height: 100.0,
                  width: 120.0,
                  // width: 100.0,
                  // margin: EdgeInsets.only(left: 60),
                  margin: EdgeInsets.only(left: 0),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/logo_header.png'),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              // width: 100,
              child: BlocBuilder<NoficationListCubit, NoficationListState>(
                builder: (context, state) {
                  if (state is NotificationLoadedData) {
                    return noticationsBadgeWidget(state.amountDontRead);
                  }
                  return noticationsBadgeWidget(0);
                },
              ),
            ),
          ],
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
        // actions: [
        //   noticationsBadgeWidget(5),
        // ],
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      child: Column(
        children: [
          Stack(
            children: [
              headerLarge(context),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  margin: EdgeInsets.only(
                    top: Platform.isAndroid ? 90 : 100,
                  ),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 23, 19, 19),
                    border: Border.all(
                      width: 1.0,
                      color: Color(0xffCACACA),
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(14)),
                  ),
                  child: CardMenuWidget(),
                ),
              ),
            ],
          ),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
              // padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BlocBuilder<TaskHomeCubit, TaskHomeState>(
                          builder: (context, state) {
                            if (state is TaskHomeLoaded) {
                              print("TaskHomeCubit Home list : ${state.list}");
                              var lists = state.list;
                              return Text(
                                '${context.t.taskList} (${lists.length})',
                                // style: TextStyle(
                                //   fontWeight: FontWeight.bold,
                                // ),
                              );
                            }
                            return Text(
                              '${context.t.taskList} (0)',
                            );
                          },
                        ),
                        InkWell(
                          onTap: () {
                            TabbarEvents.events.broadcast(TabbarEventsArgs(4));
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 4),
                            child: Text(
                              context.t.viewAll,
                              style: TextStyle(color: mainColor, fontSize: 12),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  Flexible(
                    // height: 300,
                    child: TaskWidget(
                      boxBtnApprove: true,
                      screen: "home",
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
