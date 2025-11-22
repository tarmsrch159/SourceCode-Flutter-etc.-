import 'dart:convert';

import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/services/api/eform/eform_services.dart';

import '../../models/form/approver/self_task_model.dart';
import '../../models/form/get_approver/get_approver_model.dart';
import '../../models/form/time_attendance/get_forms_time_attendance_model.dart';
import '../../models/form/time_attendance/time_attendance_model.dart';
import '../../models/form/travel_allowance/common_location_list_model.dart';
import '../../models/form/travel_allowance/get_forms_travel_allowance_model.dart';
import '../../models/form/travel_allowance/travel_allowance_model.dart';
import '../../models/notification_list_model.dart';

class EFormThreads {
  // * Time Attendance
  // * Get list time attendance
  Future<TimeAttendanceModel> timeAttendanceRequestFormsThreads(
      {params}) async {
    TimeAttendanceModel items = TimeAttendanceModel.fromJson({});

    printLoggerDev("timeAttendanceRequestFormsThreads params : $params");
    // * Core service.
    var response =
        await EFormServices().fetchTimeAttendanceRequestForms(params: params);

    printLoggerDev("timeAttendanceRequestFormsThreads response : $response");

    if (response.containsKey('items')) {
      TimeAttendanceModel items = TimeAttendanceModel.fromJson(response);

      printLoggerDev("timeAttendanceRequestFormsThreads items : $items");
      printLoggerDev(
          "timeAttendanceRequestFormsThreads items xx : ${items.items}");
      return items;
    }

    // TimeAttendanceModel a = TimeAttendanceModel.fromJson(response);
    return items;
  }

  // * Get forms time attendace
  Future<GetFormsTimeAttendanceModel> getFormsTimeAttendanceRequestThreads(
      {params}) async {
    GetFormsTimeAttendanceModel items =
        GetFormsTimeAttendanceModel.fromJson({});

    printLoggerDev("getFormsTimeAttendanceRequestThreads params : $params");
    // * Core service.
    var response = await EFormServices()
        .fetchGetFormsTimeAttendanceRequestForms(params: params);

    printLoggerDev("getFormsTimeAttendanceRequestThreads response : $response");

    if (response.containsKey('requestId')) {
      GetFormsTimeAttendanceModel items =
          GetFormsTimeAttendanceModel.fromJson(response);

      printLoggerDev("getFormsTimeAttendanceRequestThreads items : $items");
      printLoggerDev(
          "getFormsTimeAttendanceRequestThreads items xx : ${items.items}");
      return items;
    }
    return items;
  }

  // * Save form Time Attendance
  Future<void> saveFormTimeAttendace({params}) async {
    printLoggerDev("saveFormTimeAttendace params :  $params");
    // * Core service.
    await EFormServices().saveFormsTimeAttendanceRequestForms(params: params);
  }

  // * Submit form
  Future<void> submitFormTimeAttendace({params}) async {
    printLoggerDev("submitFormTimeAttendace params :  ${jsonEncode(params)}");
    // * Core service.
    await EFormServices().submitFormsTimeAttendanceRequestForms(params: params);
  }

  // * Get approver
  Future<GetApproverModel> getApproverThreads({params}) async {
    GetApproverModel items = GetApproverModel();

    printLoggerDev("getApproverThreads params : ${jsonEncode(params)}");
    // * Core service.
    var response = await EFormServices().fetchGetApprover(params: params);

    printLoggerDev("getApproverThreads response : $response");

    if (response.containsKey('items')) {
      // printLoggerDev("getApproverThreads response item : ${response['items']}");

      List<ItemApprover> itemsx = [];

      for (var element in response["items"]) {
        itemsx.add(ItemApprover.fromJson(element));
      }

      GetApproverModel.fromJson(response);
      // printLoggerDev("getApproverThreads response : $response");
      GetApproverModel items = GetApproverModel.fromJson(response);

      // printLoggerDev("getApproverThreads items : $items");
      // printLoggerDev("getApproverThreads items xx : ${items.items}");
      return items;
    }
    return items;
  }

  // * Notification List
  Future<NotificationListModel> noficationListThreads({params}) async {
    NotificationListModel items = NotificationListModel();

    printLoggerDev("noficationListThreads params : $params");
    // * Core service.
    var response = await EFormServices().fetchNotification(params: params);

    printLoggerDev("noficationListThreads response : $response");

    if (response.containsKey('items')) {
      // printLoggerDev(
      //     "noficationListThreads response item : ${response['items']}");

      List<ItemApprover> itemsx = [];

      for (var element in response["items"]) {
        itemsx.add(ItemApprover.fromJson(element));
      }

      // GetApproverModel.fromJson(response);
      printLoggerDev("noficationListThreads response : $response");
      NotificationListModel items = NotificationListModel.fromJson(response);

      return items;
    }
    return items;
  }

  // * Travel Allowance
  // * Get list travel allowance
  Future<TravelAllowanceModel> travelAllowanceRequestFormsThreads(
      {params}) async {
    TravelAllowanceModel items = TravelAllowanceModel.fromJson({});

    printLoggerDev("travelAllowanceRequestFormsThreads params : $params");
    // * Core service.
    var response =
        await EFormServices().fetchTravelAllowanceRequestForms(params: params);

    printLoggerDev("travelAllowanceRequestFormsThreads response : $response");

    if (response.containsKey('items')) {
      TravelAllowanceModel items = TravelAllowanceModel.fromJson(response);

      printLoggerDev("travelAllowanceRequestFormsThreads items : $items");
      printLoggerDev(
          "travelAllowanceRequestFormsThreads items xx : ${items.items}");
      return items;
    }

    // TimeAttendanceModel a = TimeAttendanceModel.fromJson(response);
    return items;
  }

  // * Get forms time attendace
  Future<GetFormsTravelAllowanceModel> getFormsTravelAllowanceRequestThreads(
      {params}) async {
    GetFormsTravelAllowanceModel items =
        GetFormsTravelAllowanceModel.fromJson({});

    printLoggerDev("getFormsTravelAllowanceRequestThreads params : $params");
    // * Core service.
    var response = await EFormServices()
        .fetchGetFormsTravelAllowanceRequestForms(params: params);

    printLoggerDev(
        "getFormsTravelAllowanceRequestThreads response : $response");

    if (response.containsKey('requestId')) {
      GetFormsTravelAllowanceModel items =
          GetFormsTravelAllowanceModel.fromJson(response);

      printLoggerDev("getFormsTravelAllowanceRequestThreads items : $items");
      printLoggerDev(
          "getFormsTravelAllowanceRequestThreads items xx : ${items.items}");
      return items;
    }
    return items;
  }

  // * Get common location list
  Future<List<ItemCommonLocation>> getCommonLocationListThreads(
      {params}) async {
    List<ItemCommonLocation> items = [];

    printLoggerDev("getCommonLocationListThreads params : $params");
    // * Core service.
    var response =
        await EFormServices().fetchGetCommonLocationList(params: params);

    printLoggerDev("getCommonLocationListThreads response : $response");

    if (response.containsKey('items')) {
      CommonLocationListModel commonLocationList =
          CommonLocationListModel.fromJson(response);

      List<ItemCommonLocation> items = commonLocationList.items ?? [];

      printLoggerDev("getCommonLocationListThreads items  xx : $items");
      return items;
    }
    return items;
  }

  // * Save form travel allowance
  Future<void> saveFormTravelAllowance({params}) async {
    printLoggerDev("saveFormTravelAllowance params :  $params");
    // * Core service.
    await EFormServices().saveFormsTravelAllowanceRequestForms(params: params);
  }

  // * Submit form travel allowance
  Future<void> submitFormTravelAllowance({params}) async {
    printLoggerDev("submitFormTravelAllowance params :  $params");
    // * Core service.
    await EFormServices()
        .submitFormsTravelAllowanceRequestForms(params: params);
  }

  // * Task approver
  // * Search seft task approver
  Future<SelfTaskModel> searchSelfTaskThreads({params}) async {
    SelfTaskModel items = SelfTaskModel.fromJson({});

    printLoggerDev("searchSelfTaskThreads params : $params");
    // * Core service.
    var response = await EFormServices().fetchSearchSelfTask(params: params);

    printLoggerDev("searchSelfTaskThreads response : ${jsonEncode(response)}");

    if (response.containsKey('items')) {
      SelfTaskModel items = SelfTaskModel.fromJson(response);

      printLoggerDev("searchSelfTaskThreads items json : ${items.toJson()}");
      return items;
    }

    // TimeAttendanceModel a = TimeAttendanceModel.fromJson(response);
    return items;
  }

  // * E-Form Approve
  Future<void> eformApproveThreads({params}) async {
    printLoggerDev("eformApproveThreads params :  $params");
    // * Core service.
    await EFormServices().eformApprove(params: params);
  }

  // * E-Form Not-Approve
  Future<void> eformNotApproveThreads({params}) async {
    printLoggerDev("eformNotApproveThreads params :  $params");
    // * Core service.
    await EFormServices().eformNotApprove(params: params);
  }

  // * E-Form Reject
  Future<void> eformRejectThreads({params}) async {
    printLoggerDev("eformRejectThreads params :  $params");
    // * Core service.
    await EFormServices().eformReject(params: params);
  }

  // * E-Form Remove Theards
  Future<void> eformDelete({params}) async {
    printLoggerDev("eformDelete params :  $params");
    // * Core service.
    await EFormServices().eformDelete(params: params);
  }

  // * E-Form notification is read Theards
  Future<void> notificationThreads({params}) async {
    printLoggerDev("notificationThreads params :  $params");
    // * Core service.
    await EFormServices().fetchNotificationIsRead(params: params);
  }
}
