// To parse this JSON data, do
//
//     final addBookmarkResponse = addBookmarkResponseFromJson(jsonString);

import 'dart:convert';

AddBookmarkResponse addBookmarkResponseFromJson(String str) => AddBookmarkResponse.fromJson(json.decode(str));

String addBookmarkResponseToJson(AddBookmarkResponse data) => json.encode(data.toJson());

class AddBookmarkResponse {
  bool? success;
  String? message;
  Data? data;

  AddBookmarkResponse({
    this.success,
    this.message,
    this.data,
  });

  factory AddBookmarkResponse.fromJson(Map<String, dynamic> json) => AddBookmarkResponse(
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
