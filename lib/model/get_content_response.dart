// To parse this JSON data, do
//
//     final getContentResponse = getContentResponseFromJson(jsonString);

import 'dart:convert';

GetContentResponse getContentResponseFromJson(String str) => GetContentResponse.fromJson(json.decode(str));

String getContentResponseToJson(GetContentResponse data) => json.encode(data.toJson());

class GetContentResponse {
  bool? success;
  String? message;
  Data? data;

  GetContentResponse({
    this.success,
    this.message,
    this.data,
  });

  factory GetContentResponse.fromJson(Map<String, dynamic> json) => GetContentResponse(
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
  String? id;
  String? title;
  String? content;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.id,
    this.title,
    this.content,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["_id"],
    title: json["title"],
    content: json["content"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "content": content,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}
