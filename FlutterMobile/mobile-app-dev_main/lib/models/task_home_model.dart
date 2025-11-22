import 'dart:convert';

class TaskHomeModel {
  int taskTypeId;
  String taskTypeName;
  String employeeName;
  String employeePicture;
  String positionName;
  DateTime taskDate;
  String subject;
  int actionType;
  Params params;

  TaskHomeModel({
    required this.taskTypeId,
    required this.taskTypeName,
    required this.employeeName,
    required this.employeePicture,
    required this.positionName,
    required this.taskDate,
    required this.subject,
    required this.actionType,
    required this.params,
  });

  TaskHomeModel copyWith({
    int? taskTypeId,
    String? taskTypeName,
    String? employeeName,
    String? employeePicture,
    String? positionName,
    DateTime? taskDate,
    String? subject,
    int? actionType,
    Params? params,
  }) =>
      TaskHomeModel(
        taskTypeId: taskTypeId ?? this.taskTypeId,
        taskTypeName: taskTypeName ?? this.taskTypeName,
        employeeName: employeeName ?? this.employeeName,
        employeePicture: employeePicture ?? this.employeePicture,
        positionName: positionName ?? this.positionName,
        taskDate: taskDate ?? this.taskDate,
        subject: subject ?? this.subject,
        actionType: actionType ?? this.actionType,
        params: params ?? this.params,
      );

  factory TaskHomeModel.fromRawJson(String str) =>
      TaskHomeModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TaskHomeModel.fromJson(Map<String, dynamic> json) => TaskHomeModel(
        taskTypeId: json["taskTypeId"],
        taskTypeName: json["taskTypeName"],
        employeeName: json["employeeName"],
        employeePicture: json["employeePicture"],
        positionName: json["positionName"],
        taskDate: DateTime.parse(json["taskDate"]),
        subject: json["subject"],
        actionType: json["actionType"],
        params: Params.fromJson(json["params"]),
      );

  Map<String, dynamic> toJson() => {
        "taskTypeId": taskTypeId,
        "taskTypeName": taskTypeName,
        "employeeName": employeeName,
        "employeePicture": employeePicture,
        "positionName": positionName,
        "taskDate": taskDate.toIso8601String(),
        "subject": subject,
        "actionType": actionType,
        "params": params.toJson(),
      };
}

class Params {
  DateTime startDate;
  DateTime endDate;
  int leaveTypeId;
  int employeeId;

  Params({
    required this.startDate,
    required this.endDate,
    required this.leaveTypeId,
    required this.employeeId,
  });

  Params copyWith({
    DateTime? startDate,
    DateTime? endDate,
    int? leaveTypeId,
    int? employeeId,
  }) =>
      Params(
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        leaveTypeId: leaveTypeId ?? this.leaveTypeId,
        employeeId: employeeId ?? this.employeeId,
      );

  factory Params.fromRawJson(String str) => Params.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Params.fromJson(Map<String, dynamic> json) => Params(
        startDate: DateTime.parse(json["startDate"]),
        endDate: DateTime.parse(json["endDate"]),
        leaveTypeId: json["leaveTypeId"],
        employeeId: json["employeeId"],
      );

  Map<String, dynamic> toJson() => {
        "startDate": startDate.toIso8601String(),
        "endDate": endDate.toIso8601String(),
        "leaveTypeId": leaveTypeId,
        "employeeId": employeeId,
      };
}
