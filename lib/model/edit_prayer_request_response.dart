// To parse this JSON data, do
//
//     final editPrayerRequestResponse = editPrayerRequestResponseFromJson(jsonString);

import 'dart:convert';

EditPrayerRequestResponse editPrayerRequestResponseFromJson(String str) => EditPrayerRequestResponse.fromJson(json.decode(str));

String editPrayerRequestResponseToJson(EditPrayerRequestResponse data) => json.encode(data.toJson());

class EditPrayerRequestResponse {
  bool? success;
  String? message;
  Data? data;

  EditPrayerRequestResponse({
    this.success,
    this.message,
    this.data,
  });

  factory EditPrayerRequestResponse.fromJson(Map<String, dynamic> json) => EditPrayerRequestResponse(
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
