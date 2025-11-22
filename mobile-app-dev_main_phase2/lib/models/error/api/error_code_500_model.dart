import 'dart:convert';

class ErrorCode500ApiModel {
  String code;
  String message;
  String devMessage;
  String devStrack;
  String traceIdentifierId;

  ErrorCode500ApiModel({
    required this.code,
    required this.message,
    required this.devMessage,
    required this.devStrack,
    required this.traceIdentifierId,
  });

  ErrorCode500ApiModel copyWith({
    String? code,
    String? message,
    String? devMessage,
    String? devStrack,
    String? traceIdentifierId,
  }) =>
      ErrorCode500ApiModel(
        code: code ?? this.code,
        message: message ?? this.message,
        devMessage: devMessage ?? this.devMessage,
        devStrack: devStrack ?? this.devStrack,
        traceIdentifierId: traceIdentifierId ?? this.traceIdentifierId,
      );

  factory ErrorCode500ApiModel.fromRawJson(String str) =>
      ErrorCode500ApiModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ErrorCode500ApiModel.fromJson(Map<String, dynamic> json) =>
      ErrorCode500ApiModel(
        code: json["code"],
        message: json["message"],
        devMessage: json["devMessage"],
        devStrack: json["devStrack"],
        traceIdentifierId: json["traceIdentifierId"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "message": message,
        "devMessage": devMessage,
        "devStrack": devStrack,
        "traceIdentifierId": traceIdentifierId,
      };
}
