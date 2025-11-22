import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/cubit/eform/approver/search_self_task/cubit/search_self_task_cubit.dart';
import 'package:hi_tech_app/cubit/task_id/task_id_cubit.dart';
import 'package:hi_tech_app/screen/widget/profile_widget.dart';
import 'package:hi_tech_app/screen/widget/tools/loading_widget.dart';
import 'package:intl/intl.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../common/constants/colors.dart';
import '../../common/helper/general_helper.dart';
import '../../cubit/task_home/task_home_cubit.dart';
import '../../gen/strings.g.dart';
import '../../models/form/approver/self_task_model.dart';
import '../../models/task_home_model.dart';
import '../../models/task_id_model.dart';
import '../../service_locator.dart';
import '../../services/tools/fetch_api_cubit.dart';
import '../task/approve_detail_screen.dart';

class TaskEFormWidget extends StatefulWidget {
  const TaskEFormWidget({
    super.key,
  });

  @override
  State<TaskEFormWidget> createState() => _TaskWidgetState();
}

class _TaskWidgetState extends State<TaskEFormWidget> {
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  TaskIdCubit _TaskIdCubit = BlocProvider.of<TaskIdCubit>(
      NavigationService.navigatorKey.currentContext!,
      listen: false);

  List taskDataList = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  Widget taskDeatilWidget(
      {actionTypeName = "",
      Color actionTypeColor = statusTodoColor,
      employeePicture = "",
      taskTypeName = "",
      employeeName = "",
      taskDate = "",
      positionName = "",
      subject = "",
      onTap = Function}) {
    // Color actionTypeColor = statusTodoColor;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // height: 50,
        margin: EdgeInsets.only(bottom: 10.0),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            width: 1.0,
            color: Color(0xffDCE6F7),
          ),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        child:
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          //Box status
          Container(
            width: 20.0,
            // height: 100.0,
            constraints: BoxConstraints(
              maxHeight: 80.0,
            ),
            child: Center(
              child: RotatedBox(
                quarterTurns: 3,
                child: Text(
                  actionTypeName,
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ),
            decoration: BoxDecoration(
              color: actionTypeColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.0),
                bottomLeft: Radius.circular(10.0),
              ),
            ),
          ),
          // Detail
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        // color: Colors.blue,
                        margin: EdgeInsets.only(top: 0.0, right: 10.0),
                        height: 40,
                        width: 40,
                        // child: CircleAvatar(
                        //   backgroundColor: Colors.transparent,
                        //   backgroundImage: AssetImage(
                        //       "assets/icons/default/default_picture.png"),
                        // ),
                        child: employeePicture.isNotEmpty
                            ? CircleAvatar(
                                backgroundImage: NetworkImage(
                                  employeePicture,
                                ),
                              )
                            : CircleAvatar(
                                backgroundColor: Colors.transparent,
                                backgroundImage: AssetImage(
                                    "assets/icons/default/default_picture.png"),
                              ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 0),
                          child: Container(
                            // color: Colors.amber,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(taskTypeName),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    employeeName,
                                    style: TextStyle(
                                      fontSize: 10.0,
                                      color: Color(0xff7A7A7A),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Flexible(
                        child: Container(
                          // color: Colors.amber,
                          // height: 100,
                          child: // Box datetime
                              Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.alarm_outlined, size: 15.0),
                                  SizedBox(
                                    width: 5,
                                  ),
                                  Flexible(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        taskDate,
                                        style: TextStyle(
                                          fontSize: 12.0,
                                          color: Color(0xff868686),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(positionName,
                                    style: TextStyle(
                                        fontSize: 10.0,
                                        color: Color(0xffAFAFAF))),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 50.0),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        subject,
                        style:
                            TextStyle(fontSize: 10.0, color: Color(0xff7A7A7A)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ]),
      ),
    );
  }

  Widget taskDeatilNewWidget({
    actionTypeName = "",
    Color actionTypeColor = statusTodoColor,
    employeePicture = "",
    taskTypeName = "",
    employeeName = "",
    taskDate = "",
    positionName = "",
    subject = "",
    onTap = Function,
    actionTypeStatus = 0,
  }) {
    // Color actionTypeColor = statusTodoColor;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // height: 50,
        margin: EdgeInsets.only(bottom: 10.0),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            width: 1.0,
            color: Color(0xffDCE6F7),
          ),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        child:
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          //Box status
          Container(
            width: 20.0,
            // height: 100.0,
            constraints: const BoxConstraints(maxHeight: 80.0),
            decoration: BoxDecoration(
              color: actionTypeColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10.0),
                bottomLeft: Radius.circular(10.0),
              ),
            ),
            child: Center(
              child: RotatedBox(
                quarterTurns: 3,
                child: Text(
                  actionTypeName,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ),
          ),

          //Box Profile
          Container(
            // color: Colors.blue,
            margin: const EdgeInsets.only(left: 10.0, right: 0.0),
            height: 40,
            width: 40,
            child: employeePicture.isNotEmpty
                ? CircleAvatar(
                    backgroundColor: Colors.white,
                    // backgroundImage: NetworkImage(
                    //   employeePicture,
                    // ),
                    child: ClipOval(
                      child: CachedNetworkImage(
                        imageUrl: employeePicture,
                        placeholder: (context, url) => imageDefault(),
                        errorWidget: (context, url, error) => imageDefault(),
                      ),
                    ),
                  )
                : const CircleAvatar(
                    backgroundColor: Colors.transparent,
                    backgroundImage:
                        AssetImage("assets/icons/default/default_picture.png"),
                  ),
          ),

          // Detail
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 0),
                          child: Container(
                            // color: Colors.amber,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(taskTypeName),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    employeeName,
                                    style: const TextStyle(
                                      fontSize: 10.0,
                                      color: Color(0xff7A7A7A),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Flexible(
                        child: Container(
                          // color: Colors.amber,
                          // height: 100,
                          child: // Box datetime
                              Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.alarm_outlined, size: 15.0),
                                  const SizedBox(width: 5),
                                  Flexible(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        taskDate,
                                        style: const TextStyle(
                                          fontSize: 12.0,
                                          color: Color(0xff868686),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Text(positionName,
                                  softWrap: true,
                                  overflow: TextOverflow.ellipsis,
                                  // maxLines: 2,
                                  style: const TextStyle(
                                      fontSize: 10.0, color: Color(0xffAFAFAF)))
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        subject,
                        style: const TextStyle(
                            fontSize: 10.0, color: Color(0xff7A7A7A)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ]),
      ),
    );
  }

  _onRefreshHome() async {
    print("_onRefreshHome : _onRefreshHome");

    // Fetch api task for home
    BlocProvider.of<TaskHomeCubit>(
            NavigationService.navigatorKey.currentContext!,
            listen: false)
        .fetchTaskApi();

    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use loadFailed(),if no data return,use LoadNodata()
    if (mounted) setState(() {});
    _refreshController.refreshCompleted();
    _refreshController.loadComplete();
  }

  _onRefresh() async {
    print("_onRefresh : _onRefresh");
    // refresh task;
    _TaskIdCubit.loadTasks(refresh: true);
    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use loadFailed(),if no data return,use LoadNodata()
    if (mounted) setState(() {});
    _refreshController.refreshCompleted();
    _refreshController.loadComplete();
  }

  _onLoading() async {
    print("_onLoading : _onLoading");

    // load task;
    _TaskIdCubit.loadTasks();
    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use loadFailed(),if no data return,use LoadNodata()
    if (mounted) setState(() {});

    _refreshController.loadComplete();
  }

  Widget taskBuildWidget() {
    return SizedBox(
      child: BlocBuilder<SearchSelfTaskCubit, SearchSelfTaskState>(
        builder: (context, state) {
          printLoggerDev("state : ${state}");
          // if (state is SearchSelfTaskLoading) {
          //   return Container(
          //     padding: EdgeInsets.all(10.0),
          //     height: 200,
          //     width: double.infinity,
          //     decoration: BoxDecoration(
          //       border: Border.all(color: Color(0xffDCE6F7)),
          //       borderRadius: BorderRadius.all(Radius.circular(10.0)),
          //     ),
          //     child: Center(child: loadingIndicator()),
          //   );
          // }
          if (state is SearchSelfTaskLoading) {
            return Container(
              padding: EdgeInsets.all(10.0),
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Color(0xffDCE6F7)),
                borderRadius: const BorderRadius.all(Radius.circular(10.0)),
              ),
              child: Center(child: loadingIndicator()),
            );
          }

          if (state is SearchSelfTaskLoadedData) {
            List<ItemSelfTask> contentTaskItems = state.contents;

            return SmartRefresher(
              enablePullDown: true,
              enablePullUp: _TaskIdCubit.isEnd,
              controller: _refreshController,
              onRefresh: _onRefresh,
              onLoading: _onLoading,
              child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(0.0, 10.0, 0.0, 0.0),
                  itemCount: contentTaskItems.length,
                  shrinkWrap: true,
                  physics: const ScrollPhysics(),
                  itemBuilder: (context, index) {
                    ItemSelfTask contentTaskItem = contentTaskItems[index];

                    printLoggerDev(
                        "contentTaskItem  ${contentTaskItem.toJson()}");
                    int actionType = contentTaskItem.actionType ?? 0;
                    // var actionTypeName = mapActionType(actionType);
                    var actionTypeName = mapActionTypeX(actionType);
                    // var actionTypeName = "xxx";
                    // // // Action Type = 1
                    Color actionTypeColor = statusTodoColor;
                    if (actionType == 2) {
                      actionTypeColor = statusDoingColor;
                    }

                    if (actionType == 3) {
                      actionTypeColor = statusApproveColor;
                    }

                    String employeePicture =
                        contentTaskItem.employeePicture ?? "";
                    var taskTypeName = contentTaskItem.taskTypeName;
                    var employeeName = contentTaskItem.employeeName;
                    DateTime? taskDate = contentTaskItem.taskDate;
                    final DateFormat formatterTime =
                        DateFormat('dd/MM/yyyy HH:mm:ss');
                    String _taskDate =
                        taskDate != null ? formatterTime.format(taskDate) : "";

                    var positionName = contentTaskItem.positionName;
                    var subject = contentTaskItem.subject;

                    // ignore: prefer_function_declarations_over_variables
                    var onTap = () {
                      ParamsSelfTask? paramsItem = contentTaskItem.params;
                      Params params = Params.fromJson(paramsItem!.toJson());

                      printLoggerDev("Search self task params :${params}");
                      print("actionType task id : $actionType");

                      // Navigator.of(context, rootNavigator: false)
                      //     .push(
                      //   MaterialPageRoute(
                      //     builder: (context) => ApproveDetail(
                      //       boxBtnApprove: widget.boxBtnApprove,
                      //       params: params,
                      //       screenApprove: true,
                      //       profileImageReq: employeePicture,
                      //       profileNameReq: employeeName,
                      //       profilePositionReq: positionName,
                      //       actionTypeStatus: actionType,
                      //     ),
                      //   ),
                      // )
                      //     .then((value) {
                      //   printLoggerDev("Reload task.");
                      //   // Fetch api task for home
                      //   // BlocProvider.of<TaskHomeCubit>(
                      //   //         NavigationService
                      //   //             .navigatorKey.currentContext!,
                      //   //         listen: false)
                      //   //     .fetchTaskApi();
                      //   _TaskIdCubit.loadTasks(refresh: true);
                      // });
                    };

                    // return Text("data");

                    return taskDeatilNewWidget(
                      actionTypeName: actionTypeName,
                      actionTypeColor: actionTypeColor,
                      employeePicture: employeePicture,
                      taskTypeName: taskTypeName,
                      employeeName: employeeName,
                      taskDate: _taskDate,
                      positionName: positionName,
                      subject: subject,
                      onTap: onTap,
                      actionTypeStatus: actionType,
                    );
                  }),
            );
          }

          return Container(
            padding: EdgeInsets.all(10.0),
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(color: Color(0xffDCE6F7)),
              borderRadius: BorderRadius.all(Radius.circular(10.0)),
            ),
            child: Center(child: Text(context.t.dataNotFound)),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return taskBuildWidget();
  }
}
