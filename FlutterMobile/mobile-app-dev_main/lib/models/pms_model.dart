import 'dart:convert';

class PmsModel {
  List<PmsModelItem> items;

  PmsModel({
    required this.items,
  });

  PmsModel copyWith({
    List<PmsModelItem>? items,
  }) =>
      PmsModel(
        items: items ?? this.items,
      );

  factory PmsModel.fromRawJson(String str) =>
      PmsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PmsModel.fromJson(Map<String, dynamic> json) => PmsModel(
        items: List<PmsModelItem>.from(
            json["items"].map((x) => PmsModelItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "items": List<dynamic>.from(items.map((x) => x.toJson())),
      };
}

class PmsModelItem {
  int year;
  List<ItemItem> items;

  PmsModelItem({
    required this.year,
    required this.items,
  });

  PmsModelItem copyWith({
    int? year,
    List<ItemItem>? items,
  }) =>
      PmsModelItem(
        year: year ?? this.year,
        items: items ?? this.items,
      );

  factory PmsModelItem.fromRawJson(String str) =>
      PmsModelItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PmsModelItem.fromJson(Map<String, dynamic> json) => PmsModelItem(
        year: json["year"],
        items:
            List<ItemItem>.from(json["items"].map((x) => ItemItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "year": year,
        "items": List<dynamic>.from(items.map((x) => x.toJson())),
      };
}

class ItemItem {
  String formName;
  int actual;
  int total;

  ItemItem({
    required this.formName,
    required this.actual,
    required this.total,
  });

  ItemItem copyWith({
    String? formName,
    int? actual,
    int? total,
  }) =>
      ItemItem(
        formName: formName ?? this.formName,
        actual: actual ?? this.actual,
        total: total ?? this.total,
      );

  factory ItemItem.fromRawJson(String str) =>
      ItemItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ItemItem.fromJson(Map<String, dynamic> json) => ItemItem(
        formName: json["formName"],
        actual: json["actual"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "formName": formName,
        "actual": actual,
        "total": total,
      };
}
