import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:http/http.dart';

import '../../../common/api/model/path/eworkflow/api_provider.dart';
import '../../../common/api/model/path/eworkflow/eworkflow_path.dart';
import '../../../common/api/model/path/eworkflow/pure_eworkflow_path.dart';
import '../../../common/helper/general_helper.dart';
import '../../../common/key_pref.dart';
import '../../../common/tools/prefs_tools.dart';

class EWorkFlowServices implements PureEWorkFlowServices {
  final mockupData = true;

  @override
  Future<dynamic> fetchAuth({required final params}) async {
    // print("EWorkFlowServices::fetchAuth mockupData : $mockupData");
    // if (mockupData == false) {
    //   // Status 200
    //   var loadJson = await rootBundle.loadString('assets/mock/auth/auth.json');
    //   // Status 500
    //   // var loadJson = await rootBundle.loadString('lib/mock/auth/auth500.json');
    //   var response = jsonDecode(loadJson);

    //   printLoggerDev("EWorkFlowServices::fetchAuth response : $response");
    //   if (response.containsKey('accessToken')) {
    //     printLoggerDev(
    //         "EWorkFlowServices::fetchAuth response accessToken : ${response['accessToken']}");
    //   }
    //   return response;
    // }
    var response = await ApiProvider.fetchPostLoginJson(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().authen),
      headers: {},
    );

    return response;
  }

  @override
  Future<dynamic> fetchRefreshToken({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    String refreshToken = await prefsGetString(refreshTokenPref);
    printLoggerDev("fetchRefreshToken accessToken : $accessToken");
    printLoggerDev("fetchRefreshToken refreshToken : $refreshToken");
    // return await ApiProvider.fetchGetJson(
    //   url: ApiProvider.makeUrl(EWorkFlowPath().refreshToken),
    //   headers: {'Authorization': 'Bearer $refreshToken'},
    // );

    return await ApiProvider.fetchPostJson(
      params: {},
      url: ApiProvider.makeUrl(EWorkFlowPath().refreshToken),
      headers: {'Authorization': 'Bearer $refreshToken'},
    );
  }

  @override
  Future<dynamic> fetchTaskList({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    String refreshToken = await prefsGetString(refreshTokenPref);

    // Mockup Data
    // if (mockupData == true) {
    //   // Status 200
    //   var loadJson = await rootBundle.loadString('assets/mock/home/home.json');

    //   var response = await jsonDecode(loadJson);

    //   printLoggerDev("EWorkFlowServices::fetchTaskList response : $response");
    //   //  printLoggerDev("EWorkFlowServices::fetchTaskList response : ${response}");
    //   if (response.containsKey('items')) {
    //     printLoggerDev("EWorkFlowServices::fetchTaskList response success");
    //     return response;
    //   }
    // }

    return await ApiProvider.fetchGetJson(
      url: ApiProvider.makeUrl(EWorkFlowPath().taskList),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchTaskListId({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);

    // Mockup Data
    // if (mockupData == true) {
    //   // Status 200
    //   var loadJson =
    //       await rootBundle.loadString('assets/mock/task/task_id.json');

    //   var response = await jsonDecode(loadJson);

    //   printLoggerDev("EWorkFlowServices::fetchLeaveShift response : $response");
    //   if (response.containsKey('contents')) {
    //     printLoggerDev("EWorkFlowServices::fetchLeaveShift response success");
    //     return response;
    //   }
    // }

    printLoggerDev("fetchTaskListId params : ${params}");

    var paramsT = jsonEncode(params);
    var paramsX = jsonDecode(paramsT);

    printLoggerDev(
        "fetchTaskListId paramsT : ${paramsT} > ${paramsT.runtimeType}");
    print("fetchTaskListId paramsX : ${paramsX} > ${paramsX.runtimeType}");
    // print("fetchTaskListId paramsX criteria : ${paramsX["page"]["criteria"]}");
    var taskId = paramsX["page"]["criteria"]['taskType'];
    // var taskId = 1;
    var path = "${EWorkFlowPath().taskListId}/$taskId";
    printLoggerDev(
        "fetchTaskListId EWorkFlowPath().taskListId : ${EWorkFlowPath().taskListId}");
    printLoggerDev("fetchTaskListId path : $path");

    return await ApiProvider.fetchPostJson(
      params: params,
      url: ApiProvider.makeUrl(path),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchProfile({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    String refreshToken = await prefsGetString(refreshTokenPref);
    print("accessToken : ${accessToken}");
    // Mockup Data
    // if (mockupData == true) {
    //   // Status 200
    //   var loadJson =
    //       await rootBundle.loadString('assets/mock/profile/profile.json');

    //   var response = await jsonDecode(loadJson);

    //   printLoggerDev("EWorkFlowServices::fetchProfile response : $response");
    //   if (response.containsKey('item')) {
    //     printLoggerDev("EWorkFlowServices::fetchProfile response success");
    //     return response;
    //   }
    // }

    return await ApiProvider.fetchGetJson(
      url: ApiProvider.makeUrl(EWorkFlowPath().profile),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchAttendanceSummary({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    String refreshToken = await prefsGetString(refreshTokenPref);
    // Mockup Data
    // if (mockupData == true) {
    //   // Status 200
    //   var loadJson = await rootBundle
    //       .loadString('assets/mock/attendance_summary/attendance_summary.json');

    //   var response = await jsonDecode(loadJson);

    //   printLoggerDev(
    //       "EWorkFlowServices::fetchAttendanceSummary response : $response");
    //   if (response.containsKey('item')) {
    //     printLoggerDev(
    //         "EWorkFlowServices::fetchAttendanceSummary response success");
    //     return response;
    //   }
    // }
    print(
        "EWorkFlowServices::fetchAttendanceSummary params > ${params} = ${params.runtimeType}");

    String month = params['month'];
    String year = params['year'];

    print("EWorkFlowServices::fetchAttendanceSummary month > ${month}");
    print("EWorkFlowServices::fetchAttendanceSummary year > ${year}");

    return await ApiProvider.fetchGetJson(
      url: ApiProvider.makeUrl(
          "${EWorkFlowPath().attendanceSummary}/$month/$year"),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchPMS({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    print("EWorkFlowServices::fetchPMS params > ${params}");

    return await ApiProvider.fetchPostJson(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().pms),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    // return await ApiProvider.fetchGetJson(
    //   url: ApiProvider.makeUrl(EWorkFlowPath().pms),
    //   headers: {'Authorization': 'Bearer $accessToken'},
    // );
  }

  @override
  Future<dynamic> fetchKpis({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    String kpisId = params['kpisId'];
    var path = "${EWorkFlowPath().kpis}/$kpisId/kpis";
    print("path fetchKpis > $path");
    return await ApiProvider.fetchGetJson(
      url: ApiProvider.makeUrl(path),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchKpisType({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    return await ApiProvider.fetchGetJson(
      url: ApiProvider.makeUrl(EWorkFlowPath().kpisType),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchCompetency({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);

    String competencyId = params['competencyId'];
    var path = "${EWorkFlowPath().competency}/$competencyId/competency";
    print("path fetchCompetency > $path");

    return await ApiProvider.fetchGetJson(
      url: ApiProvider.makeUrl(path),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchCompetencyType({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    return await ApiProvider.fetchGetJson(
      url: ApiProvider.makeUrl(EWorkFlowPath().competencyType),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchNineBox({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);

    return await ApiProvider.fetchGetJson(
      url: ApiProvider.makeUrl(EWorkFlowPath().nineBox),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchNineBoxId({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    printLoggerDev("fetchNineBoxId > params : ${params}");
    var boxId = params['boxId'];
    return await ApiProvider.fetchGetJson(
      url: ApiProvider.makeUrl("${EWorkFlowPath().nineBoxId}/$boxId"),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchLeave({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    // var paramsx = params;

    printLoggerDev("fetchLeave params : ${params} > ${params.runtimeType}");

    var paramsT = jsonEncode(params);
    var paramsX = jsonDecode(paramsT);

    print("fetchLeave paramsT : ${paramsT} > ${paramsT.runtimeType}");
    printLoggerDev(
        "fetchLeave paramsX : ${jsonEncode(paramsX)} > ${paramsX.runtimeType}");

    return await ApiProvider.fetchPostJson(
      params: paramsX,
      url: ApiProvider.makeUrl(EWorkFlowPath().leave),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchLeaveType({required final params}) async {
    // Get accessToken
    String accessToken = await prefsGetString(accessTokenPref);
    return await ApiProvider.fetchGetJson(
      url: ApiProvider.makeUrl(EWorkFlowPath().leaveType),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchLeaveShift({required final params}) async {
    // Mockup Data
    // if (mockupData == true) {
    //   // Status 200
    //   var loadJson =
    //       await rootBundle.loadString('assets/mock/leave/leave_shift.json');

    //   var response = await jsonDecode(loadJson);

    //   printLoggerDev("EWorkFlowServices::fetchLeaveShift response : $response");
    //   if (response.containsKey('item')) {
    //     printLoggerDev("EWorkFlowServices::fetchLeaveShift response success");
    //     return response;
    //   }
    // }

    printLoggerDev("fetchLeaveShift params : ${params}");
    var startDate = params['startDate'];
    var endDate = params['endDate'];
    var path =
        "${EWorkFlowPath().leaveShift}?StartDate=${startDate}&EndDate${endDate}";
    print("fetchLeaveShift path : ${path}");

    // Get accessToken
    String accessToken = await prefsGetString(accessTokenPref);
    return await ApiProvider.fetchGetJson(
      url: ApiProvider.makeUrl(path),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchLeavePermission({required final params}) async {
    // if (mockupData == true) {
    //   // Status 200
    //   var loadJson = await rootBundle
    //       .loadString('assets/mock/leave/leave_permission.json');

    //   var response = await jsonDecode(loadJson);

    //   printLoggerDev("EWorkFlowServices::fetchLeaveShift response : $response");
    //   if (response.containsKey('item')) {
    //     printLoggerDev("EWorkFlowServices::fetchLeaveShift response success");
    //     return response;
    //   }
    // }

    String accessToken = await prefsGetString(accessTokenPref);

    return await ApiProvider.fetchPostJson(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().leavePermission),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchDownloadFileId({required final params}) async {
    // Get accessToken
    String accessToken = await prefsGetString(accessTokenPref);
    return await ApiProvider.fetchGetJson(
      url: ApiProvider.makeUrl(EWorkFlowPath().downloadFileId),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchUploadFile({required final params}) async {
    // Get accessToken
    String accessToken = await prefsGetString(accessTokenPref);
    printLoggerDev("fetchUploadFile params : ${params}");
    // Fetch upload file to multipart/form-data.
    return await ApiProvider.fetchPostUpload(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().uploadFile),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchSubmitLeave({required final params}) async {
    // Get accessToken
    String accessToken = await prefsGetString(accessTokenPref);
    // Fetch upload file to multipart/form-data.
    return await ApiProvider.fetchPostUrlencoded(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().submitLeave),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchLeaveHistory({required final params}) async {
    // Get accessToken
    String accessToken = await prefsGetString(accessTokenPref);
    printLoggerDev("fetchLeaveHistory > params : ${params}");
    return await ApiProvider.fetchPostJson(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().leaveHistory),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchLeaveHistoryDetail(
      {required final params, leaveTypeIds}) async {
    String accessToken = await prefsGetString(accessTokenPref);

    printLoggerDev("fetchLeaveHistoryDetail > params : ${params}");
    printLoggerDev("fetchLeaveHistoryDetail > accessToken : ${accessToken}");
    var month = params['month'];
    var params_x = {"leaveTypeIds": leaveTypeIds};

    printLoggerDev("fetchLeaveHistoryDetail > params params_x : ${params_x}");
    var path = "${EWorkFlowPath().leaveHistoryDetail}/$month";
    return await ApiProvider.fetchPostJson(
      params: params_x,
      url: ApiProvider.makeUrl(path),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchLeaveDetail({required final params}) async {
    // Get accessToken
    String accessToken = await prefsGetString(accessTokenPref);

    printLoggerDev(
        "fetchLeaveDetail params : ${params} -- ${params.runtimeType}");

    var paramsReq = jsonDecode(params);
    printLoggerDev(
        "fetchLeaveDetail paramsReq : ${paramsReq} -- ${paramsReq.runtimeType}");
    return await ApiProvider.fetchPostJson(
      params: paramsReq,
      url: ApiProvider.makeUrl(EWorkFlowPath().leaveDetail),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchLeaveDetailTimeline({required final params}) async {
    // Get accessToken
    String accessToken = await prefsGetString(accessTokenPref);

    printLoggerDev(
        "fetchLeaveDetailTimeline params : ${params} -- ${params.runtimeType}");

    var paramsReq = jsonDecode(params);

    return await ApiProvider.fetchPostJson(
      params: paramsReq,
      url: ApiProvider.makeUrl(EWorkFlowPath().leaveDetailTimeline),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchAttendanceHistory({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    return await ApiProvider.fetchPostJson(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().attendanceHistory),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
  }

  @override
  Future<dynamic> fetchLeaveDetailApprove({required final params}) async {
    // Get accessToken
    String accessToken = await prefsGetString(accessTokenPref);

    printLoggerDev(
        "fetchLeaveDetailApprove params : ${params} -- ${params.runtimeType}");

    var paramsReq = jsonDecode(params);
    printLoggerDev(
        "fetchLeaveDetailApprove paramsReq : ${paramsReq} -- ${paramsReq.runtimeType}");

    var response = await ApiProvider.fetchPatchJson(
      params: paramsReq,
      url: ApiProvider.makeUrl(EWorkFlowPath().leaveDetailApprove),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev("fetchLeaveDetailApprove response : ${response}");
    return response;
  }

  @override
  Future<dynamic> fetchLeaveDetailNotApprove({required final params}) async {
    // Get accessToken
    String accessToken = await prefsGetString(accessTokenPref);

    printLoggerDev(
        "fetchLeaveDetailNotApprove params : ${params} -- ${params.runtimeType}");

    var paramsReq = jsonDecode(params);
    printLoggerDev(
        "fetchLeaveDetailNotApprove paramsReq : ${paramsReq} -- ${paramsReq.runtimeType}");

    var response = await ApiProvider.fetchPatchJson(
      params: paramsReq,
      url: ApiProvider.makeUrl(EWorkFlowPath().leaveDetailNotApprove),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
    return response;
  }

  @override
  Future<dynamic> fetchLeaveSubmitApprove({required final params}) async {
    // Get accessToken
    String accessToken = await prefsGetString(accessTokenPref);

    printLoggerDev(
        "fetchLeaveSubmitApprove params: ${jsonEncode(params)} -- ${params.runtimeType}");
    printLoggerDev(
        "fetchLeaveSubmitApprove jsonEncode : ${jsonEncode(params)}");
    // var paramsReq = jsonDecode(params);
    // printLoggerDev(
    //     "fetchLeaveDetailNotApprove paramsReq : ${paramsReq} -- ${paramsReq.runtimeType}");

    var response = await ApiProvider.fetchPostJson(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().leaveSubmit),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
    // return response;
    // return response;
    return 200;
  }

  // * Phase 2
  // * kyc
  @override
  Future<dynamic> fetchKYC({required final params}) async {
    printLoggerDev("fetchKYC params: ${jsonEncode(params)}");

    // Fetch api
    var response = await ApiProvider.fetchPostJson(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().kyc),
      headers: {},
    );

    return response;
  }

  // * isOtp
  @override
  Future<dynamic> fetchIsOtp({required final params}) async {
    printLoggerDev("fetchIsOtp params: ${jsonEncode(params)}");

    // Fetch api
    var response = await ApiProvider.fetchPostJson(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().isOtp),
      headers: {},
    );

    return response;
  }

  // * Otp Send
  @override
  Future<dynamic> fetchOtpSend({required final params}) async {
    printLoggerDev("fetchOtpSend params: ${jsonEncode(params)}");

    // Fetch api
    var response = await ApiProvider.fetchPostJson(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().otpSend),
      headers: {},
    );

    return response;
  }

  // * Otp Verify
  @override
  Future<dynamic> fetchOtpVerify({required final params}) async {
    printLoggerDev("fetchOtpVerify params: ${jsonEncode(params)}");

    // Fetch api
    var response = await ApiProvider.fetchPostJson(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().otpVerify),
      headers: {},
    );

    return response;
  }

  // * Otp Verify
  @override
  Future<dynamic> fetchKycProfile({required final params}) async {
    printLoggerDev("fetchKycProfile params : ${jsonEncode(params)}");

    // Fetch api
    var response = await ApiProvider.fetchPostJson(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().kycProfile),
      headers: {},
    );

    return response;
  }

  // * is pin-code
  @override
  Future<dynamic> fetchIsPinCode({required final params}) async {
    printLoggerDev("fetchIsPinCode params: ${jsonEncode(params)}");

    // Fetch api
    var response = await ApiProvider.fetchPostJson(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().isPinCode),
      headers: {},
    );

    return response;
  }

  // * pin-code first
  @override
  Future<dynamic> fetchPinCodeFirst({required final params}) async {
    printLoggerDev("fetchPinCodeFirst params: ${jsonEncode(params)}");

    // Fetch api
    var response = await ApiProvider.fetchPostJson(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().pinCodeFirst),
      headers: {},
    );

    return response;
  }

  // * pin-code verify
  @override
  Future<dynamic> fetchPinCodeVerify({required final params}) async {
    printLoggerDev("fetchPinCodeVerify params: ${jsonEncode(params)}");

    String accessToken = await prefsGetString(accessTokenPref);

    // Fetch api
    var response = await ApiProvider.fetchPostJson(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().pinCodeVerify),
      headers: {'Authorization': 'Bearer ${accessToken}'},
    );

    return response;
  }

  // * pin-code
  @override
  Future<dynamic> fetchPinCode({required final params}) async {
    printLoggerDev("fetchPinCode params: ${jsonEncode(params)}");

    String accessToken = await prefsGetString(accessTokenPref);

    // Fetch api
    var response = await ApiProvider.fetchPostJson(
      params: params,
      url: ApiProvider.makeUrl(EWorkFlowPath().pinCode),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    return response;
  }
}
