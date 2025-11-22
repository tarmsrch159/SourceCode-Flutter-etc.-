import 'dart:convert';

class NotificationListModel {
  int? amountDontRead;
  String? kind;
  int? pageNumber;
  int? totalItemCount;
  int? pageCount;
  int? pageSize;
  List<ItemsNotification>? items;

  NotificationListModel({
    this.amountDontRead,
    this.kind,
    this.pageNumber,
    this.totalItemCount,
    this.pageCount,
    this.pageSize,
    this.items,
  });

  NotificationListModel copyWith({
    int? amountDontRead,
    String? kind,
    int? pageNumber,
    int? totalItemCount,
    int? pageCount,
    int? pageSize,
    List<ItemsNotification>? items,
  }) =>
      NotificationListModel(
        amountDontRead: amountDontRead ?? this.amountDontRead,
        kind: kind ?? this.kind,
        pageNumber: pageNumber ?? this.pageNumber,
        totalItemCount: totalItemCount ?? this.totalItemCount,
        pageCount: pageCount ?? this.pageCount,
        pageSize: pageSize ?? this.pageSize,
        items: items ?? this.items,
      );

  factory NotificationListModel.fromRawJson(String str) =>
      NotificationListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NotificationListModel.fromJson(Map<String, dynamic> json) =>
      NotificationListModel(
        amountDontRead: json["amountDontRead"],
        kind: json["kind"],
        pageNumber: json["pageNumber"],
        totalItemCount: json["totalItemCount"],
        pageCount: json["pageCount"],
        pageSize: json["pageSize"],
        items: json["items"] == null
            ? []
            : List<ItemsNotification>.from(
                json["items"]!.map((x) => ItemsNotification.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "amountDontRead": amountDontRead,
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

class ItemsNotification {
  int? notiId;
  String? employeeId;
  String? title;
  String? massage;
  int? eventType;
  String? typeName;
  Data? data;
  DateTime? notificationDate;
  bool? isRead;

  ItemsNotification({
    this.notiId,
    this.employeeId,
    this.title,
    this.massage,
    this.eventType,
    this.typeName,
    this.data,
    this.notificationDate,
    this.isRead,
  });

  ItemsNotification copyWith({
    int? notiId,
    String? employeeId,
    String? title,
    String? massage,
    int? eventType,
    String? typeName,
    Data? data,
    DateTime? notificationDate,
    bool? isRead,
  }) =>
      ItemsNotification(
        notiId: notiId ?? this.notiId,
        employeeId: employeeId ?? this.employeeId,
        title: title ?? this.title,
        massage: massage ?? this.massage,
        eventType: eventType ?? this.eventType,
        typeName: typeName ?? this.typeName,
        data: data ?? this.data,
        notificationDate: notificationDate ?? this.notificationDate,
        isRead: isRead ?? this.isRead,
      );

  factory ItemsNotification.fromRawJson(String str) =>
      ItemsNotification.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ItemsNotification.fromJson(Map<String, dynamic> json) =>
      ItemsNotification(
        notiId: json["notiId"],
        employeeId: json["employeeId"],
        title: json["title"],
        massage: json["massage"],
        eventType: json["eventType"],
        typeName: json["typeName"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        notificationDate: json["notificationDate"] == null
            ? null
            : DateTime.parse(json["notificationDate"]),
        isRead: json["isRead"],
      );

  Map<String, dynamic> toJson() => {
        "notiId": notiId,
        "employeeId": employeeId,
        "title": title,
        "massage": massage,
        "eventType": eventType,
        "typeName": typeName,
        "data": data?.toJson(),
        "notificationDate": notificationDate?.toIso8601String(),
        "isRead": isRead,
      };
}

class Data {
  String? requestId;
  String? requesterName;
  String? requesterPosition;
  String? requesterPicture;

  Data({
    this.requestId,
    this.requesterName,
    this.requesterPosition,
    this.requesterPicture,
  });

  Data copyWith({
    String? requestId,
    String? requesterName,
    String? requesterPosition,
    String? requesterPicture,
  }) =>
      Data(
        requestId: requestId ?? this.requestId,
        requesterName: requesterName ?? this.requesterName,
        requesterPosition: requesterPosition ?? this.requesterPosition,
        requesterPicture: requesterPicture ?? this.requesterPicture,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        requestId: json["requestId"],
        requesterName: json["requesterName"],
        requesterPosition: json["requesterPosition"],
        requesterPicture: json["requesterPicture"],
      );

  Map<String, dynamic> toJson() => {
        "requestId": requestId,
        "requesterName": requesterName,
        "requesterPosition": requesterPosition,
        "requesterPicture": requesterPicture,
      };
}
