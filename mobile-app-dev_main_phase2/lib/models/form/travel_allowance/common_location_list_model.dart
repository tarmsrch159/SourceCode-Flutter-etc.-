import 'dart:convert';

class CommonLocationListModel {
  String? kind;
  List<ItemCommonLocation>? items;

  CommonLocationListModel({
    this.kind,
    this.items,
  });

  CommonLocationListModel copyWith({
    String? kind,
    List<ItemCommonLocation>? items,
  }) =>
      CommonLocationListModel(
        kind: kind ?? this.kind,
        items: items ?? this.items,
      );

  factory CommonLocationListModel.fromRawJson(String str) =>
      CommonLocationListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CommonLocationListModel.fromJson(Map<String, dynamic> json) =>
      CommonLocationListModel(
        kind: json["kind"],
        items: json["items"] == null
            ? []
            : List<ItemCommonLocation>.from(
                json["items"]!.map((x) => ItemCommonLocation.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "kind": kind,
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
      };
}

class ItemCommonLocation {
  Kind? kind;
  int? locationId;
  String? locationCode;
  String? locationThaiName;
  String? locationEngName;

  ItemCommonLocation({
    this.kind,
    this.locationId,
    this.locationCode,
    this.locationThaiName,
    this.locationEngName,
  });

  ItemCommonLocation copyWith({
    Kind? kind,
    int? locationId,
    String? locationCode,
    String? locationThaiName,
    String? locationEngName,
  }) =>
      ItemCommonLocation(
        kind: kind ?? this.kind,
        locationId: locationId ?? this.locationId,
        locationCode: locationCode ?? this.locationCode,
        locationThaiName: locationThaiName ?? this.locationThaiName,
        locationEngName: locationEngName ?? this.locationEngName,
      );

  factory ItemCommonLocation.fromRawJson(String str) =>
      ItemCommonLocation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ItemCommonLocation.fromJson(Map<String, dynamic> json) =>
      ItemCommonLocation(
        kind: kindValues.map[json["kind"]]!,
        locationId: json["locationId"],
        locationCode: json["locationCode"],
        locationThaiName: json["locationThaiName"],
        locationEngName: json["locationEngName"],
      );

  Map<String, dynamic> toJson() => {
        "kind": kindValues.reverse[kind],
        "locationId": locationId,
        "locationCode": locationCode,
        "locationThaiName": locationThaiName,
        "locationEngName": locationEngName,
      };
}

enum Kind { LOCATION_DTO }

final kindValues = EnumValues({"LocationDto": Kind.LOCATION_DTO});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
