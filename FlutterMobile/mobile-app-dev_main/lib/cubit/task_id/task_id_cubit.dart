import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../common/helper/general_helper.dart';
import '../../models/task_id_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'task_id_state.dart';

class TaskIdCubit extends Cubit<TaskIdState> {
  TaskIdCubit() : super(TaskIdInitial());

  /// * End page load
  bool _isEnd = false;
  bool get isEnd => _isEnd;

  /// * current page load.
  int _page = 1;

  /// * current page size load.
  int _pageSize = 5;

  List<ContentItem> contentTaskItem = [];

  int totalRecord = 0;
  int get totalRecordList => totalRecord;

  // Sort
  String column = "0";
  String direction = "0";

  // criteria
  String startDate = "";
  String endDate = "";
  List leaveTypeIds = [];
  List statusIds = [];

  Future<void> fetchTaskIdApi(params) async {
    emit(TaskIdLoading());
    TaskIdModel? response = await EWorkFlowThreads().taskIdThreads(params);
    print("TaskIdCubit:fetchTaskIdApi > response : ${response}");

    emit(TaskIdLoaded(response));
  }

  Future<void> loadTasks(
      {String? name,
      bool firstLoad = false,
      bool hasFilter = false,
      bool refresh = false,
      bool isLoading = false,
      bool isTaskType = false,
      taskType,
      statusIds,
      startDate,
      endDate}) async {
    printLoggerDev("loadTasks ... ");

    List<ContentItem> newLeave = [];

    // For First load
    if (firstLoad) {
      contentTaskItem = [];
      _page = 1;
      _isEnd = true;
      // set is null
      startDate = null;
      endDate = null;
      emit(TaskIdLoading());
    }

    // For Refresh
    if (refresh == true) {
      contentTaskItem = [];
      _page = 1;
      _isEnd = true;
      emit(TaskIdLoading());
    }

    // For Filter
    if (hasFilter == true) {
      contentTaskItem = [];
      _page = 1;
      _isEnd = true;
      emit(TaskIdLoading());
    }

    // For task type.
    if (isTaskType == true) {
      contentTaskItem = [];
      _page = 1;
      _isEnd = true;
      emit(TaskIdLoading());
    }

    // For Loading
    if (contentTaskItem.isEmpty) {
      if (_page == 1) {
        contentTaskItem = [];
        _page = 1;
        // _pageSize = 1;
        emit(TaskIdLoading());
      }
    } else {
      _page++;
      print("loadTasks else _page : ${_page}, _pageSize : ${_pageSize}");
      // _pageSize++;
      // emit(TaskIdLoading());
    }

    print("loadTasks _page : ${_page}, _pageSize : ${_pageSize}");
    print(
        "loadTasks filter  : ${hasFilter}, statusIds : ${statusIds}, startDate : ${startDate}, endDate : ${endDate}, taskType : ${taskType}");

    try {
      List<ContentItem> items = await searchTasksPage(
        page: _page,
        pageSize: _pageSize,
        statusIds: statusIds,
        startDate: startDate,
        endDate: endDate,
        taskType: taskType,
      );
      contentTaskItem.addAll(items);

      print(
          "loadLeave totalRecord  : ${totalRecord}, contentsLeave.length : ${contentTaskItem.length}");

      if (totalRecord == contentTaskItem.length) {
        _isEnd = false;
      }

      emit(TaskIdLoadData(contentTaskItem, totalRecord));
    } catch (e) {
      printLoggerDev("loadTasks catch e : $e");
      emit(TaskIdError());
    }
  }

  Future<List<ContentItem>> searchTasksPage(
      {page, pageSize, statusIds, startDate, endDate, taskType}) async {
    // emit(TaskIdLoading());
    // int _page = 1;
    // page += _page;

    var params = {
      "page": {
        "sort": {"column": "0", "direction": "0"},
        "criteria": {
          "taskType": taskType ?? 1,
          "startDate": startDate,
          "endDate": endDate,
          // "statusIds": statusIds ?? []
          // "startDate": null,
          // "endDate": null,
          "statusIds": statusIds ?? [1, 2, 3]
        },
        "page": page,
        "pageSize": pageSize
      }
    };

    printLoggerDev(
        "LeaveCubit::searchTasksPage > EWorkFlowThreads::taskIdThreads > page : ${page}, pageSize : ${pageSize}");
    printLoggerDev(
        "LeaveCubit::searchTasksPage > EWorkFlowThreads::taskIdThreads > params : ${jsonEncode(params)}");

    TaskIdModel? response = await EWorkFlowThreads().taskIdThreads(params);
    // response.contents;
    List<ContentItem> items = response!.contents.items;

    totalRecord = response.contents.totalRecord;
    print(
        "LeaveCubit::searchTasksPage > EWorkFlowThreads::taskIdThreads > totalRecord : ${totalRecord} ");

    print(
        "LeaveCubit::searchTasksPage > EWorkFlowThreads::taskIdThreads > response : ${response.toJson()} ");

    print(
        "LeaveCubit::searchTasksPage > EWorkFlowThreads::taskIdThreads > items : ${items}");
    List<ContentItem> leaveItem = [];
    for (ContentItem element in items) {
      leaveItem.add(ContentItem.fromJson(element.toJson()));
    }

    printLoggerDev("LeaveCubit::setParamsLeaveApi > page : ${page}");
    return leaveItem;
  }
}
