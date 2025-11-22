import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../common/helper/general_helper.dart';
import '../../../models/form/time_attendance/time_attendance_model.dart';
import '../../../threads/eform/eform_threads.dart';

part 'time_attendance_forms_state.dart';

class TimeAttendanceFormsCubit extends Cubit<TimeAttendanceFormsState> {
  TimeAttendanceFormsCubit() : super(TimeAttendanceFormsInitial());

  /// * current page load.
  int _page = 1;

  /// * current page size load.
  int _pageSize = 10;

  /// * End page load
  bool _isEnd = false;
  bool get isEnd => _isEnd;

  List<TimeAttendanceFormItem> contents = [];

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

  // * Load time attendance request eform
  Future<void> loadTimeAttendanceEform({
    String? name,
    bool firstLoad = false,
    bool hasFilter = false,
    bool refresh = false,
    leaveTypeIds,
    statusIds,
    startDate,
    endDate,
  }) async {
    printLoggerDev("loadTimeAttendanceEform ... ");

    // For First load
    if (firstLoad) {
      contents = [];
      _page = 1;
      _isEnd = true;
      emit(TimeAttendanceFormsLoading());
    }

    // For Refresh
    if (refresh == true) {
      contents = [];
      _page = 1;
      _isEnd = true;
      emit(TimeAttendanceFormsLoading());
    }

    // For Filter
    if (hasFilter == true) {
      contents = [];
      _page = 1;
      _isEnd = true;
      emit(TimeAttendanceFormsLoading());
    }

    // For Loading
    if (contents.isEmpty) {
      if (_page == 1) {
        contents = [];
        _page = 1;
        // _pageSize = 1;
        emit(TimeAttendanceFormsLoading());
      }
    } else {
      _page++;
      // _pageSize++;
      // emit(LeaveLoading());
    }

    print("loadTimeAttendanceEform _page : ${_page}, _pageSize : ${_pageSize}");
    print(
        "loadTimeAttendanceEform filter  : ${hasFilter}, leaveTypeIds : ${leaveTypeIds}, statusIds : ${statusIds}, startDate : ${startDate}, endDate : ${endDate}");

    // * Set params for search.
    try {
      List<TimeAttendanceFormItem> items = await searchTimeAttendanceFormPage(
        page: _page,
        pageSize: _pageSize,
        leaveTypeIds: leaveTypeIds,
        statusIds: statusIds,
        startDate: startDate,
        endDate: endDate,
      );

      // * Add content for display.
      contents.addAll(items);

      print(
          "loadTimeAttendanceEform totalRecord  : ${totalRecord}, contents.length : ${contents.length}");

      // * ไม่มีข้อมูลให้่โหลด จะปิด pull to refresh.
      if (totalRecord == contents.length) {
        _isEnd = false;
      }

      emit(TimeAttendanceFormLoadData(contents));
    } catch (e) {
      printLoggerDev("loadTimeAttendanceEform catch e > $e ");
      emit(TimeAttendanceFormsError());
    }
  }

  //* Search Time Attendance Form
  Future<List<TimeAttendanceFormItem>> searchTimeAttendanceFormPage({
    page,
    pageSize,
    leaveTypeIds,
    statusIds,
    startDate,
    endDate,
  }) async {
    var params = {
      "criteria": {
        "startCreatedDate": startDate,
        "endCreatedDate": endDate,
        "statusIds": statusIds ?? []
      },
      "pageSize": pageSize,
      "pageNumber": page,
      "sort": {"column": "0", "direction": "0"}
    };

    printLoggerDev("searchTimeAttendanceFormPage params : $params");

    // * Fetch APIs.
    TimeAttendanceModel response =
        await EFormThreads().timeAttendanceRequestFormsThreads(params: params);

    // * Set total record.
    totalRecord = response.totalItemCount ?? 0;

    printLoggerDev("searchTimeAttendanceFormPage totalRecord : $totalRecord");

    // * Response contents.
    List<TimeAttendanceFormItem> items = response.items ?? [];

    printLoggerDev(
        "TimeAttendanceFormsCubit::searchTimeAttendanceFormPage > EFormThreads::timeAttendanceRequestFormsThreads > response items : $items");

    return items;
  }
}
