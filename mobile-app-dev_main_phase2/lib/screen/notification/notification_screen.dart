import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/common/helper/formatter_date_helper.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/screen/widget/tools/loading_widget.dart';
import 'package:hi_tech_app/threads/eform/eform_threads.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../common/config/config_type.dart';
import '../../common/constants/colors.dart';
import '../../common/key_pref.dart';
import '../../common/tools/prefs_tools.dart';
import '../../cubit/notification/cubit/nofication_list_cubit.dart';
import '../../gen/strings.g.dart';
import '../../models/notification_list_model.dart';
import '../../models/task_home_model.dart';
import '../../service_locator.dart';
import '../../services/tools/fetch_eform_api_cubit.dart';
import '../eform/forgot_attendance/forgot_approve_detail_screen.dart';
import '../eform/travel_allowance/travel_allowance_approve_detail_screen.dart';
import '../widget/iconButtonBack.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  NoficationListCubit _NoficationListCubit =
      BlocProvider.of<NoficationListCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // Load notification
    // * first load notification
    fetchNotificationListCubit(firstLoad: true);

    // *เข้ามาให้ clear ทุกครั้ง
    Future.delayed(Duration.zero, () async {
      // * คืนค่า threads background of pref
      await prefsSetBool(notificationBackgroundPref, false);
    });
  }

  _onRefresh() async {
    print("_onRefresh : _onRefresh");
    // * Refresh data
    fetchNotificationListCubit(refresh: true);
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use loadFailed(),if no data return,use LoadNodata()
    if (mounted) setState(() {});
    _refreshController.refreshCompleted();
    _refreshController.loadComplete();
  }

  _onLoading() async {
    print("_onLoading : _onLoading");

    // * Fetch load data
    fetchNotificationListCubit();

    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use loadFailed(),if no data return,use LoadNodata()
    if (mounted) setState(() {});

    _refreshController.loadComplete();
  }

  Future<void> tapNavigation({
    required Data data,
    required typeId,
    profileImageReq = "",
    profileNameReq = "",
    profilePositionReq = "",
  }) async {
    // * Type
    // * LeaveOnline = 1
    // * TravelAllowance=3
    // * TimeAttendance=4
    printLoggerDev("typeId : $typeId");
    switch (typeId) {
      case 1:
        break;
      case 3:
        var requestId = data.requestId ?? "";
        Navigator.of(context, rootNavigator: false)
            .push(
          MaterialPageRoute(
            builder: (context) => TravelAllowanceApproveDetailScreen(
                boxBtnApprove: true,
                screenApprove: true,
                requestId: int.parse(requestId),
                profileImageReq: profileImageReq,
                profileNameReq: profileNameReq,
                profilePositionReq: profilePositionReq),
          ),
        )
            .then((value) {
          fetchNotificationListCubit(refresh: true);
        });

        break;
      case 4:
        var requestId = data.requestId ?? "";
        Navigator.of(context, rootNavigator: false)
            .push(
          MaterialPageRoute(
            builder: (context) => ForgotApproveDetail(
                boxBtnApprove: true,
                screenApprove: true,
                requestId: int.parse(requestId),
                profileImageReq: profileImageReq,
                profileNameReq: profileNameReq,
                profilePositionReq: profilePositionReq),
          ),
        )
            .then((value) {
          fetchNotificationListCubit(refresh: true);
        });
        break;
      default:
    }
  }

  Widget itemNotificationWidget({required ItemsNotification item}) {
    // printLoggerDev("ItemsNotification item : ${item.toJson()}");

    var titleText = item.title ?? "";
    DateTime? notificationDate = item.notificationDate;
    var notificationDateTxt = formatterddMMyyyyHelper(notificationDate!);
    var notificationTimeTxt = formatterHHmmHelper(notificationDate);
    var notificationTimeMinuteTxt = "$notificationTimeTxt น.";
    var eventType = item.eventType;
    Data? data = item.data ?? Data();

    //   requestDetailItem.reriodType;
    List _typeNotification =
        typeNotification.where((o) => o['typeId'] == eventType).toList();

    // * Type
    // * LeaveOnline = 1
    // * TravelAllowance =3
    // * TimeAttendance=4
    printLoggerDev("_typeNotification : $_typeNotification");
    var typeId = _typeNotification[0]['typeId'];
    // var typeName = typeId > 0 ? _typeNotification[0]['name'] : "-";
    var typeName = item.typeName ?? "";

    // * Profile
    String profileNameReq = data.requesterName ?? "";
    String profilePositionReq = data.requesterPosition ?? "";
    String profileImageReq = data.requesterPicture ?? "";

    int notiId = item.notiId ?? 0;
    bool isRead = item.isRead ?? true;

    return InkWell(
      onTap: () async {
        var params = {"notiId": notiId};
        // * อ่านข้อความ
        await EFormThreads().notificationThreads(params: params);
        await tapNavigation(
          data: data,
          typeId: typeId,
          profileImageReq: profileImageReq,
          profileNameReq: profileNameReq,
          profilePositionReq: profilePositionReq,
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10.0),
        decoration: BoxDecoration(
          color: isRead
              ? Color.fromARGB(255, 255, 255, 255)
              : Color.fromARGB(255, 243, 243, 243),
          border: Border.all(color: Color.fromARGB(255, 230, 215, 255)),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //  Title label
            SizedBox(
              width: 180.0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "$titleText",
                          style: TextStyle(
                              fontWeight: FontWeight.w500, fontSize: 14.0),
                        ),
                        SizedBox(
                          width: 120.0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                notificationDateTxt,
                                style: TextStyle(fontSize: 10),
                              ),
                              Text(
                                notificationTimeMinuteTxt,
                                style: TextStyle(fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Type
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: Text(
                    "$typeName",
                    maxLines: 2,
                    style: TextStyle(color: mainColor, fontSize: 12.0),
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: iconButtonBack(context),
        flexibleSpace: const Image(
          image: AssetImage('assets/images/header_big.png'),
          fit: BoxFit.cover,
        ),
        title: Text(
          context.t.notification,
          style: TextStyle(fontSize: 16.0),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: BlocBuilder<NoficationListCubit, NoficationListState>(
          builder: (context, state) {
            // * Loading state
            if (state is NotificationLoading) {
              return Center(
                child: loadingIndicator(),
              );
            }

            // * โหลดข้อมูลสำเร็จ
            if (state is NotificationLoadedData) {
              // * Items notification
              List<ItemsNotification> items = state.items;

              return SmartRefresher(
                enablePullDown: true,
                enablePullUp: _NoficationListCubit.isEnd,
                controller: _refreshController,
                onRefresh: _onRefresh,
                onLoading: _onLoading,
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(0.0, 10.0, 0.0, 0.0),
                  itemCount: items.length,
                  shrinkWrap: true,
                  physics: const ScrollPhysics(),
                  itemBuilder: (context, index) {
                    return itemNotificationWidget(item: items[index]);
                  },
                ),
              );
            }

            // * ไม่มีข้อมูล
            return Center(
              child: Text(context.t.dataNotFound),
            );
          },
        ),
      ),
    );
  }
}
