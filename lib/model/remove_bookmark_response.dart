// To parse this JSON data, do
//
//     final removeBookmarkResponse = removeBookmarkResponseFromJson(jsonString);

import 'dart:convert';

RemoveBookmarkResponse removeBookmarkResponseFromJson(String str) => RemoveBookmarkResponse.fromJson(json.decode(str));

String removeBookmarkResponseToJson(RemoveBookmarkResponse data) => json.encode(data.toJson());

class RemoveBookmarkResponse {
  bool? success;
  String? message;
  Data? data;

  RemoveBookmarkResponse({
    this.success,
    this.message,
    this.data,
  });

  factory RemoveBookmarkResponse.fromJson(Map<String, dynamic> json) => RemoveBookmarkResponse(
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
