import 'dart:convert';

class LeaveHistoryModel {
  LeaveHistoryModelItem? item;

  LeaveHistoryModel({
    this.item,
  });

  LeaveHistoryModel copyWith({
    LeaveHistoryModelItem? item,
  }) =>
      LeaveHistoryModel(
        item: item ?? this.item,
      );

  factory LeaveHistoryModel.fromRawJson(String str) =>
      LeaveHistoryModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LeaveHistoryModel.fromJson(Map<String, dynamic> json) =>
      LeaveHistoryModel(
        item: json["item"] == null
            ? null
            : LeaveHistoryModelItem.fromJson(json["item"]),
      );

  Map<String, dynamic> toJson() => {
        "item": item?.toJson(),
      };
}

class LeaveHistoryModelItem {
  int? vacationActual;
  int? vacationTotal;
  List<ItemElement>? items;

  LeaveHistoryModelItem({
    this.vacationActual,
    this.vacationTotal,
    this.items,
  });

  LeaveHistoryModelItem copyWith({
    int? vacationActual,
    int? vacationTotal,
    List<ItemElement>? items,
  }) =>
      LeaveHistoryModelItem(
        vacationActual: vacationActual ?? this.vacationActual,
        vacationTotal: vacationTotal ?? this.vacationTotal,
        items: items ?? this.items,
      );

  factory LeaveHistoryModelItem.fromRawJson(String str) =>
      LeaveHistoryModelItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LeaveHistoryModelItem.fromJson(Map<String, dynamic> json) =>
      LeaveHistoryModelItem(
        vacationActual: json["vacationActual"],
        vacationTotal: json["vacationTotal"],
        items: json["items"] == null
            ? []
            : List<ItemElement>.from(
                json["items"]!.map((x) => ItemElement.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "vacationActual": vacationActual,
        "vacationTotal": vacationTotal,
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
      };
}

class ItemElement {
  int? monthId;
  String? monthName;
  int? leaveCount;

  ItemElement({
    this.monthId,
    this.monthName,
    this.leaveCount,
  });

  ItemElement copyWith({
    int? monthId,
    String? monthName,
    int? leaveCount,
  }) =>
      ItemElement(
        monthId: monthId ?? this.monthId,
        monthName: monthName ?? this.monthName,
        leaveCount: leaveCount ?? this.leaveCount,
      );

  factory ItemElement.fromRawJson(String str) =>
      ItemElement.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ItemElement.fromJson(Map<String, dynamic> json) => ItemElement(
        monthId: json["monthId"],
        monthName: json["monthName"],
        leaveCount: json["leaveCount"],
      );

  Map<String, dynamic> toJson() => {
        "monthId": monthId,
        "monthName": monthName,
        "leaveCount": leaveCount,
      };
}
