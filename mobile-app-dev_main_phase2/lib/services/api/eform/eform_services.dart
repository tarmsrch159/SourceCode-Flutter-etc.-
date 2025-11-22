import 'dart:convert';

import '../../../common/api/model/path/eform/api_provider_eform.dart';
import '../../../common/api/model/path/eform/eform_path.dart';
import '../../../common/api/model/path/eform/pure_eform_path.dart';
import '../../../common/helper/general_helper.dart';
import '../../../common/key_pref.dart';
import '../../../common/tools/prefs_tools.dart';

class EFormServices implements PureEFormServices {
  // * Mockup data
  final mockupData = true;

  @override
  Future<dynamic> fetchTimeAttendanceRequestForms(
      {required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    // var paramsx = params;

    printLoggerDev(
        "fetchTimeAttendanceRequestForms params : ${params} > ${params.runtimeType}");

    var paramsT = jsonEncode(params);
    var paramsX = jsonDecode(paramsT);

    print("fetchTimeAttendanceRequestForms paramsT : ${paramsT} ");
    printLoggerDev(
        "fetchTimeAttendanceRequestForms paramsX : ${jsonEncode(paramsX)}");
    printLoggerDev(
        "fetchTimeAttendanceRequestForms accessToken : ${accessToken}");
    var reponse = await ApiProviderEForm.fetchPostJson(
      params: paramsX,
      url: ApiProviderEForm.makeUrl(EFromPath().timeAttendanceRequestForms),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev(
        "fetchTimeAttendanceRequestForms makeUrl : ${ApiProviderEForm.makeUrl(EFromPath().timeAttendanceRequestForms)}");
    printLoggerDev("fetchTimeAttendanceRequestForms reponse : ${reponse}");
    return reponse;
  }

  @override
  Future<dynamic> fetchGetFormsTimeAttendanceRequestForms(
      {required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    // var paramsx = params;

    printLoggerDev(
        "fetchGetFormsTimeAttendanceRequestForms params : ${params} > ${params.runtimeType}");

    var paramsT = jsonEncode(params);
    var paramsX = jsonDecode(paramsT);

    print("fetchGetFormsTimeAttendanceRequestForms paramsT : ${paramsT} ");
    printLoggerDev(
        "fetchGetFormsTimeAttendanceRequestForms paramsX : ${jsonEncode(paramsX)}");
    var reponse = await ApiProviderEForm.fetchPostJson(
      params: paramsX,
      url: ApiProviderEForm.makeUrl(EFromPath().timeAttendanceGetForms),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev(
        "fetchGetFormsTimeAttendanceRequestForms makeUrl : ${ApiProviderEForm.makeUrl(EFromPath().timeAttendanceGetForms)}");
    printLoggerDev(
        "fetchGetFormsTimeAttendanceRequestForms reponse : ${reponse}");
    return reponse;
  }

  @override
  Future<dynamic> fetchGetApprover({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    // var paramsx = params;

    printLoggerDev(
        "fetchGetApprover params : ${params} > ${params.runtimeType}");

    var paramsT = jsonEncode(params);
    var paramsX = jsonDecode(paramsT);

    print("fetchGetApprover paramsT : ${paramsT} ");
    printLoggerDev("fetchGetApprover paramsX : ${jsonEncode(paramsX)}");
    var reponse = await ApiProviderEForm.fetchPostJson(
      params: paramsX,
      url: ApiProviderEForm.makeUrl(EFromPath().getApproveForm),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev(
        "fetchGetApprover makeUrl : ${ApiProviderEForm.makeUrl(EFromPath().getApproveForm)}");
    printLoggerDev("fetchGetApprover reponse : ${reponse}");
    return reponse;
  }

  @override
  Future<dynamic> fetchNotification({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    // var paramsx = params;

    printLoggerDev(
        "fetchNotification params : ${params} > ${params.runtimeType}");

    var paramsT = jsonEncode(params);
    var paramsX = jsonDecode(paramsT);

    print("fetchNotification paramsT : ${paramsT} ");
    printLoggerDev("fetchNotification paramsX : ${jsonEncode(paramsX)}");
    var reponse = await ApiProviderEForm.fetchPostJson(
      params: paramsX,
      url: ApiProviderEForm.makeUrl(EFromPath().notificationList),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev(
        "fetchNotification makeUrl : ${ApiProviderEForm.makeUrl(EFromPath().getApproveForm)}");
    printLoggerDev("fetchNotification reponse : ${jsonEncode(reponse)}");
    return reponse;
  }

  // * Notification is read
  @override
  Future<dynamic> fetchNotificationIsRead({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);

    // * Path api
    var apiUrlPath = ApiProviderEForm.makeUrl(EFromPath().notificationIsRead);

    printLoggerDev(
        "fetchNotificationIsRead params : ${jsonEncode(params)} > ${params.runtimeType}");

    var reponse = await ApiProviderEForm.fetchPostJson(
      params: params,
      url: apiUrlPath,
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev("fetchNotificationIsRead reponse : ${reponse}");
    return reponse;
  }

  @override
  Future<dynamic> saveFormsTimeAttendanceRequestForms(
      {required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    // var paramsx = params;

    printLoggerDev(
        "saveFormsTimeAttendanceRequestForms params : ${jsonEncode(params)} > ${params.runtimeType}");

    // var paramsT = jsonEncode(params);
    // var paramsX = jsonDecode(paramsT);

    // print("saveFormsTimeAttendanceRequestForms paramsT : ${paramsT} ");
    var reponse = await ApiProviderEForm.fetchPostJson(
      params: params,
      url: ApiProviderEForm.makeUrl(EFromPath().timeAttendanceSaveForms),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev("saveFormsTimeAttendanceRequestForms reponse : ${reponse}");
    return reponse;
  }

  @override
  Future<dynamic> submitFormsTimeAttendanceRequestForms(
      {required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);

    printLoggerDev(
        "submitFormsTimeAttendanceRequestForms params : ${jsonEncode(params)} > ${params.runtimeType}");

    var reponse = await ApiProviderEForm.fetchPostJson(
      params: params,
      url: ApiProviderEForm.makeUrl(EFromPath().timeAttendanceSubmitForms),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev(
        "submitFormsTimeAttendanceRequestForms reponse : ${reponse}");
    return reponse;
  }

  // * Travel allowance
  @override
  Future<dynamic> fetchTravelAllowanceRequestForms(
      {required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    // var paramsx = params;

    printLoggerDev(
        "fetchTravelAllowanceRequestForms params : ${params} > ${params.runtimeType}");

    var paramsT = jsonEncode(params);
    var paramsX = jsonDecode(paramsT);

    print("fetchTravelAllowanceRequestForms paramsT : ${paramsT} ");
    printLoggerDev(
        "fetchTravelAllowanceRequestForms paramsX : ${jsonEncode(paramsX)}");
    printLoggerDev(
        "fetchTravelAllowanceRequestForms accessToken : ${accessToken}");
    var reponse = await ApiProviderEForm.fetchPostJson(
      params: paramsX,
      url: ApiProviderEForm.makeUrl(EFromPath().travelAllowanceRequestForms),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev(
        "fetchTravelAllowanceRequestForms makeUrl : ${ApiProviderEForm.makeUrl(EFromPath().travelAllowanceRequestForms)}");
    printLoggerDev("fetchTravelAllowanceRequestForms reponse : ${reponse}");
    return reponse;
  }

  @override
  Future<dynamic> fetchGetFormsTravelAllowanceRequestForms(
      {required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    // var paramsx = params;

    printLoggerDev(
        "fetchGetFormsTimeAttendanceRequestForms params : ${jsonEncode(params)} > ${params.runtimeType}");

    // var paramsT = jsonEncode(params);
    // var paramsX = jsonDecode(paramsT);

    // print("fetchGetFormsTravelAllowanceRequestForms paramsT : ${paramsT} ");
    // printLoggerDev(
    //     "fetchGetFormsTravelAllowanceRequestForms paramsX : ${jsonEncode(paramsX)}");
    var reponse = await ApiProviderEForm.fetchPostJson(
      params: params,
      url: ApiProviderEForm.makeUrl(EFromPath().travelAllowanceGetForms),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev(
        "fetchGetFormsTravelAllowanceRequestForms makeUrl : ${ApiProviderEForm.makeUrl(EFromPath().timeAttendanceGetForms)}");
    printLoggerDev(
        "fetchGetFormsTravelAllowanceRequestForms reponse : ${reponse}");
    return reponse;
  }

  @override
  Future<dynamic> fetchGetCommonLocationList({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);

    printLoggerDev(
        "fetchGetCommonLocationList params : ${jsonEncode(params)} > ${params.runtimeType}");

    var reponse = await ApiProviderEForm.fetchGetJson(
      url: ApiProviderEForm.makeUrl(EFromPath().commonLocationList),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev("fetchGetCommonLocationList reponse : ${reponse}");
    return reponse;
  }

  @override
  Future<dynamic> saveFormsTravelAllowanceRequestForms(
      {required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);
    // var paramsx = params;

    printLoggerDev(
        "saveFormsTravelAllowanceRequestForms params : ${jsonEncode(params)} > ${params.runtimeType}");

    // var paramsT = jsonEncode(params);
    // var paramsX = jsonDecode(paramsT);

    // print("saveFormsTimeAttendanceRequestForms paramsT : ${paramsT} ");
    var reponse = await ApiProviderEForm.fetchPostJson(
      params: params,
      url: ApiProviderEForm.makeUrl(EFromPath().travelAllowanceSaveForms),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev("saveFormsTravelAllowanceRequestForms reponse : ${reponse}");
    return reponse;
  }

  @override
  Future<dynamic> submitFormsTravelAllowanceRequestForms(
      {required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);

    printLoggerDev(
        "submitFormsTravelAllowanceRequestForms params : ${jsonEncode(params)} > ${params.runtimeType}");

    var reponse = await ApiProviderEForm.fetchPostJson(
      params: params,
      url: ApiProviderEForm.makeUrl(EFromPath().travelAllowanceSubmitForms),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev(
        "submitFormsTravelAllowanceRequestForms reponse : ${reponse}");
    return reponse;
  }

  // * Search self task
  @override
  Future<dynamic> fetchSearchSelfTask({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);

    var apiUrlPath = ApiProviderEForm.makeUrl(EFromPath().searchSearchSelfTask);

    printLoggerDev(
        "fetchSearchSelfTask params  ${params.runtimeType} : ${jsonEncode(params)}");

    printLoggerDev("fetchSearchSelfTask apiUrlPath : ${apiUrlPath}");

    var reponse = await ApiProviderEForm.fetchPostJson(
      params: params,
      url: apiUrlPath,
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev("fetchSearchSelfTask reponse : ${reponse}");
    return reponse;
  }

  // * Approve
  @override
  Future<dynamic> eformApprove({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);

    // * Path api
    var apiUrlPath = ApiProviderEForm.makeUrl(EFromPath().approveForm);

    printLoggerDev(
        "eformApprove params : ${jsonEncode(params)} > ${params.runtimeType}");

    var reponse = await ApiProviderEForm.fetchPostJson(
      params: params,
      url: apiUrlPath,
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev("eformApprove reponse : ${reponse}");
    return reponse;
  }

  // * Not Approve
  @override
  Future<dynamic> eformNotApprove({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);

    // * Path api
    var apiUrlPath = ApiProviderEForm.makeUrl(EFromPath().notApproveForm);

    printLoggerDev(
        "eformNotApprove params : ${jsonEncode(params)} > ${params.runtimeType}");

    var reponse = await ApiProviderEForm.fetchPostJson(
      params: params,
      url: apiUrlPath,
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev("eformApprove reponse : ${reponse}");
    return reponse;
  }

  // * Reject
  @override
  Future<dynamic> eformReject({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);

    // * Path api
    var apiUrlPath = ApiProviderEForm.makeUrl(EFromPath().rejectApproveForm);

    printLoggerDev(
        "eformReject params : ${jsonEncode(params)} > ${params.runtimeType}");

    var reponse = await ApiProviderEForm.fetchPostJson(
      params: params,
      url: apiUrlPath,
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev("eformReject reponse : ${reponse}");
    return reponse;
  }

  // * Reject
  @override
  Future<dynamic> eformDelete({required final params}) async {
    String accessToken = await prefsGetString(accessTokenPref);

    // * Path api
    var apiUrlPath = ApiProviderEForm.makeUrl(EFromPath().deleteForm);

    printLoggerDev(
        "eformDelete params : ${jsonEncode(params)} > ${params.runtimeType}");

    var reponse = await ApiProviderEForm.fetchPostJson(
      params: params,
      url: apiUrlPath,
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    printLoggerDev("eformDelete reponse : ${reponse}");
    return reponse;
  }
}
