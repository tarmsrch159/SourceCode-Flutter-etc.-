import 'dart:convert';

class TravelAllowanceModel {
  String? kind;
  int? pageNumber;
  int? totalItemCount;
  int? pageCount;
  int? pageSize;
  List<TravelAllowanceItem>? items;

  TravelAllowanceModel({
    this.kind,
    this.pageNumber,
    this.totalItemCount,
    this.pageCount,
    this.pageSize,
    this.items,
  });

  TravelAllowanceModel copyWith({
    String? kind,
    int? pageNumber,
    int? totalItemCount,
    int? pageCount,
    int? pageSize,
    List<TravelAllowanceItem>? items,
  }) =>
      TravelAllowanceModel(
        kind: kind ?? this.kind,
        pageNumber: pageNumber ?? this.pageNumber,
        totalItemCount: totalItemCount ?? this.totalItemCount,
        pageCount: pageCount ?? this.pageCount,
        pageSize: pageSize ?? this.pageSize,
        items: items ?? this.items,
      );

  factory TravelAllowanceModel.fromRawJson(String str) =>
      TravelAllowanceModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TravelAllowanceModel.fromJson(Map<String, dynamic> json) =>
      TravelAllowanceModel(
        kind: json["kind"],
        pageNumber: json["pageNumber"],
        totalItemCount: json["totalItemCount"],
        pageCount: json["pageCount"],
        pageSize: json["pageSize"],
        items: json["items"] == null
            ? []
            : List<TravelAllowanceItem>.from(
                json["items"]!.map((x) => TravelAllowanceItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "kind": kind,
        "pageNumber": pageNumber,
        "totalItemCount": totalItemCount,
        "pageCount": pageCount,
        "pageSize": pageSize,
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
      };
}

class TravelAllowanceItem {
  int? requestId;
  DateTime? submitDate;
  int? statusId;
  String? requestNo;
  int? amountRecord;

  TravelAllowanceItem({
    this.requestId,
    this.submitDate,
    this.statusId,
    this.requestNo,
    this.amountRecord,
  });

  TravelAllowanceItem copyWith({
    int? requestId,
    DateTime? submitDate,
    int? statusId,
    String? requestNo,
    int? amountRecord,
  }) =>
      TravelAllowanceItem(
        requestId: requestId ?? this.requestId,
        submitDate: submitDate ?? this.submitDate,
        statusId: statusId ?? this.statusId,
        requestNo: requestNo ?? this.requestNo,
        amountRecord: amountRecord ?? this.amountRecord,
      );

  factory TravelAllowanceItem.fromRawJson(String str) =>
      TravelAllowanceItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TravelAllowanceItem.fromJson(Map<String, dynamic> json) =>
      TravelAllowanceItem(
        requestId: json["requestId"],
        submitDate: json["submitDate"] == null
            ? null
            : DateTime.parse(json["submitDate"]),
        statusId: json["statusId"],
        requestNo: json["requestNo"],
        amountRecord: json["amountRecord"],
      );

  Map<String, dynamic> toJson() => {
        "requestId": requestId,
        "submitDate": submitDate?.toIso8601String(),
        "statusId": statusId,
        "requestNo": requestNo,
        "amountRecord": amountRecord,
      };
}
