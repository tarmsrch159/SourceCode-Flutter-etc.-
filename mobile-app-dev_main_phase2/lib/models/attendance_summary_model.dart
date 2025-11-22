import 'dart:convert';

class AttendanceSummaryModel {
  int employeeId;
  String actualAbsent;
  String actualLeave;
  String actualLate;
  String totalWorkingDay;
  String actualWorkingDay;
  double percentage;

  AttendanceSummaryModel({
    required this.employeeId,
    required this.actualAbsent,
    required this.actualLeave,
    required this.actualLate,
    required this.totalWorkingDay,
    required this.actualWorkingDay,
    required this.percentage,
  });

  AttendanceSummaryModel copyWith({
    int? employeeId,
    String? actualAbsent,
    String? actualLeave,
    String? actualLate,
    String? totalWorkingDay,
    String? actualWorkingDay,
    double? percentage,
  }) =>
      AttendanceSummaryModel(
        employeeId: employeeId ?? this.employeeId,
        actualAbsent: actualAbsent ?? this.actualAbsent,
        actualLeave: actualLeave ?? this.actualLeave,
        actualLate: actualLate ?? this.actualLate,
        totalWorkingDay: totalWorkingDay ?? this.totalWorkingDay,
        actualWorkingDay: actualWorkingDay ?? this.actualWorkingDay,
        percentage: percentage ?? this.percentage,
      );

  factory AttendanceSummaryModel.fromRawJson(String str) =>
      AttendanceSummaryModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AttendanceSummaryModel.fromJson(Map<String, dynamic> json) =>
      AttendanceSummaryModel(
        employeeId: json["employeeId"],
        actualAbsent: json["actualAbsent"],
        actualLeave: json["actualLeave"],
        actualLate: json["actualLate"],
        totalWorkingDay: json["totalWorkingDay"],
        actualWorkingDay: json["actualWorkingDay"],
        percentage: json["percentage"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "employeeId": employeeId,
        "actualAbsent": actualAbsent,
        "actualLeave": actualLeave,
        "actualLate": actualLate,
        "totalWorkingDay": totalWorkingDay,
        "actualWorkingDay": actualWorkingDay,
        "percentage": percentage,
      };
}
