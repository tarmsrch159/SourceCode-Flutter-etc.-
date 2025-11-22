import 'dart:convert';

class LeaveDetailModel {
  LeaveDetailItem item;

  LeaveDetailModel({
    required this.item,
  });

  LeaveDetailModel copyWith({
    LeaveDetailItem? item,
  }) =>
      LeaveDetailModel(
        item: item ?? this.item,
      );

  factory LeaveDetailModel.fromRawJson(String str) =>
      LeaveDetailModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LeaveDetailModel.fromJson(Map<String, dynamic> json) =>
      LeaveDetailModel(
        item: LeaveDetailItem.fromJson(json["item"]),
      );

  Map<String, dynamic> toJson() => {
        "item": item.toJson(),
      };
}

class LeaveDetailItem {
  dynamic file;
  int leaveTypeId;
  int employeeId;
  DateTime startDate;
  DateTime endDate;
  String leaveTypeName;
  DateTime createDate;
  String subject;
  String remark;
  int status;

  LeaveDetailItem({
    required this.file,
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

  LeaveDetailItem copyWith({
    dynamic file,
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
      LeaveDetailItem(
        file: file ?? this.file,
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

  factory LeaveDetailItem.fromRawJson(String str) =>
      LeaveDetailItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LeaveDetailItem.fromJson(Map<String, dynamic> json) =>
      LeaveDetailItem(
        file: json["file"],
        leaveTypeId: json["leaveTypeId"],
        employeeId: json["employeeId"],
        startDate: DateTime.parse(json["startDate"]),
        endDate: DateTime.parse(json["endDate"]),
        leaveTypeName: json["leaveTypeName"],
        createDate: DateTime.parse(json["createDate"]),
        subject: json["subject"],
        remark: json["remark"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "file": file,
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
