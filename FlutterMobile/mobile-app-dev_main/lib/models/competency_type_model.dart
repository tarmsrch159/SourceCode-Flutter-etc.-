import 'dart:convert';

class CompetencyTypeModel {
  List<CompetencyTypeItem>? items;

  CompetencyTypeModel({
    this.items,
  });

  CompetencyTypeModel copyWith({
    List<CompetencyTypeItem>? items,
  }) =>
      CompetencyTypeModel(
        items: items ?? this.items,
      );

  factory CompetencyTypeModel.fromRawJson(String str) =>
      CompetencyTypeModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CompetencyTypeModel.fromJson(Map<String, dynamic> json) =>
      CompetencyTypeModel(
        items: json["items"] == null
            ? []
            : List<CompetencyTypeItem>.from(
                json["items"]!.map((x) => CompetencyTypeItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
      };
}

class CompetencyTypeItem {
  String? competencyTypeId;
  String? competencyTypeCode;
  String? competencyTypeName;
  double? weight;

  CompetencyTypeItem({
    this.competencyTypeId,
    this.competencyTypeCode,
    this.competencyTypeName,
    this.weight,
  });

  CompetencyTypeItem copyWith({
    String? competencyTypeId,
    String? competencyTypeCode,
    String? competencyTypeName,
    double? weight,
  }) =>
      CompetencyTypeItem(
        competencyTypeId: competencyTypeId ?? this.competencyTypeId,
        competencyTypeCode: competencyTypeCode ?? this.competencyTypeCode,
        competencyTypeName: competencyTypeName ?? this.competencyTypeName,
        weight: weight ?? this.weight,
      );

  factory CompetencyTypeItem.fromRawJson(String str) =>
      CompetencyTypeItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CompetencyTypeItem.fromJson(Map<String, dynamic> json) =>
      CompetencyTypeItem(
        competencyTypeId: json["competencyTypeId"],
        competencyTypeCode: json["competencyTypeCode"],
        competencyTypeName: json["competencyTypeName"],
        weight: json["weight"],
      );

  Map<String, dynamic> toJson() => {
        "competencyTypeId": competencyTypeId,
        "competencyTypeCode": competencyTypeCode,
        "competencyTypeName": competencyTypeName,
        "weight": weight,
      };
}
