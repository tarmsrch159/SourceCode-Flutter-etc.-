import 'dart:convert';

class ProfileModel {
  int employeeId;
  String employeeCode;
  String employeeName;
  String bu2Name;
  dynamic bu3Name;
  dynamic bu4Name;
  dynamic bu5Name;
  String bu6Name;
  dynamic bu7Name;
  dynamic bu8Name;
  String positionName;
  String jobLevelName;
  String groupName;
  String employeePicture;
  DateTime startDate;
  String serviceYear;

  ProfileModel({
    required this.employeeId,
    required this.employeeCode,
    required this.employeeName,
    required this.bu2Name,
    required this.bu3Name,
    required this.bu4Name,
    required this.bu5Name,
    required this.bu6Name,
    required this.bu7Name,
    required this.bu8Name,
    required this.positionName,
    required this.jobLevelName,
    required this.groupName,
    required this.employeePicture,
    required this.startDate,
    required this.serviceYear,
  });

  ProfileModel copyWith({
    int? employeeId,
    String? employeeCode,
    String? employeeName,
    String? bu2Name,
    dynamic bu3Name,
    dynamic bu4Name,
    dynamic bu5Name,
    String? bu6Name,
    dynamic bu7Name,
    dynamic bu8Name,
    String? positionName,
    String? jobLevelName,
    String? groupName,
    String? employeePicture,
    DateTime? startDate,
    String? serviceYear,
  }) =>
      ProfileModel(
        employeeId: employeeId ?? this.employeeId,
        employeeCode: employeeCode ?? this.employeeCode,
        employeeName: employeeName ?? this.employeeName,
        bu2Name: bu2Name ?? this.bu2Name,
        bu3Name: bu3Name ?? this.bu3Name,
        bu4Name: bu4Name ?? this.bu4Name,
        bu5Name: bu5Name ?? this.bu5Name,
        bu6Name: bu6Name ?? this.bu6Name,
        bu7Name: bu7Name ?? this.bu7Name,
        bu8Name: bu8Name ?? this.bu8Name,
        positionName: positionName ?? this.positionName,
        jobLevelName: jobLevelName ?? this.jobLevelName,
        groupName: groupName ?? this.groupName,
        employeePicture: employeePicture ?? this.employeePicture,
        startDate: startDate ?? this.startDate,
        serviceYear: serviceYear ?? this.serviceYear,
      );

  factory ProfileModel.fromRawJson(String str) =>
      ProfileModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
        employeeId: json["employeeId"],
        employeeCode: json["employeeCode"] ?? '',
        employeeName: json["employeeName"] ?? '',
        bu2Name: json["bu2Name"] ?? '',
        bu3Name: json["bu3Name"] ?? '',
        bu4Name: json["bu4Name"] ?? '',
        bu5Name: json["bu5Name"] ?? '',
        bu6Name: json["bu6Name"] ?? '',
        bu7Name: json["bu7Name"] ?? '',
        bu8Name: json["bu8Name"] ?? '',
        positionName: json["positionName"] ?? '',
        jobLevelName: json["jobLevelName"] ?? '',
        groupName: json["groupName"] ?? '',
        employeePicture: json["employeePicture"] ?? '',
        startDate: DateTime.parse(json["startDate"]),
        serviceYear: json["serviceYear"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "employeeId": employeeId,
        "employeeCode": employeeCode,
        "employeeName": employeeName,
        "bu2Name": bu2Name,
        "bu3Name": bu3Name,
        "bu4Name": bu4Name,
        "bu5Name": bu5Name,
        "bu6Name": bu6Name,
        "bu7Name": bu7Name,
        "bu8Name": bu8Name,
        "positionName": positionName,
        "jobLevelName": jobLevelName,
        "groupName": groupName,
        "employeePicture": employeePicture,
        "startDate": startDate.toIso8601String(),
        "serviceYear": serviceYear,
      };
}
