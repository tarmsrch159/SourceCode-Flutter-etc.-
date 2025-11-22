import 'dart:convert';
import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/models/attendance_summary_model.dart';
import 'package:hi_tech_app/models/profile_model.dart';
import 'package:hi_tech_app/models/task_home_model.dart';
import 'package:hi_tech_app/service_locator.dart';
import 'package:http/http.dart';

import '../../common/key_pref.dart';
import '../../common/tools/prefs_tools.dart';
import '../../cubit/pincode_login/cubit/pincode_login_cubit.dart';
import '../../gen/strings.g.dart';
import '../../models/attendance_history_model.dart';
// import '../../models/competency_list_model.dart';
import '../../models/competency_list_model.dart';
import '../../models/competency_type_model.dart';
import '../../models/kpis_list_model.dart';
import '../../models/kpis_type_model.dart';
import '../../models/leave_detail_model.dart';
import '../../models/leave_history_model.dart';
import '../../models/leave_history_month_list_model.dart';
import '../../models/leave_model.dart';
import '../../models/leave_permission_model.dart';
import '../../models/leave_shift_model.dart';
import '../../models/leave_timeline_model.dart';
import '../../models/leave_type_model.dart';
import '../../models/nine_box_id_model.dart';
import '../../models/nine_box_model.dart';
import '../../models/pms_model.dart';
import '../../models/task_id_model.dart';
import '../../screen/custom_dialog/show_dialog_slidable/show_dialog.dart';
import '../../screen/otp/otp_screen.dart';
import '../../screen/pdpa_screen.dart';
import '../../screen/pincode/pincode_screen.dart';
import '../../screen/tabbar/root_screen.dart';
import '../../screen/widget/tools/show_snack_bar_widget.dart';
import '../../services/api/eworkflow/eworkflow_services.dart';
import '../../services/core/core.dart';

class EWorkFlowThreads {
  // * Normal login
  Future<void> authThreads(username, password) async {
    print('username : $username');
    print('password : $password');

    // * Set Params.
    var params = {
      "username": username.toString(),
      "password": password.toString(),
      "deviceId": ""
    };
    print(
        "EWorkFlowThreads call EWorkFlowServices::fetchAuth params : $params");

    // * Core service.
    EWorkFlowServices().fetchAuth(params: params).then((value) async {
      print(
          "EWorkFlowThreads call EWorkFlowServices::fetchAuth response value : $value");

      // status 200 save save accessToken and refreshToken
      if (value.containsKey('accessToken')) {
        var accessToken = value['accessToken'];
        var refreshToken = value['refreshToken'];
        print(
            "EWorkFlowThreads call EWorkFlowServices::fetchAuth accessToken : $accessToken");
        print(
            "EWorkFlowThreads call EWorkFlowServices::fetchAuth refreshToken : $refreshToken");

        // save pref.
        prefsSetString(accessTokenPref, accessToken);
        prefsSetString(refreshTokenPref, refreshToken);

        showSnackBarWidget(
            NavigationService.navigatorKey.currentContext!.t.loginSuccessful);

        Future.delayed(const Duration(milliseconds: 1000), () {
          Navigator.pushReplacement(
            NavigationService.navigatorKey.currentContext!,
            MaterialPageRoute(
              builder: (BuildContext context) => const PdpaScreen(),
            ),
          );

          // *  Bypass ใช้ชั่วคราว
          // Navigator.pushReplacement(
          //   NavigationService.navigatorKey.currentContext!,
          //   MaterialPageRoute(
          //     builder: (BuildContext context) => const RootScreen(),
          //   ),
          // );
        });
      } else {
        // ข้อความจาก server
        showSnackBarWidget(
            NavigationService.navigatorKey.currentContext!.t.invalidLogin);
      }
    });
  }

  Future<void> refreshTokenThreads() async {
    // Refresh token.
    String refreshToken = await prefsGetString(refreshTokenPref);

    // * Set Params.
    var params = {
      "refreshToken": refreshToken.toString(),
    };
    print(
        "EWorkFlowThreads::refreshTokenThreads call EWorkFlowServices::refreshTokenThreads params : $params");
    // * Core service.
    EWorkFlowServices().fetchRefreshToken(params: params).then((value) async {
      print(
          "EWorkFlowThreads call EWorkFlowServices::refreshTokenThreads response value : $value");

      // * Status 200 save save accessToken and refreshToken
      if (value.containsKey('accessToken')) {
        var accessToken = value['accessToken'];
        var refreshToken = value['refreshToken'];
        print(
            "EWorkFlowThreads::refreshTokenThreads call EWorkFlowServices::fetchRefreshToken accessToken : $accessToken");
        print(
            "EWorkFlowThreads::refreshTokenThreads call EWorkFlowServices::fetchRefreshToken refreshToken : $refreshToken");

        // save pref.
        prefsSetString(accessTokenPref, accessToken);
        prefsSetString(refreshTokenPref, refreshToken);

        showSnackBarWidget('Refresh Token');
      } else {
        printLoggerDev("Refresh not working");
        // ข้อความจาก server
        showSnackBarWidget('Error refresh token');
      }
    });
  }

  Future<List<dynamic>> taskListThreads() async {
    var response = [];

    // * Set Params.
    var params = {};

    print(
        "EWorkFlowThreads::taskListThreads call EWorkFlowServices::taskList params : $params");

    // * Core service.
    var res = await EWorkFlowServices().fetchTaskList(params: params);

    printLoggerDev(
        "EWorkFlowThread::taskListThreads call EWorkFlowServices::taskList response value : ${res}");

    // * Reponse
    if (res != null) {
      if (res.containsKey('items')) {
        printLoggerDev(
            "EWorkFlowThreads::taskListThreads > items ${res['items']}");
        if (res['items'] != null) {
          for (var element in res['items']) {
            printLoggerDev("EWorkFlowThreads:taskListThreads : ${element}");
            // Map model
            var eleTask = TaskHomeModel.fromJson(element);
            printLoggerDev(
                "EWorkFlowThreads eleTask map model : ${eleTask.toJson()}");
            response.add(eleTask);
          }
          return response;
        }
      }
    }
    return response;
  }

  Future<TaskIdModel?> taskIdThreads(paramsReq) async {
    TaskIdModel? response;

    // * Set Params.
    var params = paramsReq;

    print(
        "EWorkFlowThreads::taskIdThreads call EWorkFlowServices::fetchTaskListId params : ${jsonEncode(params)}");

    // * Core service.
    var res = await EWorkFlowServices().fetchTaskListId(params: params);

    printLoggerDev(
        "EWorkFlowThread::taskIdThreads call EWorkFlowServices::fetchTaskListId response value : ${res}");

    if (res.containsKey('contents')) {
      printLoggerDev("EWorkFlowThreads::taskIdThreads in > res ${res}");
      TaskIdModel response = TaskIdModel.fromJson(res);
      return response;
    }
    return response;
  }

  Future<Map<dynamic, dynamic>> infoProfileThreads() async {
    var params = {};

    print(
        "EWorkFlowThreads::infoProfileThreads -> EWorkFlowServices::fetchProfile params : $params");

    // * Core service.
    var res = await EWorkFlowServices().fetchProfile(params: params);

    print(
        "EWorkFlowThreads::infoProfileThreads -> EWorkFlowServices::fetchProfile res : ${res}");

    if (res.containsKey('item')) {
      var employeeId = res['item']["employeeId"].toString();

      await prefsSetString(employeeIdPref, employeeId);
      // Map model

      ProfileModel item = ProfileModel.fromJson(res['item']);

      print(
          "EWorkFlowThreads::infoProfileThreads -> EWorkFlowServices::fetchProfile item in : ${item}");

      return {"item": item};
    }

    return {"item": {}};
  }

  Future<Map<dynamic, dynamic>> attendanceSummaryThreads(month, year) async {
    // * Set params
    var params = {'month': month, 'year': year};

    print(
        "EWorkFlowThreads::attendanceSummaryThreads -> EWorkFlowServices::fetchAttendanceSummary params : $params");

    // * Core service.
    var res = await EWorkFlowServices().fetchAttendanceSummary(params: params);

    print(
        "EWorkFlowThreads::attendanceSummaryThreads -> EWorkFlowServices::fetchAttendanceSummary res : ${res}");

    if (res.containsKey('item')) {
      // Map model
      AttendanceSummaryModel item =
          AttendanceSummaryModel.fromJson(res['item']);
      return {"item": item};
    }

    return {"item": {}};
  }

  Future<List<PmsModelItem>> pmsThreads(startYear, endYear) async {
    List<PmsModelItem> items = [];

    // * Set Params.
    var params = {'startYear': startYear, 'endYear': endYear};

    print(
        "EWorkFlowThreads::pmsThreads -> EWorkFlowServices::fetchPMS params : $params");

    // * Core service.
    var response = await EWorkFlowServices().fetchPMS(params: params);

    print(
        "EWorkFlowThreads::pmsThreads -> EWorkFlowServices::fetchPMS response : ${response} ${response.runtimeType}");
    if (response.containsKey('items')) {
      // for()

      // Set model
      PmsModel itemsList = PmsModel.fromJson(response);

      List<PmsModelItem> items = itemsList.items;

      return items;
    }

    return items;
  }

  Future<List<KpisTypeModelItem>> kpisTypeThreads() async {
    List<KpisTypeModelItem> items = [];

    // * Set Params.
    var params = {};

    print(
        "EWorkFlowThreads::kpisTypeThreads -> EWorkFlowServices::fetchKpisType params : $params");

    // * Core service.
    var response = await EWorkFlowServices().fetchKpisType(params: params);

    print(
        "EWorkFlowThreads::kpisTypeThreads -> EWorkFlowServices::fetchKpisType response : ${response} ${response.runtimeType}");

    if (response.containsKey('items')) {
      // for()

      // Set model
      KpisTypeModel itemsList = KpisTypeModel.fromJson(response);

      List<KpisTypeModelItem> items = itemsList.items;

      return items;
    }

    return items;
  }

  Future<List<NineBoxModelItem>?> nineBoxThreads() async {
    List<NineBoxModelItem> items = [];

    // * Set Params.
    var params = {};

    print(
        "EWorkFlowThreads::nineBoxThreads -> EWorkFlowServices::nineBoxThreads params : $params");

    // * Core service.
    var response = await EWorkFlowServices().fetchNineBox(params: params);

    print(
        "EWorkFlowThreads::nineBoxThreads -> EWorkFlowServices::nineBoxThreads response : ${response} ${response.runtimeType}");

    if (response.containsKey('items')) {
      // for()

      // Set model
      NineBoxModel itemsList = NineBoxModel.fromJson(response);

      List<NineBoxModelItem>? items = itemsList.items;

      return items;
    }

    return items;
  }

  Future<NineBoxIdModel> nineBoxIdThreads(boxId) async {
    NineBoxIdModel? item;

    // * Set Params.
    var params = {'boxId': boxId};

    print(
        "EWorkFlowThreads::nineBoxIdThreads -> EWorkFlowServices::fetchNineIdBox params : $params");

    // * Core service.
    var response = await EWorkFlowServices().fetchNineBoxId(params: params);

    print(
        "EWorkFlowThreads::nineBoxIdThreads -> EWorkFlowServices::fetchNineIdBox response : ${response} ${response.runtimeType}");

    if (response.containsKey('item')) {
      print(
          "EWorkFlowThreads::nineBoxIdThreads -> EWorkFlowServices::fetchNineIdBox response in : ${response.runtimeType}");

      // Set model
      NineBoxIdModel item = NineBoxIdModel.fromJson(response);

      // NineBoxIdModel().copyWith
      // NineBoxIdItem item
      print(
          "EWorkFlowThreads::nineBoxIdThreads -> EWorkFlowServices::fetchNineIdBox response item : ${item.toJson()}");
      return item;
    }

    return item!;
  }

  Future<LeaveModel> leaveThreads(params) async {
    LeaveModel? item;
    print(
        "EWorkFlowThreads::leaveThreads -> EWorkFlowServices::fetchLeave params : $params");

    // * Core service.
    var response = await EWorkFlowServices().fetchLeave(params: params);

    print(
        "EWorkFlowThreads::leaveThreads -> EWorkFlowServices::fetchLeave response : ${response} ${response.runtimeType}");
    if (response.containsKey('contents')) {
      print(
          "EWorkFlowThreads::leaveThreads -> EWorkFlowServices::fetchLeave response in : ${response.runtimeType}");
      // Set model
      LeaveModel item = LeaveModel.fromJson(response);

      print(
          "EWorkFlowThreads::leaveThreads -> EWorkFlowServices::fetchLeave response item : ${item.toJson()}");

      return item;
    }

    return item!;
  }

  Future<LeaveHistoryModel> leaveHistoryThreads(params) async {
    LeaveHistoryModel? item;
    // var params = params;
    print(
        "EWorkFlowThreads::leaveHistoryThreads -> EWorkFlowServices::fetchLeaveHistory params : $params");

    // * Core service.
    var response = await EWorkFlowServices().fetchLeaveHistory(params: params);

    print(
        "EWorkFlowThreads::leaveHistoryThreads -> EWorkFlowServices::fetchLeaveHistory response : ${response} ${response.runtimeType}");
    if (response.containsKey('item')) {
      print(
          "EWorkFlowThreads::leaveHistoryThreads -> EWorkFlowServices::fetchLeaveHistory response in : ${response.runtimeType}");
      // Set model

      LeaveHistoryModel item = LeaveHistoryModel.fromJson(response);

      print(
          "EWorkFlowThreads::leaveHistoryThreads -> EWorkFlowServices::fetchLeaveHistory response item : ${item.toJson()}");
      return item;
    }

    return item!;
  }

  Future<AttendanceHistoryModel> attendanceHistoryThreads(
      startDate, endDate) async {
    AttendanceHistoryModel? items;

    // * Set Params.
    var params = {'startDate': startDate, 'endDate': endDate};

    print(
        "EWorkFlowThreads::attendanceHistoryThreads -> EWorkFlowServices::fetchAttendanceHistory params : $params");

    // * Core service.
    var response =
        await EWorkFlowServices().fetchAttendanceHistory(params: params);

    print(
        "EWorkFlowThreads::attendanceHistoryThreads > EWorkFlowServices::fetchAttendanceHistory response : ${response} ${response.runtimeType}");

    if (response.containsKey('items')) {
      print(
          "EWorkFlowThreads::attendanceHistoryThreads > EWorkFlowServices::fetchAttendanceHistory response in : ${response.runtimeType}");
      // Set model

      AttendanceHistoryModel items = AttendanceHistoryModel.fromJson(response);

      print(
          "EWorkFlowThreads::leaveHistoryThreads -> EWorkFlowServices::fetchAttendanceHistory response item : ${items.toJson()}");
      return items;
    }

    return items!;
  }

  Future<KpisListModel> kpisListThreads(kpisId) async {
    KpisListModel? items;

    // * Set Params.
    var params = {'kpisId': kpisId};

    print(
        "EWorkFlowThreads::kpisListThreads -> EWorkFlowServices::fetchKpis params : $params");

    // * Core service.
    var response = await EWorkFlowServices().fetchKpis(params: params);

    print(
        "EWorkFlowThreads::kpisListThreads > EWorkFlowServices::fetchKpis response : ${response} ${response.runtimeType}");
    if (response.containsKey('items')) {
      print(
          "EWorkFlowThreads::kpisListThreads > EWorkFlowServices::fetchKpis response in : ${response.runtimeType}");
      // Set model

      KpisListModel items = KpisListModel.fromJson(response);

      print(
          "EWorkFlowThreads::kpisListThreads -> EWorkFlowServices::fetchKpis response item : ${items.toJson()}");
      return items;
    }

    return items!;
  }

  Future<CompetencyTypeModel> competencyTypeThreads() async {
    CompetencyTypeModel? items;

    // * Set Params.
    var params = {};

    print(
        "EWorkFlowThreads::competencyTypeThreads -> EWorkFlowServices::fetchCompetencyType params : $params");

    // * Core service.
    var response =
        await EWorkFlowServices().fetchCompetencyType(params: params);

    print(
        "EWorkFlowThreads::competencyTypeThreads > EWorkFlowServices::fetchCompetencyType response : ${response} ${response.runtimeType}");

    if (response.containsKey('items')) {
      print(
          "EWorkFlowThreads::competencyTypeThreads > EWorkFlowServices::fetchCompetencyType response in : ${response.runtimeType}");
      // Set model

      CompetencyTypeModel items = CompetencyTypeModel.fromJson(response);

      print(
          "EWorkFlowThreads::competencyTypeThreads -> EWorkFlowServices::fetchCompetencyType response item : ${items.toJson()}");
      return items;
    }

    return items!;
  }

  Future<List<CompetencyListItem>> competencyListThreads(competencyId) async {
    List<CompetencyListItem> items = [];

    // * Set Params.
    var params = {"competencyId": competencyId};

    print(
        "EWorkFlowThreads::competencyListThreads -> EWorkFlowServices::fetchCompetency params : $params");

    // * Core service.
    var response = await EWorkFlowServices().fetchCompetency(params: params);

    print(
        "EWorkFlowThreads::competencyListThreads > EWorkFlowServices::fetchCompetency response : ${response} ${response.runtimeType}");
    if (response.containsKey('items')) {
      print(
          "EWorkFlowThreads::competencyListThreads > EWorkFlowServices::fetchCompetency response in : ${response.runtimeType}");
      // Set model

      CompetencyListModel itemsCompetency =
          CompetencyListModel.fromJson(response);

      List<CompetencyListItem> items = itemsCompetency.items!;
      print(
          "EWorkFlowThreads::competencyListThreads -> EWorkFlowServices::fetchCompetency response itemsCompetency : ${itemsCompetency}");
      return items;
    }

    return items;
  }

  Future<List<LeaveHistoryMonthItem>> historyMonthListThreads(
    month,
    leaveTypeIds,
  ) async {
    List<LeaveHistoryMonthItem> items = [];

    // * Set Params.
    var params = {"month": month};

    print(
        "EWorkFlowThreads::historyMonthListThreads -> EWorkFlowServices::fetchLeaveHistoryDetail params : $params");

    // * Core service.
    var response = await EWorkFlowServices()
        .fetchLeaveHistoryDetail(params: params, leaveTypeIds: leaveTypeIds);

    print(
        "EWorkFlowThreads::historyMonthListThreads > EWorkFlowServices::fetchLeaveHistoryDetail response : ${response} ${response.runtimeType}");
    if (response.containsKey('items')) {
      print(
          "EWorkFlowThreads::historyMonthListThreads > EWorkFlowServices::fetchLeaveHistoryDetail response in : ${response.runtimeType}");
      // Set model

      LeaveHistoryMonthListModel itemsHistoryDetail =
          LeaveHistoryMonthListModel.fromJson(response);

      List<LeaveHistoryMonthItem> items = itemsHistoryDetail.items ?? [];
      print(
          "EWorkFlowThreads::historyMonthListThreads -> EWorkFlowServices::fetchLeaveHistoryDetail response items : ${items}");
      return items;
    }

    return items;
  }

  Future<List<LeaveTypeItem>?> leaveTypeThreads() async {
    List<LeaveTypeItem>? items;

    // * Set Params.
    var params = {};

    print(
        "EWorkFlowThreads::leaveTypeThreads -> EWorkFlowServices::fetchLeaveType params : $params");

    // * Core service.
    var response = await EWorkFlowServices().fetchLeaveType(params: params);

    print(
        "EWorkFlowThreads::leaveTypeThreads > EWorkFlowServices::fetchLeaveType response : ${response} ${response.runtimeType}");

    if (response.containsKey('items')) {
      print(
          "EWorkFlowThreads::leaveTypeThreads > EWorkFlowServices::fetchLeaveType response in : ${response.runtimeType}");
      // Set model

      LeaveTypeModel itemsType = LeaveTypeModel.fromJson(response);
      print(
          "EWorkFlowThreads::leaveTypeThreads -> EWorkFlowServices::fetchLeaveType itemsType : ${itemsType.items}");
      print(
          "EWorkFlowThreads::leaveTypeThreads -> EWorkFlowServices::fetchLeaveType response['items'] : ${response['items']}");

      // * Set model
      List<LeaveTypeItem>? items = itemsType.items;

      print(
          "EWorkFlowThreads::leaveTypeThreads -> EWorkFlowServices::fetchLeaveType response items : ${items}");
      return items;
    }

    return items;
  }

  Future<LeaveShiftItem> leaveShiftThreads({startDate, endDate}) async {
    LeaveShiftItem item = LeaveShiftItem.fromJson({});

    // * Set Params.
    var params = {"startDate": startDate, "endDate": endDate};

    print(
        "EWorkFlowThreads::leaveShiftThreads -> EWorkFlowServices::fetchLeaveShift params : $params");

    // * Core service.
    var response = await EWorkFlowServices().fetchLeaveShift(params: params);

    print(
        "EWorkFlowThreads::leaveShiftThreads > EWorkFlowServices::fetchLeaveShift response : ${response} ${response.runtimeType}");
    if (response.containsKey('item')) {
      print(
          "EWorkFlowThreads::leaveShiftThreads > EWorkFlowServices::fetchLeaveShift response in : ${response.runtimeType}");
      // Set model

      LeaveShiftItem item = LeaveShiftItem.fromJson(response['item']);
      print(
          "EWorkFlowThreads::leaveShiftThreads -> EWorkFlowServices::fetchLeaveShift response items : ${item}");
      return item;
    }

    return item;
  }

  Future<LeavePermissionItem> leavePermissionThreads(params) async {
    LeavePermissionItem item = LeavePermissionItem.fromJson({});

    print(
        "EWorkFlowThreads::leavePermissionThreads -> EWorkFlowServices::fetchLeavePermission params : ${jsonEncode(params)}");

    // * Set Params.
    // * Core service.
    var response =
        await EWorkFlowServices().fetchLeavePermission(params: params);

    print(
        "EWorkFlowThreads::leavePermissionThreads > EWorkFlowServices::fetchLeavePermission response : ${response} ${response.runtimeType}");
    if (response.containsKey('item')) {
      print(
          "EWorkFlowThreads::leavePermissionThreads > EWorkFlowServices::fetchLeavePermission response in : ${response.runtimeType}");
      // Set model

      LeavePermissionItem item = LeavePermissionItem.fromJson(response['item']);

      print(
          "EWorkFlowThreads::leavePermissionThreads -> EWorkFlowServices::fetchLeavePermission response items : ${item}");

      return item;
    }
    return item;
  }

  Future<LeaveDetailModel?> leaveDetailThreads(params) async {
    LeaveDetailModel? item;
    // var params = {};
    print(
        "EWorkFlowThreads::leaveDetailThreads -> EWorkFlowServices::fetchLeaveDetail params : $params");

    // * Set Params.
    // * Core service.
    var response = await EWorkFlowServices().fetchLeaveDetail(params: params);

    print(
        "EWorkFlowThreads::leaveDetailThreads > EWorkFlowServices::fetchLeaveDetail response : ${response} ${response.runtimeType}");
    if (response.containsKey('item')) {
      print(
          "EWorkFlowThreads::leaveDetailThreads > EWorkFlowServices::fetchLeaveDetail response in : ${response.runtimeType}");

      print(
          "EWorkFlowThreads::leaveDetailThreads > EWorkFlowServices::fetchLeaveDetail file in : $response['item']['file']}");

      LeaveDetailModel? item = LeaveDetailModel.fromJson(response);

      print(
          "EWorkFlowThreads::leaveDetailThreads -> EWorkFlowServices::fetchLeaveDetail response items : ${item}");

      return item;
    }
    return item;
  }

  Future<LeaveTimelineModel?> leaveTimelineThreads(params) async {
    LeaveTimelineModel? items;

    print(
        "EWorkFlowThreads::leaveTimelineThreads -> EWorkFlowServices::fetchLeaveDetailTimeline params : $params");

    // * Set Params.
    // * Core service.
    var response =
        await EWorkFlowServices().fetchLeaveDetailTimeline(params: params);

    print(
        "EWorkFlowThreads::leaveTimelineThreads > EWorkFlowServices::fetchLeaveDetailTimeline response : ${response} ${response.runtimeType}");

    if (response.containsKey('items')) {
      print(
          "EWorkFlowThreads::leaveTimelineThreads > EWorkFlowServices::fetchLeaveDetailTimeline response in : ${response.runtimeType}");

      LeaveTimelineModel? items = LeaveTimelineModel.fromJson(response);

      print(
          "EWorkFlowThreads::leaveTimelineThreads -> EWorkFlowServices::fetchLeaveDetailTimeline response items : ${items}");

      return items;
    }
    return items;
  }

  // Approve
  Future<void> approveThreads(params) async {
    // * Core service.
    var response =
        await EWorkFlowServices().fetchLeaveDetailApprove(params: params);
    printLogger("approveThreads : ${response} ${response.runtimeType}");
    if (response == "200" || response == 200) {
      // showAboutDialog(context: context)
      showDialogCustom(
          NavigationService.navigatorKey.currentContext!.t.alreadyApproved);
    }
  }

  // Not Approve
  Future<void> notApproveThreads(params) async {
    // * Core service.
    var response =
        await EWorkFlowServices().fetchLeaveDetailNotApprove(params: params);
    printLogger("notApproveThreads : ${response}");
    if (response == "200" || response == 200) {
      showDialogNotApproveCustom(
          NavigationService.navigatorKey.currentContext!.t.notApproved);
    }
  }

  // Not Approve
  Future<dynamic> uploadMediaThreads(params) async {
    // * Core service.
    var response = await EWorkFlowServices().fetchUploadFile(params: params);

    print(
        "EWorkFlowThreads::uploadMediaThreads -> EWorkFlowServices::fetchUploadFile response items : ${response}");

    return response;
  }

  // Leave submit .
  Future<dynamic> leaveSubmitThreads(params) async {
    // * Core service.
    var response =
        await EWorkFlowServices().fetchLeaveSubmitApprove(params: params);

    print(
        "EWorkFlowThreads::leaveSubmitThreads -> EWorkFlowServices::fetchLeaveSubmitApprove response items : ${response}");

    if (response == 200 || response == "200") {
      showDialogCustom(
          NavigationService.navigatorKey.currentContext!.t.approvalHasBeenSent);
    } else {
      showDialogNotApproveCustom(NavigationService
          .navigatorKey.currentContext!.t.failedToSendApproval);
    }
    return response;
  }

  // * ** Phase2
  // * kyc Solution
  Future<void> kycThreads(employeeId, idCard, {params}) async {
    print('employeeId : $employeeId');
    print('idCard : $idCard');

    // * Set Params.
    // var setParams = {
    //   "username": employeeId.toString(),
    //   "password": idCard.toString(),
    //   "deviceId": ""
    // };

    var setParams = params;
    print(
        "EWorkFlowThreads call EWorkFlowServices::kycThreads setParams : ${jsonEncode(setParams)}");

    // * Core service.
    EWorkFlowServices().fetchKYC(params: setParams).then((value) async {
      print(
          "EWorkFlowThreads call EWorkFlowServices::fetchKYC response value : $value");
      // ! status 500 error
      // Response res = value;
      // if (res.statusCode == 500) {
      //   showSnackBarWidget(
      //       NavigationService.navigatorKey.currentContext!.t.usernameNotFound);
      //   return {};
      // }

      // * status 200 save save accessToken and refreshToken
      if (value.containsKey('kycToken')) {
        var kycToken = value['kycToken'];
        print(
            "EWorkFlowThreads call EWorkFlowServices::fetchKYC kycToken : $kycToken");

        // save pref.
        prefsSetString(kycTokenPref, kycToken);

        // showSnackBarWidget(
        //     NavigationService.navigatorKey.currentContext!.t.loginSuccessful);

        // * Goto otp screen
        Future.delayed(const Duration(milliseconds: 1000), () {
          // ignore: use_build_context_synchronously
          Navigator.of(NavigationService.navigatorKey.currentContext!,
                  rootNavigator: true)
              .pushReplacement(
            MaterialPageRoute(
              builder: (context) => OTPScreen(
                  employeeId: employeeId, idCard: idCard, kycToken: kycToken),
            ),
          );
          // Navigator.pushReplacement(
          //   NavigationService.navigatorKey.currentContext!,
          //   MaterialPageRoute(
          //     builder: (BuildContext context) => const PdpaScreen(),
          //   ),
          // );

          // *  Bypass ใช้ชั่วคราว
          // Navigator.pushReplacement(
          //   NavigationService.navigatorKey.currentContext!,
          //   MaterialPageRoute(
          //     builder: (BuildContext context) => const RootScreen(),
          //   ),
          // );
        });
      } else {
        // ข้อความจาก server
        // showSnackBarWidget(
        //     NavigationService.navigatorKey.currentContext!.t.invalidLogin);

        // showSnackBarWidget(NavigationService
        //     .navigatorKey.currentContext!.t.incorrectInformation);

        return {};
      }
    });
  }

  // * otp send
  Future<Map<dynamic, dynamic>> kycOtpSend({params}) async {
    Map<dynamic, dynamic> response = {};
    // * Set Params.
    var setParams = params;
    print(
        "EWorkFlowThreads call EWorkFlowServices::kycThreads setParams : $setParams");

    // * Core service.
    response = await EWorkFlowServices().fetchOtpSend(params: setParams);

    if (response.containsKey('refOTP')) {
      var refOTP = response['refOTP'];
      print(
          "EWorkFlowThreads call EWorkFlowServices::kycOtpSend refOTP : $refOTP");

      return response;
      // showSnackBarWidget(
      //     NavigationService.navigatorKey.currentContext!.t.loginSuccessful);

      // * Goto pin code screen
      // Future.delayed(const Duration(milliseconds: 1000), () {
      //   // ignore: use_build_context_synchronously
      //   Navigator.of(NavigationService.navigatorKey.currentContext!,
      //           rootNavigator: true)
      //       .pushReplacement(
      //     MaterialPageRoute(
      //       builder: (context) => OTPScreen(
      //           employeeId: employeeId, idCard: idCard, kycToken: kycToken),
      //     ),
      //   );
      // });
    } else {
      // ข้อความจาก server
      // showSnackBarWidget(
      //     NavigationService.navigatorKey.currentContext!.t.invalidLogin);
      // showSnackBarWidget(NavigationService
      //     .navigatorKey.currentContext!.t.incorrectInformation);
      // response = {};
      return {};
    }
  }

  // * otp verify
  Future<Map<dynamic, dynamic>> kycOtpVerify({params}) async {
    Map<dynamic, dynamic> response = {};
    // * Set Params.
    var setParams = params;
    print(
        "EWorkFlowThreads call EWorkFlowServices::kycOtpVerify setParams : $setParams");

    // * Core service.
    response = await EWorkFlowServices().fetchOtpVerify(params: setParams);

    if (response.containsKey('resultVerify')) {
      var resultVerify = response['resultVerify'];
      print(
          "EWorkFlowThreads call EWorkFlowServices::kycOtpVerify resultVerify : $resultVerify");

      if (resultVerify) {
        var kycToken = params["kycToken"];
        // * Goto pin code screen
        Navigator.of(NavigationService.navigatorKey.currentContext!,
                rootNavigator: true)
            .pushReplacement(
          MaterialPageRoute(
            builder: (context) => PinCode(kycToken: kycToken),
          ),
        );
        // Future.delayed(const Duration(milliseconds: 1000), () {
        //   // ignore: use_build_context_synchronously
        //   Navigator.of(NavigationService.navigatorKey.currentContext!,
        //           rootNavigator: true)
        //       .pushReplacement(
        //     MaterialPageRoute(
        //       builder: (context) => OTPScreen(
        //           employeeId: employeeId, idCard: idCard, kycToken: kycToken),
        //     ),
        //   );
      } else {
        // showSnackBarWidget(
        //     NavigationService.navigatorKey.currentContext!.t.invalidLogin);

        // * Show dialog
        await showDialogVerifyNotfound();
      }

      return response;
      // showSnackBarWidget(
      //     NavigationService.navigatorKey.currentContext!.t.loginSuccessful);
    } else {
      // ข้อความจาก server
      // * Show dialog
      await showDialogVerifyNotfound();
      // showSnackBarWidget(NavigationService
      //     .navigatorKey.currentContext!.t.incorrectInformation);
      // response = {};
      return {};
    }
  }

  // * kyc profile
  Future<Map<dynamic, dynamic>> kycProfile({params}) async {
    Map<dynamic, dynamic> response = {};
    // * Set Params.
    var setParams = params;
    print(
        "EWorkFlowThreads call EWorkFlowServices::kycProfile setParams : $setParams");

    // * Core service.
    response = await EWorkFlowServices().fetchKycProfile(params: setParams);

    if (response.containsKey('employeeName')) {
      print(
          "EWorkFlowThreads call EWorkFlowServices::kycProfile response : $response");

      return response;
    } else {
      // ข้อความจาก server
      // showSnackBarWidget(
      //     NavigationService.navigatorKey.currentContext!.t.invalidLogin);
      // showSnackBarWidget(NavigationService
      //     .navigatorKey.currentContext!.t.incorrectInformation);
      // response = {};
      return {};
    }
  }

  // * pin code first
  Future<Map<dynamic, dynamic>> pinCodeFirst({params}) async {
    Map<dynamic, dynamic> response = {};
    // * Set Params.
    var setParams = params;
    print(
        "EWorkFlowThreads call EWorkFlowServices::pinCodeFirst setParams : $setParams");

    // * Core service.
    response = await EWorkFlowServices().fetchPinCodeFirst(params: setParams);

    // status 200 save save accessToken and refreshToken
    if (response.containsKey('accessToken')) {
      var accessToken = response['accessToken'];
      var refreshToken = response['refreshToken'];
      print(
          "EWorkFlowThreads call EWorkFlowServices::pinCodeFirst accessToken : $accessToken");
      print(
          "EWorkFlowThreads call EWorkFlowServices::pinCodeFirst refreshToken : $refreshToken");

      // save pref.
      prefsSetString(accessTokenPref, accessToken);
      prefsSetString(refreshTokenPref, refreshToken);

      showSnackBarWidget(
          NavigationService.navigatorKey.currentContext!.t.loginSuccessful);

      Future.delayed(const Duration(milliseconds: 1000), () {
        Navigator.pushReplacement(
          NavigationService.navigatorKey.currentContext!,
          MaterialPageRoute(
            builder: (BuildContext context) => const PdpaScreen(),
          ),
        );

        // *  Bypass ใช้ชั่วคราว
        // Navigator.pushReplacement(
        //   NavigationService.navigatorKey.currentContext!,
        //   MaterialPageRoute(
        //     builder: (BuildContext context) => const RootScreen(),
        //   ),
        // );
      });

      return response;
    } else {
      // ข้อความจาก server
      showSnackBarWidget(
          NavigationService.navigatorKey.currentContext!.t.invalidLogin);
      return response;
    }
  }

  // * otp verify
  Future pinCodeVerify({params}) async {
    Map<dynamic, dynamic> response = {};
    // * Set Params.
    var setParams = params;
    print(
        "EWorkFlowThreads call EWorkFlowServices::pinCodeVerify setParams : $setParams");

    // * Core service.
    response = await EWorkFlowServices().fetchPinCodeVerify(params: setParams);

    if (response.containsKey('resultVerify')) {
      var resultVerify = response['resultVerify'];
      print(
          "EWorkFlowThreads call EWorkFlowServices::pinCodeVerify resultVerify : $resultVerify");

      // printLoggerDev("Threads Notification Background  : $isLogin");
      if (resultVerify) {
        // ใช้เช็ค notification สถานะการ login
        BlocProvider.of<PincodeLoginCubit>(
                NavigationService.navigatorKey.currentContext!,
                listen: false)
            .pincodeLogin(isLogin: true);

        // * เรียกค่าที่เช็ค pincode
        bool isLogin = BlocProvider.of<PincodeLoginCubit>(
                NavigationService.navigatorKey.currentContext!,
                listen: false)
            .isLogin;

        print(
            "EWorkFlowThreads call EWorkFlowServices::pinCodeVerify isLogin : $isLogin");

        // * Goto root screen
        // * Root screen
        Navigator.pushReplacement(
          NavigationService.navigatorKey.currentContext!,
          MaterialPageRoute(
            builder: (BuildContext context) => const RootScreen(),
          ),
        );
      } else {
        showSnackBarWidget(NavigationService
            .navigatorKey.currentContext!.t.incorrectInformation);
      }

      return resultVerify;
    } else {
      // ข้อความจาก server

      showSnackBarWidget(NavigationService
          .navigatorKey.currentContext!.t.incorrectInformation);
      // response = {};
      return false;
    }
  }

  // * change pin-code verify
  Future changePinCodeVerify({params}) async {
    Map<dynamic, dynamic> response = {};
    // * Set Params.
    var setParams = params;
    print(
        "EWorkFlowThreads call EWorkFlowServices::changePinCodeVerify setParams : $setParams");

    // * Core service.
    response = await EWorkFlowServices().fetchPinCodeVerify(params: setParams);

    if (response.containsKey('resultVerify')) {
      var resultVerify = response['resultVerify'];
      print(
          "EWorkFlowThreads call EWorkFlowServices::changePinCodeVerify resultVerify : $resultVerify");

      if (resultVerify) {
      } else {
        showSnackBarWidget(NavigationService
            .navigatorKey.currentContext!.t.incorrectInformation);
      }

      return resultVerify;
    } else {
      // ข้อความจาก server

      showSnackBarWidget(NavigationService
          .navigatorKey.currentContext!.t.incorrectInformation);
      // response = {};
      return false;
    }
  }

  // * change pin-code
  Future changePinCode({params}) async {
    Map<dynamic, dynamic> response = {};
    // * Set Params.
    var setParams = params;
    print(
        "EWorkFlowThreads call EWorkFlowServices::changePinCode setParams : $setParams");

    // * Core service.
    response = await EWorkFlowServices().fetchPinCode(params: setParams);

    return true;
  }
}
