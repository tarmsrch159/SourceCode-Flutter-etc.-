import 'package:bloc/bloc.dart';
import 'package:flutter_app_badger/flutter_app_badger.dart';
import 'package:meta/meta.dart';

import '../../../common/helper/general_helper.dart';
import '../../../models/notification_list_model.dart';
import '../../../threads/eform/eform_threads.dart';

part 'nofication_list_state.dart';

class NoficationListCubit extends Cubit<NoficationListState> {
  NoficationListCubit() : super(NoficationListInitial());

  /// * current page load.
  int _page = 1;

  /// * current page size load.
  int _pageSize = 10;

  /// * End page load
  bool _isEnd = false;
  bool get isEnd => _isEnd;

  List<ItemsNotification> contents = [];

  int totalRecord = 0;
  // ข้อความที่ยังไม่ได้อ่าน
  int amountDontRead = 0;
  // Sort
  String column = "0";
  String direction = "0";

  // criteria
  String startDate = "";
  String endDate = "";
  List statusIds = [];

  // * Load notification
  Future<void> loadNotification({
    String? name,
    bool firstLoad = false,
    bool hasFilter = false,
    bool refresh = false,
    statusIds,
    startDate,
    endDate,
  }) async {
    // // * Loading form
    // emit(NotificationLoading());
    // // emit(GetFormsTimeAttendanceError());

    // var params = {"requestId": requestId};
    // // * Fetch APIs.
    // NotificationListModel response =
    //     await EFormThreads().noficationListThreads(params: params);
    // printLoggerDev("fetchNotification response :${response.items}");

    // emit(NotificationLoadedData(response));
    printLoggerDev("loadNotification ... ");

    // For First load
    if (firstLoad) {
      contents = [];
      _page = 1;
      _isEnd = true;
      emit(NotificationLoading());
    }

    // For Refresh
    if (refresh == true) {
      contents = [];
      _page = 1;
      _isEnd = true;
      emit(NotificationLoading());
    }

    // For Filter
    if (hasFilter == true) {
      contents = [];
      _page = 1;
      _isEnd = true;
      emit(NotificationLoading());
    }

    // For Loading
    if (contents.isEmpty) {
      if (_page == 1) {
        contents = [];
        _page = 1;
        // _pageSize = 1;
        emit(NotificationLoading());
      }
    } else {
      _page++;
      // _pageSize++;
      // emit(LeaveLoading());
    }

    print("loadNotification _page : ${_page}, _pageSize : ${_pageSize}");
    print(
        "loadNotification filter  : ${hasFilter}, statusIds : ${statusIds}, startDate : ${startDate}, endDate : ${endDate}");

    // * Set params for search.
    try {
      List<ItemsNotification> items = await searchNotificationPage(
        page: _page,
        pageSize: _pageSize,
        statusIds: statusIds,
        startDate: startDate,
        endDate: endDate,
      );

      // * Add content for display.
      contents.addAll(items);
      print(
          "loadNotification totalRecord  : ${totalRecord}, contents.length : ${contents.length}");
      print("loadNotification amountDontRead  : $amountDontRead");

      // * ไม่มีข้อมูลให้่โหลด จะปิด pull to refresh.
      if (totalRecord == contents.length) {
        _isEnd = false;
      }

      emit(NotificationLoadedData(contents, totalRecord, amountDontRead));
    } catch (e) {
      printLoggerDev("loadTimeAttendanceEform catch e > $e ");
      emit(NotificationError());
    }
  }

  //* Search notification
  Future<List<ItemsNotification>> searchNotificationPage({
    page,
    pageSize,
    statusIds,
    startDate,
    endDate,
  }) async {
    //  var params = {
    //   "page": {
    //     "sort": {"column": "0", "direction": "0"},
    //     "criteria": {
    //       "leaveTypeIds": leaveTypeIds ?? [],
    //       "startDate": startDate,
    //       "endDate": endDate,
    //       "statusIds": statusIds ?? []
    //     },
    //     "page": page,
    //     "pageSize": pageSize
    //   }
    // };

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
      "page": {
        "pageNumber": page,
        "criteria": {},
        "pageSize": pageSize,
        "sort": {"column": "string", "direction": "string"}
      },
      "token": "string"
    };

    printLoggerDev("searchNotificationPage params : $params");

    // * Fetch APIs.
    NotificationListModel response =
        await EFormThreads().noficationListThreads(params: params);

    // * Set total record.
    totalRecord = response.totalItemCount ?? 0;

    // * ข้อความที่ยังไม่ได้อ่าน
    amountDontRead = response.amountDontRead ?? 0;

    // Update app badger
    FlutterAppBadger.updateBadgeCount(amountDontRead);

    printLoggerDev("searchNotificationPage amountDontRead : $amountDontRead");
    printLoggerDev("searchNotificationPage totalRecord : $totalRecord");

    // * Response contents.
    List<ItemsNotification> items = response.items ?? [];

    printLoggerDev(
        "NoficationListCubit::searchNotificationPage > EFormThreads::noficationListThreads > response items : $items");

    // List<TimeAttendanceFormItem> timeAttendanceFormItem = [];

    return items;
  }
}
