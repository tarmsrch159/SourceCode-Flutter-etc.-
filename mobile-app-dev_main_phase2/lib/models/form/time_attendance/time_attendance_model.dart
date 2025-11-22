import 'dart:convert';

class TimeAttendanceModel {
  String? kind;
  int? pageNumber;
  int? totalItemCount;
  int? pageCount;
  int? pageSize;
  List<TimeAttendanceFormItem>? items;

  TimeAttendanceModel({
    this.kind,
    this.pageNumber,
    this.totalItemCount,
    this.pageCount,
    this.pageSize,
    this.items,
  });

  TimeAttendanceModel copyWith({
    String? kind,
    int? pageNumber,
    int? totalItemCount,
    int? pageCount,
    int? pageSize,
    List<TimeAttendanceFormItem>? items,
  }) =>
      TimeAttendanceModel(
        kind: kind ?? this.kind,
        pageNumber: pageNumber ?? this.pageNumber,
        totalItemCount: totalItemCount ?? this.totalItemCount,
        pageCount: pageCount ?? this.pageCount,
        pageSize: pageSize ?? this.pageSize,
        items: items ?? this.items,
      );

  factory TimeAttendanceModel.fromRawJson(String str) =>
      TimeAttendanceModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TimeAttendanceModel.fromJson(Map<String, dynamic> json) =>
      TimeAttendanceModel(
        kind: json["kind"],
        pageNumber: json["pageNumber"],
        totalItemCount: json["totalItemCount"],
        pageCount: json["pageCount"],
        pageSize: json["pageSize"],
        items: json["items"] == null
            ? []
            : List<TimeAttendanceFormItem>.from(
                json["items"]!.map((x) => TimeAttendanceFormItem.fromJson(x))),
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

class TimeAttendanceFormItem {
  int? requestId;
  DateTime? submitDate;
  int? statusId;
  String? requestNo;
  int? amountRecord;

  TimeAttendanceFormItem({
    this.requestId,
    this.submitDate,
    this.statusId,
    this.requestNo,
    this.amountRecord,
  });

  TimeAttendanceFormItem copyWith({
    int? requestId,
    DateTime? submitDate,
    int? statusId,
    String? requestNo,
    int? amountRecord,
  }) =>
      TimeAttendanceFormItem(
        requestId: requestId ?? this.requestId,
        submitDate: submitDate ?? this.submitDate,
        statusId: statusId ?? this.statusId,
        requestNo: requestNo ?? this.requestNo,
        amountRecord: amountRecord ?? this.amountRecord,
      );

  factory TimeAttendanceFormItem.fromRawJson(String str) =>
      TimeAttendanceFormItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TimeAttendanceFormItem.fromJson(Map<String, dynamic> json) =>
      TimeAttendanceFormItem(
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
