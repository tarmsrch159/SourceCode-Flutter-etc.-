import 'dart:convert';

class GetFormsTimeAttendanceModel {
  int? requestId;
  DateTime? requestDate;
  List<ItemGetForm>? items;
  String? remark;

  GetFormsTimeAttendanceModel({
    this.requestId,
    this.requestDate,
    this.items,
    this.remark,
  });

  GetFormsTimeAttendanceModel copyWith({
    int? requestId,
    DateTime? requestDate,
    List<ItemGetForm>? items,
    String? remark,
  }) =>
      GetFormsTimeAttendanceModel(
        requestId: requestId ?? this.requestId,
        requestDate: requestDate ?? this.requestDate,
        items: items ?? this.items,
        remark: remark ?? this.remark,
      );

  factory GetFormsTimeAttendanceModel.fromRawJson(String str) =>
      GetFormsTimeAttendanceModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetFormsTimeAttendanceModel.fromJson(Map<String, dynamic> json) =>
      GetFormsTimeAttendanceModel(
        requestId: json["requestId"],
        items: json["items"] == null
            ? []
            : List<ItemGetForm>.from(
                json["items"]!.map((x) => ItemGetForm.fromJson(x))),
        remark: json["remark"],
      );

  Map<String, dynamic> toJson() => {
        "requestId": requestId,
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
        "remark": remark,
      };
}

class ItemGetForm {
  int? id;
  DateTime? timeAttendanceDate;
  String? startTime;
  String? endTime;
  int? reriodType;
  String? remark;

  ItemGetForm({
    this.id,
    this.timeAttendanceDate,
    this.startTime,
    this.endTime,
    this.reriodType,
    this.remark,
  });

  ItemGetForm copyWith({
    int? id,
    DateTime? timeAttendanceDate,
    String? startTime,
    String? endTime,
    int? reriodType,
    String? remark,
  }) =>
      ItemGetForm(
        id: id ?? this.id,
        timeAttendanceDate: timeAttendanceDate ?? this.timeAttendanceDate,
        startTime: startTime ?? this.startTime,
        endTime: endTime ?? this.endTime,
        reriodType: reriodType ?? this.reriodType,
        remark: remark ?? this.remark,
      );

  factory ItemGetForm.fromRawJson(String str) =>
      ItemGetForm.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ItemGetForm.fromJson(Map<String, dynamic> json) => ItemGetForm(
        id: json["id"],
        timeAttendanceDate: json["timeAttendanceDate"] == null
            ? null
            : DateTime.parse(json["timeAttendanceDate"]),
        startTime: json["startTime"],
        endTime: json["endTime"],
        reriodType: json["reriodType"],
        remark: json["remark"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "timeAttendanceDate": timeAttendanceDate?.toIso8601String(),
        "startTime": startTime,
        "endTime": endTime,
        "reriodType": reriodType,
        "remark": remark,
      };
}
