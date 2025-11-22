import 'dart:convert';

class KpisTypeModel {
  List<KpisTypeModelItem> items;

  KpisTypeModel({
    required this.items,
  });

  KpisTypeModel copyWith({
    List<KpisTypeModelItem>? items,
  }) =>
      KpisTypeModel(
        items: items ?? this.items,
      );

  factory KpisTypeModel.fromRawJson(String str) =>
      KpisTypeModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory KpisTypeModel.fromJson(Map<String, dynamic> json) => KpisTypeModel(
        items: List<KpisTypeModelItem>.from(
            json["items"].map((x) => KpisTypeModelItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "items": List<dynamic>.from(items.map((x) => x.toJson())),
      };
}

class KpisTypeModelItem {
  String kpisTypeId;
  String kpisTypeCode;
  String kpisTypeName;
  double weight;

  KpisTypeModelItem({
    required this.kpisTypeId,
    required this.kpisTypeCode,
    required this.kpisTypeName,
    required this.weight,
  });

  KpisTypeModelItem copyWith({
    String? kpisTypeId,
    String? kpisTypeCode,
    String? kpisTypeName,
    double? weight,
  }) =>
      KpisTypeModelItem(
        kpisTypeId: kpisTypeId ?? this.kpisTypeId,
        kpisTypeCode: kpisTypeCode ?? this.kpisTypeCode,
        kpisTypeName: kpisTypeName ?? this.kpisTypeName,
        weight: weight ?? this.weight,
      );

  factory KpisTypeModelItem.fromRawJson(String str) =>
      KpisTypeModelItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory KpisTypeModelItem.fromJson(Map<String, dynamic> json) =>
      KpisTypeModelItem(
        kpisTypeId: json["kpisTypeId"],
        kpisTypeCode: json["kpisTypeCode"],
        kpisTypeName: json["kpisTypeName"],
        weight: json["weight"],
      );

  Map<String, dynamic> toJson() => {
        "kpisTypeId": kpisTypeId,
        "kpisTypeCode": kpisTypeCode,
        "kpisTypeName": kpisTypeName,
        "weight": weight,
      };
}
