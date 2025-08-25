// To parse this JSON data, do
//
//     final addDevotionalContentResponse = addDevotionalContentResponseFromJson(jsonString);

import 'dart:convert';

AddDevotionalContentResponse addDevotionalContentResponseFromJson(String str) => AddDevotionalContentResponse.fromJson(json.decode(str));

String addDevotionalContentResponseToJson(AddDevotionalContentResponse data) => json.encode(data.toJson());

class AddDevotionalContentResponse {
  bool? success;
  String? message;
  Data? data;

  AddDevotionalContentResponse({
    this.success,
    this.message,
    this.data,
  });

  factory AddDevotionalContentResponse.fromJson(Map<String, dynamic> json) => AddDevotionalContentResponse(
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
