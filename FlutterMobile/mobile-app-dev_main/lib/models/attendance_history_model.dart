import 'dart:convert';

class AttendanceHistoryModel {
  List<AttendanceHistoryModelItem>? items;

  AttendanceHistoryModel({
    this.items,
  });

  AttendanceHistoryModel copyWith({
    List<AttendanceHistoryModelItem>? items,
  }) =>
      AttendanceHistoryModel(
        items: items ?? this.items,
      );

  factory AttendanceHistoryModel.fromRawJson(String str) =>
      AttendanceHistoryModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AttendanceHistoryModel.fromJson(Map<String, dynamic> json) =>
      AttendanceHistoryModel(
        items: json["items"] == null
            ? []
            : List<AttendanceHistoryModelItem>.from(json["items"]!
                .map((x) => AttendanceHistoryModelItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
      };
}

class AttendanceHistoryModelItem {
  String? year;
  List<ItemItem>? items;

  AttendanceHistoryModelItem({
    this.year,
    this.items,
  });

  AttendanceHistoryModelItem copyWith({
    String? year,
    List<ItemItem>? items,
  }) =>
      AttendanceHistoryModelItem(
        year: year ?? this.year,
        items: items ?? this.items,
      );

  factory AttendanceHistoryModelItem.fromRawJson(String str) =>
      AttendanceHistoryModelItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AttendanceHistoryModelItem.fromJson(Map<String, dynamic> json) =>
      AttendanceHistoryModelItem(
        year: json["year"],
        items: json["items"] == null
            ? []
            : List<ItemItem>.from(
                json["items"]!.map((x) => ItemItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "year": year,
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
      };
}

class ItemItem {
  String? monthName;
  String? workingDay;
  String? actualDay;
  double? percentage;

  ItemItem({
    this.monthName,
    this.workingDay,
    this.actualDay,
    this.percentage,
  });

  ItemItem copyWith({
    String? monthName,
    String? workingDay,
    String? actualDay,
    double? percentage,
  }) =>
      ItemItem(
        monthName: monthName ?? this.monthName,
        workingDay: workingDay ?? this.workingDay,
        actualDay: actualDay ?? this.actualDay,
        percentage: percentage ?? this.percentage,
      );

  factory ItemItem.fromRawJson(String str) =>
      ItemItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ItemItem.fromJson(Map<String, dynamic> json) => ItemItem(
        monthName: json["monthName"],
        workingDay: json["workingDay"],
        actualDay: json["actualDay"],
        percentage: json["percentage"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "monthName": monthName,
        "workingDay": workingDay,
        "actualDay": actualDay,
        "percentage": percentage,
      };
}
