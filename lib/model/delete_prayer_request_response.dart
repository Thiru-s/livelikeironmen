// To parse this JSON data, do
//
//     final deletePrayerRequestResponse = deletePrayerRequestResponseFromJson(jsonString);

import 'dart:convert';

DeletePrayerRequestResponse deletePrayerRequestResponseFromJson(String str) => DeletePrayerRequestResponse.fromJson(json.decode(str));

String deletePrayerRequestResponseToJson(DeletePrayerRequestResponse data) => json.encode(data.toJson());

class DeletePrayerRequestResponse {
  bool? success;
  String? message;
  Data? data;

  DeletePrayerRequestResponse({
    this.success,
    this.message,
    this.data,
  });

  factory DeletePrayerRequestResponse.fromJson(Map<String, dynamic> json) => DeletePrayerRequestResponse(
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
