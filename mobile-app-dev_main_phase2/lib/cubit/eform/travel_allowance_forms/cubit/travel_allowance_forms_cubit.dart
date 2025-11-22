import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../common/helper/general_helper.dart';
import '../../../../models/form/travel_allowance/travel_allowance_model.dart';
import '../../../../threads/eform/eform_threads.dart';

part 'travel_allowance_forms_state.dart';

class TravelAllowanceFormsCubit extends Cubit<TravelAllowanceFormsState> {
  TravelAllowanceFormsCubit() : super(TravelAllowanceFormsInitial());

  /// * current page load.
  int _page = 1;

  /// * current page size load.
  int _pageSize = 10;

  /// * End page load
  bool _isEnd = false;
  bool get isEnd => _isEnd;

  List<TravelAllowanceItem> contents = [];

  int totalRecord = 0;

  // Sort
  String column = "0";
  String direction = "0";

  // criteria
  String startDate = "";
  String endDate = "";
  List statusIds = [];

  // * Load travel allowance request eform
  Future<void> loadTravelAllowanceEform({
    bool firstLoad = false,
    bool hasFilter = false,
    bool refresh = false,
    statusIds,
    startDate,
    endDate,
  }) async {
    printLoggerDev("loadTravelAllowanceEform ... ");

    // For First load
    if (firstLoad) {
      contents = [];
      _page = 1;
      _isEnd = true;
      emit(TravelAllowanceFormsLoading());
    }

    // For Refresh
    if (refresh == true) {
      contents = [];
      _page = 1;
      _isEnd = true;
      emit(TravelAllowanceFormsLoading());
    }

    // For Filter
    if (hasFilter == true) {
      contents = [];
      _page = 1;
      _isEnd = true;
      emit(TravelAllowanceFormsLoading());
    }

    // For Loading
    if (contents.isEmpty) {
      if (_page == 1) {
        contents = [];
        _page = 1;
        // _pageSize = 1;
        emit(TravelAllowanceFormsLoading());
      }
    } else {
      _page++;
      // _pageSize++;
      // emit(LeaveLoading());
    }

    print(
        "loadTravelAllowanceEform _page : ${_page}, _pageSize : ${_pageSize}");

    // * Set params for search.
    try {
      List<TravelAllowanceItem> items = await searchTravelAllowanceFormPage(
        page: _page,
        pageSize: _pageSize,
        statusIds: statusIds,
        startDate: startDate,
        endDate: endDate,
      );

      // * Add content for display.
      contents.addAll(items);

      print(
          "loadTravelAllowanceEform totalRecord  : ${totalRecord}, contents.length : ${contents.length}");

      // * ไม่มีข้อมูลให้่โหลด จะปิด pull to refresh.
      if (totalRecord == contents.length) {
        _isEnd = false;
      }

      emit(TravelAllowanceFormsLoadedData(contents));
    } catch (e) {
      printLoggerDev("loadTravelAllowanceEform catch e > $e ");
      emit(TravelAllowanceFormsError());
    }
  }

  //* Search Travel Allowance Form
  Future<List<TravelAllowanceItem>> searchTravelAllowanceFormPage({
    page,
    pageSize,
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

    // var params = {
    //   "criteria": {
    //     "startCreatedDate": "2024-01-03T16:47:20.742Z",
    //     "endCreatedDate": "2024-02-08T16:47:20.742Z",
    //     "statusIds": []
    //   },
    //   "pageSize": pageSize,
    //   "pageNumber": page,
    //   "sort": {"column": "0", "direction": "0"}
    // };

    printLoggerDev("searchTravelAllowanceFormPage params : $params");

    // * Fetch APIs.
    TravelAllowanceModel response =
        await EFormThreads().travelAllowanceRequestFormsThreads(params: params);

    // * Set total record.
    totalRecord = response.totalItemCount ?? 0;

    printLoggerDev("searchTravelAllowanceFormPage totalRecord : $totalRecord");

    // * Response contents.
    List<TravelAllowanceItem> items = response.items ?? [];

    printLoggerDev(
        "TravelAllowanceFormsCubit::searchTravelAllowanceFormPage > EFormThreads::timeAttendanceRequestFormsThreads > response items : $items");

    // List<TimeAttendanceFormItem> timeAttendanceFormItem = [];

    return items;
  }
}
