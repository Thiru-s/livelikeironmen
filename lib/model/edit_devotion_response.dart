// To parse this JSON data, do
//
//     final editDevotionResponse = editDevotionResponseFromJson(jsonString);

import 'dart:convert';

EditDevotionResponse editDevotionResponseFromJson(String str) => EditDevotionResponse.fromJson(json.decode(str));

String editDevotionResponseToJson(EditDevotionResponse data) => json.encode(data.toJson());

class EditDevotionResponse {
  bool? success;
  String? message;
  Data? data;

  EditDevotionResponse({
    this.success,
    this.message,
    this.data,
  });

  factory EditDevotionResponse.fromJson(Map<String, dynamic> json) => EditDevotionResponse(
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
