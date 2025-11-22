import 'dart:convert';

class NineBoxIdModel {
  NineBoxIdItem? item;

  NineBoxIdModel({
    this.item,
  });

  NineBoxIdModel copyWith({
    NineBoxIdItem? item,
  }) =>
      NineBoxIdModel(
        item: item ?? this.item,
      );

  factory NineBoxIdModel.fromRawJson(String str) =>
      NineBoxIdModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NineBoxIdModel.fromJson(Map<String, dynamic> json) => NineBoxIdModel(
        item:
            json["item"] == null ? null : NineBoxIdItem.fromJson(json["item"]),
      );

  Map<String, dynamic> toJson() => {
        "item": item?.toJson(),
      };
}

class NineBoxIdItem {
  String? boxName;
  double? scorePotential;
  double? scorePerformance;
  List<Performance>? potential;
  List<Performance>? performance;
  String? documentId;
  String? documentCode;
  String? documentName;

  NineBoxIdItem({
    this.boxName,
    this.scorePotential,
    this.scorePerformance,
    this.potential,
    this.performance,
    this.documentId,
    this.documentCode,
    this.documentName,
  });

  NineBoxIdItem copyWith({
    String? boxName,
    double? scorePotential,
    double? scorePerformance,
    List<Performance>? potential,
    List<Performance>? performance,
    String? documentId,
    String? documentCode,
    String? documentName,
  }) =>
      NineBoxIdItem(
        boxName: boxName ?? this.boxName,
        scorePotential: scorePotential ?? this.scorePotential,
        scorePerformance: scorePerformance ?? this.scorePerformance,
        potential: potential ?? this.potential,
        performance: performance ?? this.performance,
        documentId: documentId ?? this.documentId,
        documentCode: documentCode ?? this.documentCode,
        documentName: documentName ?? this.documentName,
      );

  factory NineBoxIdItem.fromRawJson(String str) =>
      NineBoxIdItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NineBoxIdItem.fromJson(Map<String, dynamic> json) => NineBoxIdItem(
        boxName: json["boxName"],
        scorePotential: json["scorePotential"],
        scorePerformance: json["scorePerformance"],
        potential: json["potential"] == null
            ? []
            : List<Performance>.from(
                json["potential"]!.map((x) => Performance.fromJson(x))),
        performance: json["performance"] == null
            ? []
            : List<Performance>.from(
                json["performance"]!.map((x) => Performance.fromJson(x))),
        documentId: json["documentId"],
        documentCode: json["documentCode"],
        documentName: json["documentName"],
      );

  Map<String, dynamic> toJson() => {
        "boxName": boxName,
        "scorePotential": scorePotential,
        "scorePerformance": scorePerformance,
        "potential": potential == null
            ? []
            : List<dynamic>.from(potential!.map((x) => x.toJson())),
        "performance": performance == null
            ? []
            : List<dynamic>.from(performance!.map((x) => x.toJson())),
        "documentId": documentId,
        "documentCode": documentCode,
        "documentName": documentName,
      };
}

class Performance {
  String? formId;
  String? formCode;
  String? formName;
  double? score;

  Performance({
    this.formId,
    this.formCode,
    this.formName,
    this.score,
  });

  Performance copyWith({
    String? formId,
    String? formCode,
    String? formName,
    double? score,
  }) =>
      Performance(
        formId: formId ?? this.formId,
        formCode: formCode ?? this.formCode,
        formName: formName ?? this.formName,
        score: score ?? this.score,
      );

  factory Performance.fromRawJson(String str) =>
      Performance.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Performance.fromJson(Map<String, dynamic> json) => Performance(
        formId: json["formId"],
        formCode: json["formCode"],
        formName: json["formName"],
        score: json["score"],
      );

  Map<String, dynamic> toJson() => {
        "formId": formId,
        "formCode": formCode,
        "formName": formName,
        "score": score,
      };
}

class Potential {
  String? formId;
  String? formCode;
  String? formName;
  double? score;

  Potential({
    this.formId,
    this.formCode,
    this.formName,
    this.score,
  });

  Potential copyWith({
    String? formId,
    String? formCode,
    String? formName,
    double? score,
  }) =>
      Potential(
        formId: formId ?? this.formId,
        formCode: formCode ?? this.formCode,
        formName: formName ?? this.formName,
        score: score ?? this.score,
      );

  factory Potential.fromRawJson(String str) =>
      Potential.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Potential.fromJson(Map<String, dynamic> json) => Potential(
        formId: json["formId"],
        formCode: json["formCode"],
        formName: json["formName"],
        score: json["score"],
      );

  Map<String, dynamic> toJson() => {
        "formId": formId,
        "formCode": formCode,
        "formName": formName,
        "score": score,
      };
}
