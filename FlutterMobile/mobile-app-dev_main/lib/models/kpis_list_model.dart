import 'dart:convert';

class KpisListModel {
  List<Item> items;

  KpisListModel({
    required this.items,
  });

  KpisListModel copyWith({
    List<Item>? items,
  }) =>
      KpisListModel(
        items: items ?? this.items,
      );

  factory KpisListModel.fromRawJson(String str) =>
      KpisListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory KpisListModel.fromJson(Map<String, dynamic> json) => KpisListModel(
        items: List<Item>.from(json["items"].map((x) => Item.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "items": List<dynamic>.from(items.map((x) => x.toJson())),
      };
}

class Item {
  String kpisId;
  String kpisCode;
  String kpisName;
  String target;
  String unitName;
  double weight;

  Item({
    required this.kpisId,
    required this.kpisCode,
    required this.kpisName,
    required this.target,
    required this.unitName,
    required this.weight,
  });

  Item copyWith({
    String? kpisId,
    String? kpisCode,
    String? kpisName,
    String? target,
    String? unitName,
    double? weight,
  }) =>
      Item(
        kpisId: kpisId ?? this.kpisId,
        kpisCode: kpisCode ?? this.kpisCode,
        kpisName: kpisName ?? this.kpisName,
        target: target ?? this.target,
        unitName: unitName ?? this.unitName,
        weight: weight ?? this.weight,
      );

  factory Item.fromRawJson(String str) => Item.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Item.fromJson(Map<String, dynamic> json) => Item(
        kpisId: json["kpisId"],
        kpisCode: json["kpisCode"],
        kpisName: json["kpisName"],
        target: json["target"],
        unitName: json["unitName"],
        weight: json["weight"],
      );

  Map<String, dynamic> toJson() => {
        "kpisId": kpisId,
        "kpisCode": kpisCode,
        "kpisName": kpisName,
        "target": target,
        "unitName": unitName,
        "weight": weight,
      };
}
