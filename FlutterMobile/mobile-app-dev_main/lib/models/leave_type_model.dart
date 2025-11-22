import 'dart:convert';

class LeaveTypeModel {
  List<LeaveTypeItem>? items;

  LeaveTypeModel({
    this.items,
  });

  LeaveTypeModel copyWith({
    List<LeaveTypeItem>? items,
  }) =>
      LeaveTypeModel(
        items: items ?? this.items,
      );

  factory LeaveTypeModel.fromRawJson(String str) =>
      LeaveTypeModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LeaveTypeModel.fromJson(Map<String, dynamic> json) => LeaveTypeModel(
        items: json["items"] == null
            ? []
            : List<LeaveTypeItem>.from(
                json["items"]!.map((x) => LeaveTypeItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
      };
}

class LeaveTypeItem {
  int? leaveTypeId;
  String? leaveTypeName;

  LeaveTypeItem({
    this.leaveTypeId,
    this.leaveTypeName,
  });

  LeaveTypeItem copyWith({
    int? leaveTypeId,
    String? leaveTypeName,
  }) =>
      LeaveTypeItem(
        leaveTypeId: leaveTypeId ?? this.leaveTypeId,
        leaveTypeName: leaveTypeName ?? this.leaveTypeName,
      );

  factory LeaveTypeItem.fromRawJson(String str) =>
      LeaveTypeItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LeaveTypeItem.fromJson(Map<String, dynamic> json) => LeaveTypeItem(
        leaveTypeId: json["leaveTypeId"],
        leaveTypeName: json["leaveTypeName"],
      );

  Map<String, dynamic> toJson() => {
        "leaveTypeId": leaveTypeId,
        "leaveTypeName": leaveTypeName,
      };
}
