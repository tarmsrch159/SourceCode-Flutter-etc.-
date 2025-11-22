import 'dart:developer' as developer;

import '../config/config_type.dart';

bool production = false;
void printLogger(value) {
  print("${value}");
}

void printLoggerDev(value) {
  if (production) {
    print("${value}");
  } else {
    developer.log("${value}");
  }
}

String mapActionType(actionType) {
  actionTypeConfig;
  var estateSelected = actionTypeConfig
      .firstWhere((element) => element['actionType'] == actionType);
  print("estateSelected : ${estateSelected['actionTypeName']}");
  return estateSelected['actionTypeName'].toString();
}

String mapStatusApprove(status) {
  // statusApprove;
  for (var element in statusApprove) {
    // print(
    //     "estateSelected mapStatusApprove element: ${element} , ${element['status'].runtimeType}");
    // print(
    //     "estateSelected mapStatusApprove status: ${status}, ${status.runtimeType}");
  }
  // var estateSelected = statusApprove.firstWhere((element) => element['status'] == status);
  var estateSelected = statusApprove.firstWhere(
      (element) => element['status'] == status,
      orElse: () => {"stautsName": "- $status"});
  // print("estateSelected mapStatusApprove : ${estateSelected['stautsName']}");
  if (estateSelected.containsKey("stautsName")) {
    return estateSelected['stautsName'].toString();
  }

  return '-';
}
