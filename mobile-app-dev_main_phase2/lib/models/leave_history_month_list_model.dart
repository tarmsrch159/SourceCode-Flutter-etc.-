import 'dart:convert';

class LeaveHistoryMonthListModel {
  List<LeaveHistoryMonthItem>? items;

  LeaveHistoryMonthListModel({
    this.items,
  });

  LeaveHistoryMonthListModel copyWith({
    List<LeaveHistoryMonthItem>? items,
  }) =>
      LeaveHistoryMonthListModel(
        items: items ?? this.items,
      );

  factory LeaveHistoryMonthListModel.fromRawJson(String str) =>
      LeaveHistoryMonthListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LeaveHistoryMonthListModel.fromJson(Map<String, dynamic> json) =>
      LeaveHistoryMonthListModel(
        items: json["items"] == null
            ? []
            : List<LeaveHistoryMonthItem>.from(
                json["items"]!.map((x) => LeaveHistoryMonthItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
      };
}

class LeaveHistoryMonthItem {
  int? leaveCount;
  int? leaveTypeId;
  int? employeeId;
  DateTime? startDate;
  DateTime? endDate;
  String? leaveTypeName;
  DateTime? createDate;
  String? subject;
  String? remark;
  int? status;

  LeaveHistoryMonthItem({
    this.leaveCount,
    this.leaveTypeId,
    this.employeeId,
    this.startDate,
    this.endDate,
    this.leaveTypeName,
    this.createDate,
    this.subject,
    this.remark,
    this.status,
  });

  LeaveHistoryMonthItem copyWith({
    int? leaveCount,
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
      LeaveHistoryMonthItem(
        leaveCount: leaveCount ?? this.leaveCount,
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

  factory LeaveHistoryMonthItem.fromRawJson(String str) =>
      LeaveHistoryMonthItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LeaveHistoryMonthItem.fromJson(Map<String, dynamic> json) =>
      LeaveHistoryMonthItem(
        leaveCount: json["leaveCount"],
        leaveTypeId: json["leaveTypeId"],
        employeeId: json["employeeId"],
        startDate: json["startDate"] == null
            ? null
            : DateTime.parse(json["startDate"]),
        endDate:
            json["endDate"] == null ? null : DateTime.parse(json["endDate"]),
        leaveTypeName: json["leaveTypeName"],
        createDate: json["createDate"] == null
            ? null
            : DateTime.parse(json["createDate"]),
        subject: json["subject"],
        remark: json["remark"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "leaveCount": leaveCount,
        "leaveTypeId": leaveTypeId,
        "employeeId": employeeId,
        "startDate": startDate?.toIso8601String(),
        "endDate": endDate?.toIso8601String(),
        "leaveTypeName": leaveTypeName,
        "createDate": createDate?.toIso8601String(),
        "subject": subject,
        "remark": remark,
        "status": status,
      };
}
