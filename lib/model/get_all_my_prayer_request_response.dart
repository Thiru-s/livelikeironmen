// To parse this JSON data, do
//
//     final myPrayerRequestResponse = myPrayerRequestResponseFromJson(jsonString);

import 'dart:convert';

GetAllMyPrayerRequestResponse myPrayerRequestResponseFromJson(String str) => GetAllMyPrayerRequestResponse.fromJson(json.decode(str));

String myPrayerRequestResponseToJson(GetAllMyPrayerRequestResponse data) => json.encode(data.toJson());

class GetAllMyPrayerRequestResponse {
  bool? success;
  String? message;
  List<MyPrayerRequestData>? data;

  GetAllMyPrayerRequestResponse({
    this.success,
    this.message,
    this.data,
  });

  factory GetAllMyPrayerRequestResponse.fromJson(Map<String, dynamic> json) => GetAllMyPrayerRequestResponse(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<MyPrayerRequestData>.from(json["data"]!.map((x) => MyPrayerRequestData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class MyPrayerRequestData {
  String? id;
  String? title;
  String? description;
  int? prayerCount;
  int? commentCount;
  bool? isPrayed;
  bool? isAnonmyous;

  MyPrayerRequestData({
    this.id,
    this.title,
    this.description,
    this.prayerCount,
    this.commentCount,
    this.isPrayed,
    this.isAnonmyous
  });

  factory MyPrayerRequestData.fromJson(Map<String, dynamic> json) => MyPrayerRequestData(
    id: json["_id"],
    title: json["title"],
    description: json["description"],
    prayerCount: json["prayer_count"],
    commentCount: json["comment_count"],
    isPrayed: json["is_prayed"],
    isAnonmyous: json["is_anonmyous"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "prayer_count": prayerCount,
    "is_anonmyous": isAnonmyous,
    "is_prayed": isPrayed,
  };
}
