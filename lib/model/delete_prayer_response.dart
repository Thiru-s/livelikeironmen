// To parse this JSON data, do
//
//     final deletePrayerResponse = deletePrayerResponseFromJson(jsonString);

import 'dart:convert';

DeletePrayerResponse deletePrayerResponseFromJson(String str) => DeletePrayerResponse.fromJson(json.decode(str));

String deletePrayerResponseToJson(DeletePrayerResponse data) => json.encode(data.toJson());

class DeletePrayerResponse {
  bool? success;
  String? message;
  // Data? data;

  DeletePrayerResponse({
    this.success,
    this.message,
    // this.data,
  });

  factory DeletePrayerResponse.fromJson(Map<String, dynamic> json) => DeletePrayerResponse(
    success: json["success"],
    message: json["message"],
    // data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    // "data": data?.toJson(),
  };
}

class Data {
  Data();

  factory Data.fromJson(Map<String, dynamic> json) => Data(
  );

  Map<String, dynamic> toJson() => {
  };
}
