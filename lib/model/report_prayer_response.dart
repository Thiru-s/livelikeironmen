// To parse this JSON data, do
//
//     final reportPrayerResponse = reportPrayerResponseFromJson(jsonString);

import 'dart:convert';

ReportPrayerResponse reportPrayerResponseFromJson(String str) => ReportPrayerResponse.fromJson(json.decode(str));

String reportPrayerResponseToJson(ReportPrayerResponse data) => json.encode(data.toJson());

class ReportPrayerResponse {
  bool? success;
  String? message;
  ReportPrayerData? data;

  ReportPrayerResponse({
    this.success,
    this.message,
    this.data,
  });

  factory ReportPrayerResponse.fromJson(Map<String, dynamic> json) => ReportPrayerResponse(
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
