import 'dart:convert';

class LeaveTimelineModel {
  List<LeaveTimelineItem> items;

  LeaveTimelineModel({
    required this.items,
  });

  LeaveTimelineModel copyWith({
    List<LeaveTimelineItem>? items,
  }) =>
      LeaveTimelineModel(
        items: items ?? this.items,
      );

  factory LeaveTimelineModel.fromRawJson(String str) =>
      LeaveTimelineModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LeaveTimelineModel.fromJson(Map<String, dynamic> json) =>
      LeaveTimelineModel(
        items: List<LeaveTimelineItem>.from(
            json["items"].map((x) => LeaveTimelineItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "items": List<dynamic>.from(items.map((x) => x.toJson())),
      };
}

class LeaveTimelineItem {
  int approveId;
  String approveName;
  String approvePicture;
  DateTime approveDate;
  int status;

  LeaveTimelineItem({
    required this.approveId,
    required this.approveName,
    required this.approvePicture,
    required this.approveDate,
    required this.status,
  });

  LeaveTimelineItem copyWith({
    int? approveId,
    String? approveName,
    String? approvePicture,
    DateTime? approveDate,
    int? status,
  }) =>
      LeaveTimelineItem(
        approveId: approveId ?? this.approveId,
        approveName: approveName ?? this.approveName,
        approvePicture: approvePicture ?? this.approvePicture,
        approveDate: approveDate ?? this.approveDate,
        status: status ?? this.status,
      );

  factory LeaveTimelineItem.fromRawJson(String str) =>
      LeaveTimelineItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LeaveTimelineItem.fromJson(Map<String, dynamic> json) =>
      LeaveTimelineItem(
        approveId: json["approveId"],
        approveName: json["approveName"],
        approvePicture: json["approvePicture"],
        approveDate: DateTime.parse(json["approveDate"]),
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "approveId": approveId,
        "approveName": approveName,
        "approvePicture": approvePicture,
        "approveDate": approveDate.toIso8601String(),
        "status": status,
      };
}
