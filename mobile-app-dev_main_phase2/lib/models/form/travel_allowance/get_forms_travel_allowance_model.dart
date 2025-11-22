import 'dart:convert';

class GetFormsTravelAllowanceModel {
  int? requestId;
  DateTime? requestDate;
  List<ItemTravelGetForm>? items;
  String? remark;

  GetFormsTravelAllowanceModel({
    this.requestId,
    this.requestDate,
    this.items,
    this.remark,
  });

  GetFormsTravelAllowanceModel copyWith({
    int? requestId,
    DateTime? requestDate,
    List<ItemTravelGetForm>? items,
    String? remark,
  }) =>
      GetFormsTravelAllowanceModel(
        requestId: requestId ?? this.requestId,
        requestDate: requestDate ?? this.requestDate,
        items: items ?? this.items,
        remark: remark ?? this.remark,
      );

  factory GetFormsTravelAllowanceModel.fromRawJson(String str) =>
      GetFormsTravelAllowanceModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetFormsTravelAllowanceModel.fromJson(Map<String, dynamic> json) =>
      GetFormsTravelAllowanceModel(
        requestId: json["requestId"],
        items: json["items"] == null
            ? []
            : List<ItemTravelGetForm>.from(
                json["items"]!.map((x) => ItemTravelGetForm.fromJson(x))),
        remark: json["remark"],
      );

  Map<String, dynamic> toJson() => {
        "requestId": requestId,
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
        "remark": remark,
      };
}

class ItemTravelGetForm {
  int? id;
  DateTime? departureDate;
  DateTime? returnDate;
  int? locationId;
  String? location;
  String? subject;
  String? purpose;
  int? days;
  double? allowance;
  double? total;
  String? remark;
  int? sequence;

  ItemTravelGetForm({
    this.id,
    this.departureDate,
    this.returnDate,
    this.locationId,
    this.location,
    this.subject,
    this.purpose,
    this.days,
    this.allowance,
    this.total,
    this.remark,
    this.sequence,
  });

  ItemTravelGetForm copyWith({
    int? id,
    DateTime? departureDate,
    DateTime? returnDate,
    int? locationId,
    String? location,
    String? subject,
    String? purpose,
    int? days,
    double? allowance,
    double? total,
    String? remark,
    int? sequence,
  }) =>
      ItemTravelGetForm(
        id: id ?? this.id,
        departureDate: departureDate ?? this.departureDate,
        returnDate: returnDate ?? this.returnDate,
        locationId: locationId ?? this.locationId,
        location: location ?? this.location,
        subject: subject ?? this.subject,
        purpose: purpose ?? this.purpose,
        days: days ?? this.days,
        allowance: allowance ?? this.allowance,
        total: total ?? this.total,
        remark: remark ?? this.remark,
        sequence: sequence ?? this.sequence,
      );

  factory ItemTravelGetForm.fromRawJson(String str) =>
      ItemTravelGetForm.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ItemTravelGetForm.fromJson(Map<String, dynamic> json) =>
      ItemTravelGetForm(
        id: json["id"],
        departureDate: json["departureDate"] == null
            ? null
            : DateTime.parse(json["departureDate"]),
        returnDate: json["returnDate"] == null
            ? null
            : DateTime.parse(json["returnDate"]),
        locationId: json["locationId"],
        location: json["location"],
        subject: json["subject"],
        purpose: json["purpose"],
        days: json["days"],
        allowance: json["allowance"],
        total: json["total"],
        remark: json["remark"],
        sequence: json["sequence"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "departureDate": departureDate?.toIso8601String(),
        "returnDate": returnDate?.toIso8601String(),
        "locationId": locationId,
        "location": location,
        "subject": subject,
        "purpose": purpose,
        "days": days,
        "allowance": allowance,
        "total": total,
        "remark": remark,
        "sequence": sequence,
      };
}
