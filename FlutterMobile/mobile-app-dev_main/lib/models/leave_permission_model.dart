import 'dart:convert';

class LeavePermissionModel {
  LeavePermissionItem item;

  LeavePermissionModel({
    required this.item,
  });

  LeavePermissionModel copyWith({
    LeavePermissionItem? item,
  }) =>
      LeavePermissionModel(
        item: item ?? this.item,
      );

  factory LeavePermissionModel.fromRawJson(String str) =>
      LeavePermissionModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LeavePermissionModel.fromJson(Map<String, dynamic> json) =>
      LeavePermissionModel(
        item: LeavePermissionItem.fromJson(json["item"]),
      );

  Map<String, dynamic> toJson() => {
        "item": item.toJson(),
      };
}

class LeavePermissionItem {
  String totalHour;
  String totalDay;

  LeavePermissionItem({
    required this.totalHour,
    required this.totalDay,
  });

  LeavePermissionItem copyWith({
    String? totalHour,
    String? totalDay,
  }) =>
      LeavePermissionItem(
        totalHour: totalHour ?? this.totalHour,
        totalDay: totalDay ?? this.totalDay,
      );

  factory LeavePermissionItem.fromRawJson(String str) =>
      LeavePermissionItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LeavePermissionItem.fromJson(Map<String, dynamic> json) =>
      LeavePermissionItem(
        totalHour: json["totalHour"] ?? "",
        totalDay: json["totalDay"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "totalHour": totalHour,
        "totalDay": totalDay,
      };
}
