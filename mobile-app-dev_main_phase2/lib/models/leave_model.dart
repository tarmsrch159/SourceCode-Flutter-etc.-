import 'dart:convert';

class LeaveModel {
  Contents contents;

  LeaveModel({
    required this.contents,
  });

  LeaveModel copyWith({
    Contents? contents,
  }) =>
      LeaveModel(
        contents: contents ?? this.contents,
      );

  factory LeaveModel.fromRawJson(String str) =>
      LeaveModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LeaveModel.fromJson(Map<String, dynamic> json) => LeaveModel(
        contents: Contents.fromJson(json["contents"]),
      );

  Map<String, dynamic> toJson() => {
        "contents": contents.toJson(),
      };
}

class Contents {
  List<Item> items;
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
    List<Item>? items,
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
        items: List<Item>.from(json["items"].map((x) => Item.fromJson(x))),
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

class Item {
  int leaveTypeId;
  int employeeId;
  DateTime startDate;
  DateTime endDate;
  String leaveTypeName;
  DateTime createDate;
  String subject;
  String remark;
  int status;

  Item({
    required this.leaveTypeId,
    required this.employeeId,
    required this.startDate,
    required this.endDate,
    required this.leaveTypeName,
    required this.createDate,
    required this.subject,
    required this.remark,
    required this.status,
  });

  Item copyWith({
    int? leaveTypeId,
    int? employeeId,
    DateTime? startDate,
    DateTime? endDate,
    String? leaveTypeName,
    DateTime? createDate,
    String? subject,
    String? remark,
    int? status,
  }) =>
      Item(
        leaveTypeId: leaveTypeId ?? this.leaveTypeId,
        employeeId: employeeId ?? this.employeeId,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        leaveTypeName: leaveTypeName ?? this.leaveTypeName,
        createDate: createDate ?? this.createDate,
        subject: subject ?? this.subject,
        remark: remark ?? this.remark,
        status: status ?? this.status,
      );

  factory Item.fromRawJson(String str) => Item.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Item.fromJson(Map<String, dynamic> json) => Item(
        leaveTypeId: json["leaveTypeId"],
        employeeId: json["employeeId"],
        startDate: DateTime.parse(json["startDate"]),
        endDate: DateTime.parse(json["endDate"]),
        leaveTypeName: json["leaveTypeName"],
        createDate: DateTime.parse(json["createDate"]),
        subject: json["subject"],
        remark: json["remark"] ?? "",
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "leaveTypeId": leaveTypeId,
        "employeeId": employeeId,
        "startDate": startDate.toIso8601String(),
        "endDate": endDate.toIso8601String(),
        "leaveTypeName": leaveTypeName,
        "createDate": createDate.toIso8601String(),
        "subject": subject,
        "remark": remark,
        "status": status,
      };
}

class LeaveItem {
  int leaveTypeId;
  int employeeId;
  DateTime startDate;
  DateTime endDate;
  String leaveTypeName;
  DateTime createDate;
  String subject;
  String remark;
  int status;

  LeaveItem({
    required this.leaveTypeId,
    required this.employeeId,
    required this.startDate,
    required this.endDate,
    required this.leaveTypeName,
    required this.createDate,
    required this.subject,
    required this.remark,
    required this.status,
  });

  LeaveItem copyWith({
    int? leaveTypeId,
    int? employeeId,
    DateTime? startDate,
    DateTime? endDate,
    String? leaveTypeName,
    DateTime? createDate,
    String? subject,
    String? remark,
    int? status,
  }) =>
      LeaveItem(
        leaveTypeId: leaveTypeId ?? this.leaveTypeId,
        employeeId: employeeId ?? this.employeeId,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        leaveTypeName: leaveTypeName ?? this.leaveTypeName,
        createDate: createDate ?? this.createDate,
        subject: subject ?? this.subject,
        remark: remark ?? this.remark,
        status: status ?? this.status,
      );

  factory LeaveItem.fromRawJson(String str) =>
      LeaveItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LeaveItem.fromJson(Map<String, dynamic> json) => LeaveItem(
        leaveTypeId: json["leaveTypeId"],
        employeeId: json["employeeId"],
        startDate: DateTime.parse(json["startDate"]),
        endDate: DateTime.parse(json["endDate"]),
        leaveTypeName: json["leaveTypeName"],
        createDate: DateTime.parse(json["createDate"]),
        subject: json["subject"],
        remark: json["remark"] ?? "",
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "leaveTypeId": leaveTypeId,
        "employeeId": employeeId,
        "startDate": startDate.toIso8601String(),
        "endDate": endDate.toIso8601String(),
        "leaveTypeName": leaveTypeName,
        "createDate": createDate.toIso8601String(),
        "subject": subject,
        "remark": remark,
        "status": status,
      };
}
