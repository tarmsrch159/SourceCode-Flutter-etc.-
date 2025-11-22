import 'dart:convert';

class SelfTaskModel {
  String? kind;
  int? pageNumber;
  int? totalItemCount;
  int? pageCount;
  int? pageSize;
  List<ItemSelfTask>? items;

  SelfTaskModel({
    this.kind,
    this.pageNumber,
    this.totalItemCount,
    this.pageCount,
    this.pageSize,
    this.items,
  });

  SelfTaskModel copyWith({
    String? kind,
    int? pageNumber,
    int? totalItemCount,
    int? pageCount,
    int? pageSize,
    List<ItemSelfTask>? items,
  }) =>
      SelfTaskModel(
        kind: kind ?? this.kind,
        pageNumber: pageNumber ?? this.pageNumber,
        totalItemCount: totalItemCount ?? this.totalItemCount,
        pageCount: pageCount ?? this.pageCount,
        pageSize: pageSize ?? this.pageSize,
        items: items ?? this.items,
      );

  factory SelfTaskModel.fromRawJson(String str) =>
      SelfTaskModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SelfTaskModel.fromJson(Map<String, dynamic> json) => SelfTaskModel(
        kind: json["kind"],
        pageNumber: json["pageNumber"],
        totalItemCount: json["totalItemCount"],
        pageCount: json["pageCount"],
        pageSize: json["pageSize"],
        items: json["items"] == null
            ? []
            : List<ItemSelfTask>.from(
                json["items"]!.map((x) => ItemSelfTask.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "kind": kind,
        "pageNumber": pageNumber,
        "totalItemCount": totalItemCount,
        "pageCount": pageCount,
        "pageSize": pageSize,
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
      };
}

class ItemSelfTask {
  int? taskTypeId;
  String? taskTypeName;
  String? employeeName;
  String? employeePicture;
  String? positionName;
  DateTime? taskDate;
  String? subject;
  int? actionType;
  ParamsSelfTask? params;

  ItemSelfTask({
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

  ItemSelfTask copyWith({
    int? taskTypeId,
    String? taskTypeName,
    String? employeeName,
    String? employeePicture,
    String? positionName,
    DateTime? taskDate,
    String? subject,
    int? actionType,
    ParamsSelfTask? params,
  }) =>
      ItemSelfTask(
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

  factory ItemSelfTask.fromRawJson(String str) =>
      ItemSelfTask.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ItemSelfTask.fromJson(Map<String, dynamic> json) => ItemSelfTask(
        taskTypeId: json["taskTypeId"],
        taskTypeName: json["taskTypeName"],
        employeeName: json["employeeName"],
        employeePicture: json["employeePicture"],
        positionName: json["positionName"],
        taskDate:
            json["taskDate"] == null ? null : DateTime.parse(json["taskDate"]),
        subject: json["subject"],
        actionType: json["actionType"],
        params: json["params"] == null
            ? null
            : ParamsSelfTask.fromJson(json["params"]),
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

class ParamsSelfTask {
  int? requestId;

  ParamsSelfTask({
    this.requestId,
  });

  ParamsSelfTask copyWith({
    int? requestId,
  }) =>
      ParamsSelfTask(
        requestId: requestId ?? this.requestId,
      );

  factory ParamsSelfTask.fromRawJson(String str) =>
      ParamsSelfTask.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ParamsSelfTask.fromJson(Map<String, dynamic> json) => ParamsSelfTask(
        requestId: json["requestId"],
      );

  Map<String, dynamic> toJson() => {
        "requestId": requestId,
      };
}
