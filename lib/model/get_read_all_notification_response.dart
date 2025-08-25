// To parse this JSON data, do
//
//     final getReadAllNotificationResponse = getReadAllNotificationResponseFromJson(jsonString);

import 'dart:convert';

GetReadAllNotificationResponse getReadAllNotificationResponseFromJson(String str) => GetReadAllNotificationResponse.fromJson(json.decode(str));

String getReadAllNotificationResponseToJson(GetReadAllNotificationResponse data) => json.encode(data.toJson());

class GetReadAllNotificationResponse {
  bool? success;
  String? message;
  Data? data;

  GetReadAllNotificationResponse({
    this.success,
    this.message,
    this.data,
  });

  factory GetReadAllNotificationResponse.fromJson(Map<String, dynamic> json) => GetReadAllNotificationResponse(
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
  bool? isRead;

  Data({
    this.isRead,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    isRead: json["is_read"],
  );

  Map<String, dynamic> toJson() => {
    "is_read": isRead,
  };
}
