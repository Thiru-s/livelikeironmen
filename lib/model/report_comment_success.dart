// To parse this JSON data, do
//
//     final reportCommentResponse = reportCommentResponseFromJson(jsonString);

import 'dart:convert';

ReportCommentResponse reportCommentResponseFromJson(String str) => ReportCommentResponse.fromJson(json.decode(str));

String reportCommentResponseToJson(ReportCommentResponse data) => json.encode(data.toJson());

class ReportCommentResponse {
  bool? success;
  String? message;
  ReportCommentData? data;

  ReportCommentResponse({
    this.success,
    this.message,
    this.data,
  });

  factory ReportCommentResponse.fromJson(Map<String, dynamic> json) => ReportCommentResponse(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? null : ReportCommentData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
  };
}

class ReportCommentData {
  ReportCommentData();

  factory ReportCommentData.fromJson(Map<String, dynamic> json) => ReportCommentData(
  );

  Map<String, dynamic> toJson() => {
  };
}
