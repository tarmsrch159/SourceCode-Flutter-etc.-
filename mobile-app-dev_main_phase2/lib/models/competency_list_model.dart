import 'dart:convert';

class CompetencyListModel {
  List<CompetencyListItem>? items;

  CompetencyListModel({
    this.items,
  });

  CompetencyListModel copyWith({
    List<CompetencyListItem>? items,
  }) =>
      CompetencyListModel(
        items: items ?? this.items,
      );

  factory CompetencyListModel.fromRawJson(String str) =>
      CompetencyListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CompetencyListModel.fromJson(Map<String, dynamic> json) =>
      CompetencyListModel(
        items: json["items"] == null
            ? []
            : List<CompetencyListItem>.from(
                json["items"]!.map((x) => CompetencyListItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
      };
}

class CompetencyListItem {
  String? competencyId;
  String? competencyCode;
  String? competencyName;
  int? expectation;
  double? weight;

  CompetencyListItem({
    this.competencyId,
    this.competencyCode,
    this.competencyName,
    this.expectation,
    this.weight,
  });

  CompetencyListItem copyWith({
    String? competencyId,
    String? competencyCode,
    String? competencyName,
    int? expectation,
    double? weight,
  }) =>
      CompetencyListItem(
        competencyId: competencyId ?? this.competencyId,
        competencyCode: competencyCode ?? this.competencyCode,
        competencyName: competencyName ?? this.competencyName,
        expectation: expectation ?? this.expectation,
        weight: weight ?? this.weight,
      );

  factory CompetencyListItem.fromRawJson(String str) =>
      CompetencyListItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CompetencyListItem.fromJson(Map<String, dynamic> json) =>
      CompetencyListItem(
        competencyId: json["competencyId"],
        competencyCode: json["competencyCode"],
        competencyName: json["competencyName"],
        expectation: json["expectation"],
        weight: json["weight"],
      );

  Map<String, dynamic> toJson() => {
        "competencyId": competencyId,
        "competencyCode": competencyCode,
        "competencyName": competencyName,
        "expectation": expectation,
        "weight": weight,
      };
}
