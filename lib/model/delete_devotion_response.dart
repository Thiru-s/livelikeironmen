// To parse this JSON data, do
//
//     final deleteDevotionResponse = deleteDevotionResponseFromJson(jsonString);

import 'dart:convert';

DeleteDevotionResponse deleteDevotionResponseFromJson(String str) => DeleteDevotionResponse.fromJson(json.decode(str));

String deleteDevotionResponseToJson(DeleteDevotionResponse data) => json.encode(data.toJson());

class DeleteDevotionResponse {
  bool? success;
  String? message;
  Data? data;

  DeleteDevotionResponse({
    this.success,
    this.message,
    this.data,
  });

  factory DeleteDevotionResponse.fromJson(Map<String, dynamic> json) => DeleteDevotionResponse(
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
