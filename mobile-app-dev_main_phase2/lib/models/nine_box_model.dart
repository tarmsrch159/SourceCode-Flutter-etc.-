import 'dart:convert';

class NineBoxModel {
  List<NineBoxModelItem>? items;

  NineBoxModel({
    this.items,
  });

  NineBoxModel copyWith({
    List<NineBoxModelItem>? items,
  }) =>
      NineBoxModel(
        items: items ?? this.items,
      );

  factory NineBoxModel.fromRawJson(String str) =>
      NineBoxModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NineBoxModel.fromJson(Map<String, dynamic> json) => NineBoxModel(
        items: json["items"] == null
            ? []
            : List<NineBoxModelItem>.from(
                json["items"]!.map((x) => NineBoxModelItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
      };
}

class NineBoxModelItem {
  String? documentId;
  String? documentCode;
  String? documentName;

  NineBoxModelItem({
    this.documentId,
    this.documentCode,
    this.documentName,
  });

  NineBoxModelItem copyWith({
    String? documentId,
    String? documentCode,
    String? documentName,
  }) =>
      NineBoxModelItem(
        documentId: documentId ?? this.documentId,
        documentCode: documentCode ?? this.documentCode,
        documentName: documentName ?? this.documentName,
      );

  factory NineBoxModelItem.fromRawJson(String str) =>
      NineBoxModelItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NineBoxModelItem.fromJson(Map<String, dynamic> json) =>
      NineBoxModelItem(
        documentId: json["documentId"],
        documentCode: json["documentCode"],
        documentName: json["documentName"],
      );

  Map<String, dynamic> toJson() => {
        "documentId": documentId,
        "documentCode": documentCode,
        "documentName": documentName,
      };
}
