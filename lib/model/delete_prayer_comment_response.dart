// To parse this JSON data, do
//
//     final reportPrayerResponse = reportPrayerResponseFromJson(jsonString);

import 'dart:convert';

DeletePrayerCommentResponse deletePrayerCommentResponseFromJson(String str) => DeletePrayerCommentResponse.fromJson(json.decode(str));

String deletePrayerCommentResponseToJson(DeletePrayerCommentResponse data) => json.encode(data.toJson());

class DeletePrayerCommentResponse {
  bool? success;
  String? message;
  ReportPrayerData? data;

  DeletePrayerCommentResponse({
    this.success,
    this.message,
    this.data,
  });

  factory DeletePrayerCommentResponse.fromJson(Map<String, dynamic> json) => DeletePrayerCommentResponse(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? null : ReportPrayerData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
  };
}

class ReportPrayerData {
  ReportPrayerData();

  factory ReportPrayerData.fromJson(Map<String, dynamic> json) => ReportPrayerData(
  );

  Map<String, dynamic> toJson() => {
  };
}
