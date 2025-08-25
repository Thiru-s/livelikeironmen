// To parse this JSON data, do
//
//     final reportPrayerResponse = reportPrayerResponseFromJson(jsonString);

import 'dart:convert';

DeleteDevotionCommentResponse deleteDevotionCommentResponseFromJson(String str) => DeleteDevotionCommentResponse.fromJson(json.decode(str));

String deleteDevotionCommentResponseToJson(DeleteDevotionCommentResponse data) => json.encode(data.toJson());

class DeleteDevotionCommentResponse {
  bool? success;
  String? message;
  ReportPrayerData? data;

  DeleteDevotionCommentResponse({
    this.success,
    this.message,
    this.data,
  });

  factory DeleteDevotionCommentResponse.fromJson(Map<String, dynamic> json) => DeleteDevotionCommentResponse(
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
