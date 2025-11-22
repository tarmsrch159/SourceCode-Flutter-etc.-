import 'dart:convert';

class TaskHomeModel {
  int? taskTypeId;
  String? taskTypeName;
  String? employeeName;
  String? employeePicture;
  String? positionName;
  DateTime? taskDate;
  String? subject;
  int? actionType;
  Params? params;

  TaskHomeModel({
    this.taskTypeId,
    this.taskTypeName,
    this.employeeName,
    this.employeePicture,
    this.positionName,
    this.taskDate,
    this.subject,
    this.actionType,
    this.params,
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
        taskDate:
            json["taskDate"] == null ? null : DateTime.parse(json["taskDate"]),
        subject: json["subject"],
        actionType: json["actionType"],
        params: json["params"] == null ? null : Params.fromJson(json["params"]),
      );

  Map<String, dynamic> toJson() => {
        "taskTypeId": taskTypeId,
        "taskTypeName": taskTypeName,
        "employeeName": employeeName,
        "employeePicture": employeePicture,
        "positionName": positionName,
        "taskDate": taskDate?.toIso8601String(),
        "subject": subject,
        "actionType": actionType,
        "params": params?.toJson(),
      };
}

class Params {
  int? requestId;
  DateTime? startDate;
  DateTime? endDate;
  int? leaveTypeId;
  int? employeeId;

  Params({
    this.requestId,
    this.startDate,
    this.endDate,
    this.leaveTypeId,
    this.employeeId,
  });

  Params copyWith({
    int? requestId,
    DateTime? startDate,
    DateTime? endDate,
    int? leaveTypeId,
    int? employeeId,
  }) =>
      Params(
        requestId: requestId ?? this.requestId,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        leaveTypeId: leaveTypeId ?? this.leaveTypeId,
        employeeId: employeeId ?? this.employeeId,
      );

  factory Params.fromRawJson(String str) => Params.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Params.fromJson(Map<String, dynamic> json) => Params(
        requestId: json["requestId"],
        startDate: DateTime.parse(json["startDate"] ?? "0000-00-00T00:00:00"),
        endDate: DateTime.parse(json["endDate"] ?? "0000-00-00T00:00:00"),
        leaveTypeId: json["leaveTypeId"],
        employeeId: json["employeeId"],
      );

  Map<String, dynamic> toJson() => {
        "requestId": requestId,
        "startDate": startDate!.toIso8601String(),
        "endDate": endDate!.toIso8601String(),
        "leaveTypeId": leaveTypeId,
        "employeeId": employeeId,
      };
}
