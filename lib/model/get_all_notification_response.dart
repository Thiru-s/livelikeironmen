// To parse this JSON data, do
//
//     final getAllNotificationResponse = getAllNotificationResponseFromJson(jsonString);

import 'dart:convert';

GetAllNotificationResponse getAllNotificationResponseFromJson(String str) => GetAllNotificationResponse.fromJson(json.decode(str));

String getAllNotificationResponseToJson(GetAllNotificationResponse data) => json.encode(data.toJson());

class GetAllNotificationResponse {
  bool? success;
  String? message;
  List<NotificationData>? data;

  GetAllNotificationResponse({
    this.success,
    this.message,
    this.data,
  });

  factory GetAllNotificationResponse.fromJson(Map<String, dynamic> json) => GetAllNotificationResponse(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<NotificationData>.from(json["data"]!.map((x) => NotificationData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class NotificationData {
  String? id;
  String? title;
  String? description;
  String? userId;
  bool? isRead;
  dynamic image;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  NotificationData({
    this.id,
    this.title,
    this.description,
    this.userId,
    this.isRead,
    this.image,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) => NotificationData(
    id: json["_id"],
    title: json["title"],
    description: json["description"],
    userId: json["user_id"],
    isRead: json["is_read"],
    image: json["image"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "user_id": userId,
    "is_read": isRead,
    "image": image,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}
