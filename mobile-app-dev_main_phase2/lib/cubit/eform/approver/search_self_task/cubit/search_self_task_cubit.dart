import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../common/helper/general_helper.dart';
import '../../../../../models/form/approver/self_task_model.dart';
import '../../../../../threads/eform/eform_threads.dart';

part 'search_self_task_state.dart';

class SearchSelfTaskCubit extends Cubit<SearchSelfTaskState> {
  SearchSelfTaskCubit() : super(SearchSelfTaskInitial());

  /// * current page load.
  int _page = 1;

  /// * current page size load.
  int _pageSize = 10;

  /// * End page load
  bool _isEnd = false;
  bool get isEnd => _isEnd;

  List<ItemSelfTask> contents = [];

  int totalRecord = 0;

  // Sort
  String column = "0";
  String direction = "0";

  // criteria
  String startDate = "";
  String endDate = "";
  List statusIds = [];

  // * Load search task
  Future<void> loadSearchSelfTaskLoad(
      {bool firstLoad = false,
      bool hasFilter = false,
      bool refresh = false,
      statusIds,
      startDate,
      endDate,
      taskType}) async {
    printLoggerDev("SearchSelfTaskLoading ... ");

    // For First load
    if (firstLoad) {
      contents = [];
      _page = 1;
      _isEnd = true;
      emit(SearchSelfTaskLoading());
    }

    // For Refresh
    if (refresh == true) {
      contents = [];
      _page = 1;
      _isEnd = true;
      emit(SearchSelfTaskLoading());
    }

    // For Filter
    if (hasFilter == true) {
      contents = [];
      _page = 1;
      _isEnd = true;
      emit(SearchSelfTaskLoading());
    }

    // For Loading
    if (contents.isEmpty) {
      if (_page == 1) {
        contents = [];
        _page = 1;
        // _pageSize = 1;
        emit(SearchSelfTaskLoading());
      }
    } else {
      _page++;
      // _pageSize++;
      // emit(LeaveLoading());
    }

    print("loadSearchSelfTaskLoad _page : ${_page}, _pageSize : ${_pageSize}");

    // * Set params for search.
    try {
      List<ItemSelfTask> items = await searchSelfTask(
          page: _page,
          pageSize: _pageSize,
          statusIds: statusIds,
          startDate: startDate,
          endDate: endDate,
          taskType: taskType);

      // * Add content for display.
      contents.addAll(items);

      print(
          "loadSearchSelfTaskLoad totalRecord  : ${totalRecord}, contents.length : ${contents.length}");

      // * ไม่มีข้อมูลให้่โหลด จะปิด pull to refresh.
      if (totalRecord == contents.length) {
        _isEnd = false;
      }

      emit(SearchSelfTaskLoadedData(contents, totalRecord));
    } catch (e) {
      printLoggerDev("loadSearchSelfTaskLoad catch e > $e ");
      emit(SearchSelfTaskError());
    }
  }

  //* Search self task
  Future<List<ItemSelfTask>> searchSelfTask(
      {page, pageSize, statusIds, startDate, endDate, taskType}) async {
    // var params = {
    //   "criteria": {
    //     "startCreatedDate": startDate,
    //     "endCreatedDate": endDate,
    //     "statusIds": statusIds ?? []
    //   },
    //   "pageSize": pageSize,
    //   "pageNumber": page,
    //   "sort": {"column": "0", "direction": "0"}
    // };

    var params = {
      "pageNumber": page,
      "criteria": {
        "taskType": taskType,
        "startDate": startDate,
        "endDate": endDate,
        "statusIds": statusIds
      },
      "pageSize": pageSize,
      "sort": {
        "column": "string",
        "direction": "string",
      }
    };

    printLoggerDev("searchSelfTask params : ${jsonEncode(params)}");

    // * Fetch APIs.
    SelfTaskModel response =
        await EFormThreads().searchSelfTaskThreads(params: params);

    // * Set total record.
    totalRecord = response.totalItemCount ?? 0;

    printLoggerDev("searchSelfTask totalRecord : $totalRecord");

    // * Response contents.
    List<ItemSelfTask> items = response.items ?? [];

    printLoggerDev(
        "searchSelfTask > EFormThreads::timeAttendanceRequestFormsThreads > response items : $items");

    return items;
  }
}
