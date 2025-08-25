// To parse this JSON data, do
//
//     final addPrayerBookmarkResponse = addPrayerBookmarkResponseFromJson(jsonString);

import 'dart:convert';

AddPrayerBookmarkResponse addPrayerBookmarkResponseFromJson(String str) => AddPrayerBookmarkResponse.fromJson(json.decode(str));

String addPrayerBookmarkResponseToJson(AddPrayerBookmarkResponse data) => json.encode(data.toJson());

class AddPrayerBookmarkResponse {
  bool? success;
  String? message;
  Data? data;

  AddPrayerBookmarkResponse({
    this.success,
    this.message,
    this.data,
  });

  factory AddPrayerBookmarkResponse.fromJson(Map<String, dynamic> json) => AddPrayerBookmarkResponse(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
  };
}

class Data {
  Data();

  factory Data.fromJson(Map<String, dynamic> json) => Data(
  );

  Map<String, dynamic> toJson() => {
  };
}
