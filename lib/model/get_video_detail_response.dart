// To parse this JSON data, do
//
//     final getVideoDetailResponse = getVideoDetailResponseFromJson(jsonString);

import 'dart:convert';

GetVideoDetailResponse getVideoDetailResponseFromJson(String str) => GetVideoDetailResponse.fromJson(json.decode(str));

String getVideoDetailResponseToJson(GetVideoDetailResponse data) => json.encode(data.toJson());

class GetVideoDetailResponse {
  bool? success;
  String? message;
  Data? data;

  GetVideoDetailResponse({
    this.success,
    this.message,
    this.data,
  });

  factory GetVideoDetailResponse.fromJson(Map<String, dynamic> json) => GetVideoDetailResponse(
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
  List<VideoDetail>? videoDetails;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.id,
    this.title,
    this.videoDetails,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["_id"],
    title: json["title"],
    videoDetails: json["video_details"] == null ? [] : List<VideoDetail>.from(json["video_details"]!.map((x) => VideoDetail.fromJson(x))),
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "video_details": videoDetails == null ? [] : List<dynamic>.from(videoDetails!.map((x) => x.toJson())),
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}

class VideoDetail {
  String? title;
  String? description;
  String? thumbnailUrl;
  String? videoUrl;
  String? videoId;
  String? id;

  VideoDetail({
    this.title,
    this.description,
    this.thumbnailUrl,
    this.videoUrl,
    this.videoId,
    this.id,
  });

  factory VideoDetail.fromJson(Map<String, dynamic> json) => VideoDetail(
    title: json["title"],
    description: json["description"],
    thumbnailUrl: json["thumbnail_url"],
    videoUrl: json["video_url"],
    videoId: json["video_id"],
    id: json["_id"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "description": description,
    "thumbnail_url": thumbnailUrl,
    "video_url": videoUrl,
    "video_id": videoId,
    "_id": id,
  };
}
