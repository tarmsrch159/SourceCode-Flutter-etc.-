import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/cubit/task_id/task_id_cubit.dart';
import 'package:hi_tech_app/screen/widget/tools/loading_widget.dart';
import 'package:intl/intl.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../common/constants/colors.dart';
import '../../common/helper/general_helper.dart';
import '../../cubit/task_home/task_home_cubit.dart';
import '../../gen/strings.g.dart';
import '../../models/task_home_model.dart';
import '../../models/task_id_model.dart';
import '../../service_locator.dart';
import '../../services/tools/fetch_api_cubit.dart';
import '../task/approve_detail_screen.dart';

class TaskWidget extends StatefulWidget {
  final bool filter;
  final bool boxBtnApprove;
  final String screen;
  const TaskWidget({
    super.key,
    this.filter = false,
    this.screen = "",
    required this.boxBtnApprove,
  });

  @override
  State<TaskWidget> createState() => _TaskWidgetState();
}

class _TaskWidgetState extends State<TaskWidget> {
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
    setState(() {
      taskDataList = [
        {
          'name': 'name lst',
          'note': 'ลากิจ Full day 2 day 23/11/2022 to 24/11/2022',
          'position': 'developer',
          'datetime': '15/09/2022 10.30 น.'
        },
        {
          'name': 'namezzzzzzzzzzzzzzzzzzzzzzz lst',
          'note': 'ลากิจ Full day 2 day 23/11/2022 to 24/11/2022',
          'position': 'developer',
          'datetime': '15/09/2022 10.30 น.'
        },
        {
          'name': 'namezzzzzzzzzzzzzzzzzzzzzzz lst',
          'note': 'ลากิจ Full day 2 day 23/11/2022 to 24/11/2022',
          'position': 'developer',
          'datetime': '15/09/2022 10.30 น.'
        },
        {
          'name': 'namezzzzzzzzzzzzzzzzzzzzzzz lst',
          'note': 'ลากิจ Full day 2 day 23/11/2022 to 24/11/2022',
          'position': 'developer',
          'datetime': '15/09/2022 10.30 น.'
        },
        {
          'name': 'namezzzzzzzzzzzzzzzzzzzzzzz lst',
          'note': 'ลากิจ Full day 2 day 23/11/2022 to 24/11/2022',
          'position': 'developer',
          'datetime': '15/09/2022 10.30 น.'
        },
        {
          'name': 'namezzzzzzzzzzzzzzzzzzzzzzz lst',
          'note': 'ลากิจ Full day 2 day 23/11/2022 to 24/11/2022',
          'position': 'developer',
          'datetime': '15/09/2022 10.30 น.'
        }
      ];
    });

    // First fetch data
    // Future.delayed(const Duration(milliseconds: 1000), () async {
    //   printLoggerDev("Fetch data task api params : ${params}");
    //   await fetchTaskIdApiCubit(params);
    // });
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
                    backgroundImage: NetworkImage(
                      employeePicture,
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

  @override
  Widget build(BuildContext context) {
    return widget.screen == "home"
        ? BlocBuilder<TaskHomeCubit, TaskHomeState>(
            builder: (context, state) {
              if (state is TaskHomeInitial) {
                return Container(
                  padding: EdgeInsets.all(10.0),
                  height: 400,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xffDCE6F7)),
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                  child: Center(child: loadingIndicator()),
                );
              }
              if (state is TaskHomeLoading) {
                return Container(
                  padding: EdgeInsets.all(10.0),
                  height: 400,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xffDCE6F7)),
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                  child: Center(child: loadingIndicator()),
                );
              }
              if (state is TaskHomeLoaded) {
                print("TaskHomeCubit list : ${state.list}");
                var lists = state.list;

                print(
                    "TaskHomeCubit list lists : ${lists.length} lists.runtimeType  ${lists.runtimeType}");
                if (lists.isEmpty) {
                  return Container(
                    padding: EdgeInsets.all(10.0),
                    width: double.infinity,
                    height: 400,
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xffDCE6F7)),
                      borderRadius: BorderRadius.all(Radius.circular(10.0)),
                    ),
                    child: Center(
                      child: Text(context.t.dataNotFound),
                    ),
                  );
                }

                return SmartRefresher(
                  enablePullDown: true,
                  enablePullUp: false,
                  controller: _refreshController,
                  onRefresh: _onRefreshHome,
                  // onLoading: _onLoading,
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(0.0, 10.0, 0.0, 0.0),
                    itemCount: lists.length,
                    shrinkWrap: true,
                    physics: const ScrollPhysics(),
                    itemBuilder: (context, index) {
                      TaskHomeModel task = lists[index];

                      var actionType = task.actionType;
                      var actionTypeName = mapActionType(task.actionType);
                      // Action Type = 1
                      Color actionTypeColor = statusTodoColor;
                      if (actionType == 2) {
                        actionTypeColor = statusDoingColor;
                      }

                      if (actionType == 3) {
                        actionTypeColor = statusApproveColor;
                      }

                      DateTime taskDate = task.taskDate;
                      final DateFormat formatterTime =
                          DateFormat('dd/MM/yyyy HH:mm:ss');
                      String _taskDate = formatterTime.format(taskDate);
                      // var params = lists.params;
                      printLoggerDev("task home : ${task}");
                      printLoggerDev("task home _taskDate : ${_taskDate}");

                      var onTap = () {
                        Params params = task.params;
                        printLoggerDev("Home params :${params}");

                        print("actionType task : $actionType");
                        Navigator.of(context, rootNavigator: false)
                            .push(
                          MaterialPageRoute(
                            builder: (context) => ApproveDetail(
                              boxBtnApprove: widget.boxBtnApprove,
                              params: params,
                              screenApprove: true,
                              profileImageReq: task.employeePicture,
                              profileNameReq: task.employeeName,
                              profilePositionReq: task.positionName,
                              actionTypeStatus: actionType,
                            ),
                          ),
                        )
                            .then((value) {
                          printLoggerDev("Reload task.");
                          // Fetch api task for home
                          BlocProvider.of<TaskHomeCubit>(
                                  NavigationService
                                      .navigatorKey.currentContext!,
                                  listen: false)
                              .fetchTaskApi();
                        });
                      };

                      return taskDeatilNewWidget(
                        actionTypeName: actionTypeName,
                        actionTypeColor: actionTypeColor,
                        employeePicture: task.employeePicture,
                        taskTypeName: task.taskTypeName,
                        employeeName: task.employeeName,
                        taskDate: _taskDate,
                        positionName: task.positionName,
                        subject: task.subject,
                        onTap: onTap,
                        actionTypeStatus: actionType,
                      );
                    },
                  ),
                );
              }

              // if(){}

              return Container(
                padding: EdgeInsets.all(10.0),
                height: 400,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xffDCE6F7)),
                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                ),
                child: Center(child: Text(context.t.dataNotFound)),
              );
            },
          )
        : BlocBuilder<TaskIdCubit, TaskIdState>(
            builder: (context, state) {
              printLoggerDev("state : ${state}");
              if (state is TaskIdInitial) {
                return Container(
                  padding: EdgeInsets.all(10.0),
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xffDCE6F7)),
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                  child: Center(child: loadingIndicator()),
                );
              }
              if (state is TaskIdLoading) {
                return Container(
                  padding: EdgeInsets.all(10.0),
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xffDCE6F7)),
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                  child: Center(child: loadingIndicator()),
                );
              }

              if (state is TaskIdLoadData) {
                List<ContentItem> contentTaskItem = state.contentTaskItem;
                return SmartRefresher(
                  enablePullDown: true,
                  enablePullUp: _TaskIdCubit.isEnd,
                  controller: _refreshController,
                  onRefresh: _onRefresh,
                  onLoading: _onLoading,
                  child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(0.0, 10.0, 0.0, 0.0),
                      itemCount: contentTaskItem.length,
                      shrinkWrap: true,
                      physics: const ScrollPhysics(),
                      itemBuilder: (context, index) {
                        var actionType = contentTaskItem[index].actionType;
                        var actionTypeName = mapActionType(actionType);
                        // Action Type = 1
                        Color actionTypeColor = statusTodoColor;
                        if (actionType == 2) {
                          actionTypeColor = statusDoingColor;
                        }

                        if (actionType == 3) {
                          actionTypeColor = statusApproveColor;
                        }

                        var employeePicture =
                            contentTaskItem[index].employeePicture;

                        var taskTypeName = contentTaskItem[index].taskTypeName;
                        var employeeName = contentTaskItem[index].employeeName;
                        DateTime taskDate = contentTaskItem[index].taskDate;
                        final DateFormat formatterTime =
                            DateFormat('dd/MM/yyyy HH:mm:ss');
                        String _taskDate = formatterTime.format(taskDate);

                        var positionName = contentTaskItem[index].positionName;
                        var subject = contentTaskItem[index].subject;
                        // var params = contentItemList[index].params;

                        // ignore: prefer_function_declarations_over_variables
                        var onTap = () {
                          TaskItamParams paramsItem =
                              contentTaskItem[index].params;
                          Params params = Params.fromJson(paramsItem.toJson());

                          printLoggerDev("Home params :${params}");
                          print("actionType task id : $actionType");

                          Navigator.of(context, rootNavigator: false)
                              .push(
                            MaterialPageRoute(
                              builder: (context) => ApproveDetail(
                                boxBtnApprove: widget.boxBtnApprove,
                                params: params,
                                screenApprove: true,
                                profileImageReq: employeePicture,
                                profileNameReq: employeeName,
                                profilePositionReq: positionName,
                                actionTypeStatus: actionType,
                              ),
                            ),
                          )
                              .then((value) {
                            printLoggerDev("Reload task.");
                            // Fetch api task for home
                            // BlocProvider.of<TaskHomeCubit>(
                            //         NavigationService
                            //             .navigatorKey.currentContext!,
                            //         listen: false)
                            //     .fetchTaskApi();
                            _TaskIdCubit.loadTasks(refresh: true);
                          });
                        };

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
          );
  }
}
