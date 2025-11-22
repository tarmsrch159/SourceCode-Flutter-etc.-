import 'dart:developer' as developer;

import 'package:flutter/material.dart';

import '../config/config_type.dart';
import '../constants/colors.dart';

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
  // actionTypeConfig;
  // var estateSelected = actionTypeConfig
  //     .firstWhere((element) => element['actionType'] == actionType);
  // print("estateSelected : ${estateSelected['actionTypeName']}");
  // return estateSelected['actionTypeName'].toString();
  String statusName = "";
  for (var element in actionTypeConfig) {
    // print("element : ${element}");
    if (actionType == element['actionType']) {
      statusName = element['actionTypeName'].toString();
    }
  }
  return statusName;
}

String mapActionTypeX(actionType) {
  // actionTypeConfig;
  // var estateSelected = actionTypeConfig
  //     .firstWhere((element) => element['actionType'] == actionType);
  // print("estateSelected : ${estateSelected['actionTypeName']}");
  String statusName = "";
  for (var element in actionTypeConfig) {
    // print("element : ${element}");
    if (actionType == element['actionType']) {
      statusName = element['actionTypeName'].toString();
    }
  }
  return statusName;
}

String mapStatusApprove(status) {
  var estateSelected = statusApprove.firstWhere(
      (element) => element['status'] == status,
      orElse: () => {"stautsName": ""});
  // print("estateSelected mapStatusApprove : ${estateSelected['stautsName']}");
  if (estateSelected.containsKey("stautsName")) {
    return estateSelected['stautsName'].toString();
  }

  return '';
}

Color mapStatusColor(status) {
  // statusColor = statusSaveDrafColor;

  Color statusColor = Colors.black; // Waiting Approve
  if (status == 101) {
    statusColor = statusWiatingColor;
  }
  // Approve
  if (status == 102) {
    statusColor = statusApproveXColor;
  }

  if (status == 103) {
    statusColor = statusNotApproveColor;
  }

  if (status == 104) {
    statusColor = statusRejectColor;
  }
  if (status == 105) {
    statusColor = statusCancelColor;
  }

  if (status == 100) {
    statusColor = statusSaveDrafColor;
  }
  return statusColor;
}
