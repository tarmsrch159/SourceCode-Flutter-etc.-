import 'dart:convert';

class GetApproverModel {
  List<ItemApprover>? items;

  GetApproverModel({
    this.items,
  });

  GetApproverModel copyWith({
    List<ItemApprover>? items,
  }) =>
      GetApproverModel(
        items: items ?? this.items,
      );

  factory GetApproverModel.fromRawJson(String str) =>
      GetApproverModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetApproverModel.fromJson(Map<String, dynamic> json) =>
      GetApproverModel(
        items: json["items"] == null
            ? []
            : List<ItemApprover>.from(
                json["items"]!.map((x) => ItemApprover.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
      };
}

class ItemApprover {
  int? approveId;
  String? approveName;
  String? approvePicture;
  dynamic approveDate;
  int? status;

  ItemApprover({
    this.approveId,
    this.approveName,
    this.approvePicture,
    this.approveDate,
    this.status,
  });

  ItemApprover copyWith({
    int? approveId,
    String? approveName,
    String? approvePicture,
    dynamic approveDate,
    int? status,
  }) =>
      ItemApprover(
        approveId: approveId ?? this.approveId,
        approveName: approveName ?? this.approveName,
        approvePicture: approvePicture ?? this.approvePicture,
        approveDate: approveDate ?? this.approveDate,
        status: status ?? this.status,
      );

  factory ItemApprover.fromRawJson(String str) =>
      ItemApprover.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ItemApprover.fromJson(Map<String, dynamic> json) => ItemApprover(
        approveId: json["approveId"],
        approveName: json["approveName"],
        approvePicture: json["approvePicture"],
        approveDate: json["approveDate"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "approveId": approveId,
        "approveName": approveName,
        "approvePicture": approvePicture,
        "approveDate": approveDate,
        "status": status,
      };
}
