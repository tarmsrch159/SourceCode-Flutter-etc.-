import 'dart:convert';

class LeaveShiftModel {
  LeaveShiftItem? item;

  LeaveShiftModel({
    this.item,
  });

  LeaveShiftModel copyWith({
    LeaveShiftItem? item,
  }) =>
      LeaveShiftModel(
        item: item ?? this.item,
      );

  factory LeaveShiftModel.fromRawJson(String str) =>
      LeaveShiftModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LeaveShiftModel.fromJson(Map<String, dynamic> json) =>
      LeaveShiftModel(
        item:
            json["item"] == null ? null : LeaveShiftItem.fromJson(json["item"]),
      );

  Map<String, dynamic> toJson() => {
        "item": item?.toJson(),
      };
}

class LeaveShiftItem {
  int? shiftId;
  String? shiftName;
  double? hour;
  String? in1;
  String? out1;
  String? in2;
  String? out2;

  LeaveShiftItem({
    this.shiftId,
    this.shiftName,
    this.hour,
    this.in1,
    this.out1,
    this.in2,
    this.out2,
  });

  LeaveShiftItem copyWith({
    int? shiftId,
    String? shiftName,
    double? hour,
    String? in1,
    String? out1,
    String? in2,
    String? out2,
  }) =>
      LeaveShiftItem(
        shiftId: shiftId ?? this.shiftId,
        shiftName: shiftName ?? this.shiftName,
        hour: hour ?? this.hour,
        in1: in1 ?? this.in1,
        out1: out1 ?? this.out1,
        in2: in2 ?? this.in2,
        out2: out2 ?? this.out2,
      );

  factory LeaveShiftItem.fromRawJson(String str) =>
      LeaveShiftItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LeaveShiftItem.fromJson(Map<String, dynamic> json) => LeaveShiftItem(
        shiftId: json["shiftId"] ?? 0,
        shiftName: json["shiftName"] ?? "",
        hour: json["hour"] ?? 0.0,
        in1: json["in1"] ?? "",
        out1: json["out1"] ?? "",
        in2: json["in2"] ?? "",
        out2: json["out2"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "shiftId": shiftId ?? 0,
        "shiftName": shiftName ?? "",
        "hour": hour ?? 0.0,
        "in1": in1 ?? "",
        "out1": out1 ?? "",
        "in2": in2 ?? "",
        "out2": out2 ?? "",
      };
}
