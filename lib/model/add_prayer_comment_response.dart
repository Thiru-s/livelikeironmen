// To parse this JSON data, do
//
//     final addPrayerCommentResponse = addPrayerCommentResponseFromJson(jsonString);

import 'dart:convert';

AddPrayerCommentResponse addPrayerCommentResponseFromJson(String str) => AddPrayerCommentResponse.fromJson(json.decode(str));

String addPrayerCommentResponseToJson(AddPrayerCommentResponse data) => json.encode(data.toJson());

class AddPrayerCommentResponse {
  bool? success;
  String? message;
  AddPrayerData? data;

  AddPrayerCommentResponse({
    this.success,
    this.message,
    this.data,
  });

  factory AddPrayerCommentResponse.fromJson(Map<String, dynamic> json) => AddPrayerCommentResponse(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? null : AddPrayerData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
  };
}

class AddPrayerData {
  AddPrayerData();

  factory AddPrayerData.fromJson(Map<String, dynamic> json) => AddPrayerData(
  );

  Map<String, dynamic> toJson() => {
  };
}
