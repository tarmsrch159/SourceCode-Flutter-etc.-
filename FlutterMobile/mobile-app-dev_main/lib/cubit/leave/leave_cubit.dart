import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:meta/meta.dart';

import '../../models/leave_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'leave_state.dart';

class LeaveCubit extends Cubit<LeaveState> {
  LeaveCubit() : super(LeaveInitial());

  /// * current page load.
  int _page = 1;

  /// * current page size load.
  int _pageSize = 5;

  /// * End page load
  bool _isEnd = false;
  bool get isEnd => _isEnd;

  List<LeaveItem> contentsLeave = [];

  int totalRecord = 0;

  // Sort
  String column = "0";
  String direction = "0";

  // criteria
  String startDate = "";
  String endDate = "";
  List leaveTypeIds = [];
  List statusIds = [];

  Map<dynamic, dynamic> paramData = {};

  // ! Not in use.
  Future<void> fetchLeaveApi(params) async {
    emit(LeaveLoading());

    printLoggerDev(
        "LeaveCubit::fetchLeaveApi > EWorkFlowThreads::leaveThreads > params : ${jsonEncode(params)}");

    LeaveModel response = await EWorkFlowThreads().leaveThreads(params);

    print(
        "LeaveCubit::fetchLeaveApi > EWorkFlowThreads::leaveThreads > response : ${response.toJson()} ${response.runtimeType}");

    emit(LeaveLoaded(response));
  }

  Future<void> fetchLeaveCustomApi(params) async {
    LeaveModel response = await EWorkFlowThreads().leaveThreads(params);

    print(
        "LeaveCubit::fetchLeaveCustomApi > EWorkFlowThreads::leaveThreads > response : ${response.toJson()} ${response.runtimeType}");
  }

  // * Load leave list
  Future<void> loadLeave(
      {String? name,
      bool firstLoad = false,
      bool hasFilter = false,
      bool refresh = false,
      leaveTypeIds,
      statusIds,
      startDate,
      endDate}) async {
    printLoggerDev("loadLeave ... ");

    List<LeaveItem> newLeave = [];

    // For First load
    if (firstLoad) {
      contentsLeave = [];
      _page = 1;
      _isEnd = true;
      emit(LeaveLoading());
    }

    // For Refresh
    if (refresh == true) {
      contentsLeave = [];
      _page = 1;
      _isEnd = true;
      emit(LeaveLoading());
    }

    // For Filter
    if (hasFilter == true) {
      contentsLeave = [];
      _page = 1;
      _isEnd = true;
      emit(LeaveLoading());
    }

    // For Loading
    if (contentsLeave.isEmpty) {
      if (_page == 1) {
        contentsLeave = [];
        _page = 1;
        // _pageSize = 1;
        emit(LeaveLoading());
      }
    } else {
      _page++;
      // _pageSize++;
      // emit(LeaveLoading());
    }

    print("loadLeave _page : ${_page}, _pageSize : ${_pageSize}");
    print(
        "loadLeave filter  : ${hasFilter}, leaveTypeIds : ${leaveTypeIds}, statusIds : ${statusIds}, startDate : ${startDate}, endDate : ${endDate}");

    // * Set params for search.
    try {
      List<LeaveItem> items = await searchLeavePage(
        page: _page,
        pageSize: _pageSize,
        leaveTypeIds: leaveTypeIds,
        statusIds: statusIds,
        startDate: startDate,
        endDate: endDate,
      );

      // * Add content for display.
      contentsLeave.addAll(items);

      print(
          "loadLeave totalRecord  : ${totalRecord}, contentsLeave.length : ${contentsLeave.length}");

      // * ไม่มีข้อมูลให้่โหลด จะปิด pull to refresh.
      if (totalRecord == contentsLeave.length) {
        _isEnd = false;
      }

      emit(LeaveLoadData(contentsLeave));
    } catch (e) {
      printLoggerDev("loadLeave catch e > $e ");
      emit(LeaveError());
    }
  }

  //* Search leave data.
  Future<List<LeaveItem>> searchLeavePage({
    page,
    pageSize,
    leaveTypeIds,
    statusIds,
    startDate,
    endDate,
  }) async {
    var params = {
      "page": {
        "sort": {"column": "0", "direction": "0"},
        "criteria": {
          "leaveTypeIds": leaveTypeIds ?? [],
          "startDate": startDate,
          "endDate": endDate,
          "statusIds": statusIds ?? []
        },
        "page": page,
        "pageSize": pageSize
      }
    };

    printLoggerDev(
        "LeaveCubit::searchLeavePage > EWorkFlowThreads::leaveThreads > page : ${page}, pageSize : ${pageSize}");
    printLoggerDev(
        "LeaveCubit::searchLeavePage > EWorkFlowThreads::leaveThreads > params : ${jsonEncode(params)}");

    // * Fetch APIs.
    LeaveModel response = await EWorkFlowThreads().leaveThreads(params);

    // * Response contents.
    List<Item> items = response.contents.items;

    // * Set total record.
    totalRecord = response.contents.totalRecord;

    print(
        "LeaveCubit::searchLeavePage > EWorkFlowThreads::leaveThreads > totalRecord : ${totalRecord} ");

    print(
        "LeaveCubit::searchLeavePage > EWorkFlowThreads::leaveThreads > response : ${response.toJson()} ");

    List<LeaveItem> leaveItem = [];
    for (Item element in items) {
      // * Set data to model.
      leaveItem.add(LeaveItem.fromJson(element.toJson()));
    }

    printLoggerDev("LeaveCubit::setParamsLeaveApi > page : ${page}");
    return leaveItem;
  }
}
