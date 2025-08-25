// To parse this JSON data, do
//
//     final getAllSupportResponse = getAllSupportResponseFromJson(jsonString);

import 'dart:convert';

GetAllSupportResponse getAllSupportResponseFromJson(String str) => GetAllSupportResponse.fromJson(json.decode(str));

String getAllSupportResponseToJson(GetAllSupportResponse data) => json.encode(data.toJson());

class GetAllSupportResponse {
  bool? success;
  String? message;
  List<SupportVideoData>? data;

  GetAllSupportResponse({
    this.success,
    this.message,
    this.data,
  });

  factory GetAllSupportResponse.fromJson(Map<String, dynamic> json) => GetAllSupportResponse(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<SupportVideoData>.from(json["data"]!.map((x) => SupportVideoData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class SupportVideoData {
  String? id;
  String? title;
  String? thumbnailUrl;
  String? videoId;
  String? videoUrl;
  String? submitUrl;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  SupportVideoData({
    this.id,
    this.title,
    this.thumbnailUrl,
    this.videoId,
    this.videoUrl,
    this.submitUrl,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory SupportVideoData.fromJson(Map<String, dynamic> json) => SupportVideoData(
    id: json["_id"],
    title: json["title"],
    thumbnailUrl: json["thumbnail_url"],
    videoId: json["video_id"],
    videoUrl: json["video_url"]?? '',
    submitUrl: json["submit_url"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "thumbnail_url": thumbnailUrl,
    "video_id": videoId,
    "video_url": videoUrl,
    "submit_url": submitUrl,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}
