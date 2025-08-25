// To parse this JSON data, do
//
//     final submitDevotionResponse = submitDevotionResponseFromJson(jsonString);

import 'dart:convert';

import 'package:live_like_iron_man_flutter/utils/constants.dart';

GetSubmitDevotionResponse submitDevotionResponseFromJson(String str) => GetSubmitDevotionResponse.fromJson(json.decode(str));

String submitDevotionResponseToJson(GetSubmitDevotionResponse data) => json.encode(data.toJson());

class GetSubmitDevotionResponse {
  bool? success;
  String? message;
  List<SubmittedDevotionData>? data;

  GetSubmitDevotionResponse({
    this.success,
    this.message,
    this.data,
  });

  factory GetSubmitDevotionResponse.fromJson(Map<String, dynamic> json) => GetSubmitDevotionResponse(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<SubmittedDevotionData>.from(json["data"]!.map((x) => SubmittedDevotionData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class SubmittedDevotionData {
  String? id;
  String? title;
  String? description;
  String? url;
  String? bannerUrl;
  String? sculpture;
  String? author;
  String? postedBy;
  String? verifiedByAdmin;
  List<dynamic>? reactions;
  List<dynamic>? comments;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  SubmittedDevotionData({
    this.id,
    this.title,
    this.description,
    this.url,
    this.bannerUrl,
    this.sculpture,
    this.author,
    this.postedBy,
    this.verifiedByAdmin,
    this.reactions,
    this.comments,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory SubmittedDevotionData.fromJson(Map<String, dynamic> json) => SubmittedDevotionData(
    id: json["_id"],
    title: json["title"],
    description: json["description"],
    url: json["url"],
    // bannerUrl: json["banner_url"]!=null ?"$IMAGE_BASEURL${json['banner_url']}":"",
    bannerUrl: json["banner_url"]!=null?json['banner_url']:"",
    sculpture: json["sculpture"],
    author: json["author"],
    postedBy: json["posted_by"],
    verifiedByAdmin: json["verified_by_admin"],
    reactions: json["reactions"] == null ? [] : List<dynamic>.from(json["reactions"]!.map((x) => x)),
    comments: json["comments"] == null ? [] : List<dynamic>.from(json["comments"]!.map((x) => x)),
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "url": url,
    "banner_url": bannerUrl,
    "sculpture": sculpture,
    "posted_by": postedBy,
    "verified_by_admin": verifiedByAdmin,
    "reactions": reactions == null ? [] : List<dynamic>.from(reactions!.map((x) => x)),
    "comments": comments == null ? [] : List<dynamic>.from(comments!.map((x) => x)),
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}
