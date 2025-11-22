import 'dart:convert';

class TaskIdModel {
  Contents contents;

  TaskIdModel({
    required this.contents,
  });

  TaskIdModel copyWith({
    Contents? contents,
  }) =>
      TaskIdModel(
        contents: contents ?? this.contents,
      );

  factory TaskIdModel.fromRawJson(String str) =>
      TaskIdModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TaskIdModel.fromJson(Map<String, dynamic> json) => TaskIdModel(
        contents: Contents.fromJson(json["contents"]),
      );

  Map<String, dynamic> toJson() => {
        "contents": contents.toJson(),
      };
}

class Contents {
  List<ContentItem> items;
  int pageNo;
  int pageSize;
  int totalItemCount;
  int totalPage;
  int totalRecord;

  Contents({
    required this.items,
    required this.pageNo,
    required this.pageSize,
    required this.totalItemCount,
    required this.totalPage,
    required this.totalRecord,
  });

  Contents copyWith({
    List<ContentItem>? items,
    int? pageNo,
    int? pageSize,
    int? totalItemCount,
    int? totalPage,
    int? totalRecord,
  }) =>
      Contents(
        items: items ?? this.items,
        pageNo: pageNo ?? this.pageNo,
        pageSize: pageSize ?? this.pageSize,
        totalItemCount: totalItemCount ?? this.totalItemCount,
        totalPage: totalPage ?? this.totalPage,
        totalRecord: totalRecord ?? this.totalRecord,
      );

  factory Contents.fromRawJson(String str) =>
      Contents.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Contents.fromJson(Map<String, dynamic> json) => Contents(
        items: List<ContentItem>.from(
            json["items"].map((x) => ContentItem.fromJson(x))),
        pageNo: json["pageNo"],
        pageSize: json["pageSize"],
        totalItemCount: json["totalItemCount"] ?? 0,
        totalPage: json["totalPage"],
        totalRecord: json["totalRecord"],
      );

  Map<String, dynamic> toJson() => {
        "items": List<dynamic>.from(items.map((x) => x.toJson())),
        "pageNo": pageNo,
        "pageSize": pageSize,
        "totalItemCount": totalItemCount,
        "totalPage": totalPage,
        "totalRecord": totalRecord,
      };
}

class ContentItem {
  int taskTypeId;
  String taskTypeName;
  String employeeName;
  String employeePicture;
  String positionName;
  DateTime taskDate;
  String subject;
  int actionType;
  TaskItamParams params;

  ContentItem({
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

  ContentItem copyWith({
    int? taskTypeId,
    String? taskTypeName,
    String? employeeName,
    String? employeePicture,
    String? positionName,
    DateTime? taskDate,
    String? subject,
    int? actionType,
    TaskItamParams? params,
  }) =>
      ContentItem(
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

  factory ContentItem.fromRawJson(String str) =>
      ContentItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ContentItem.fromJson(Map<String, dynamic> json) => ContentItem(
        taskTypeId: json["taskTypeId"],
        taskTypeName: json["taskTypeName"],
        employeeName: json["employeeName"],
        employeePicture: json["employeePicture"],
        positionName: json["positionName"],
        taskDate: DateTime.parse(json["taskDate"]),
        subject: json["subject"],
        actionType: json["actionType"],
        params: TaskItamParams.fromJson(json["params"]),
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

class TaskItamParams {
  int? requestId;
  DateTime? startDate;
  DateTime? endDate;
  int? leaveTypeId;
  int? employeeId;

  TaskItamParams({
    this.requestId,
    this.startDate,
    this.endDate,
    this.leaveTypeId,
    this.employeeId,
  });

  TaskItamParams copyWith({
    int? requestId,
    DateTime? startDate,
    DateTime? endDate,
    int? leaveTypeId,
    int? employeeId,
  }) =>
      TaskItamParams(
        requestId: requestId ?? this.requestId,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        leaveTypeId: leaveTypeId ?? this.leaveTypeId,
        employeeId: employeeId ?? this.employeeId,
      );

  factory TaskItamParams.fromRawJson(String str) =>
      TaskItamParams.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TaskItamParams.fromJson(Map<String, dynamic> json) => TaskItamParams(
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
