// To parse this JSON data, do
//
//     final getPrayerBookmarkResponse = getPrayerBookmarkResponseFromJson(jsonString);

import 'dart:convert';

GetPrayerBookmarkResponse getPrayerBookmarkResponseFromJson(String str) => GetPrayerBookmarkResponse.fromJson(json.decode(str));

String getPrayerBookmarkResponseToJson(GetPrayerBookmarkResponse data) => json.encode(data.toJson());

class GetPrayerBookmarkResponse {
  bool? success;
  String? message;
  List<PrayerBookmarkData>? data;

  GetPrayerBookmarkResponse({
    this.success,
    this.message,
    this.data,
  });

  factory GetPrayerBookmarkResponse.fromJson(Map<String, dynamic> json) => GetPrayerBookmarkResponse(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<PrayerBookmarkData>.from(json["data"]!.map((x) => PrayerBookmarkData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class PrayerBookmarkData {
  String? id;
  String? adminPostId;
  String? title;
  String? description;
  bool? isAnonymous;
  bool? isPrayed;
  int? prayerCount;
  PostedBy? postedBy;
  int? commentsCount;
  DateTime? createdAt;

  PrayerBookmarkData({
    this.id,
    this.adminPostId,
    this.title,
    this.description,
    this.isAnonymous,
    this.isPrayed,
    this.prayerCount,
    this.postedBy,
    this.commentsCount,
    this.createdAt,
  });

  factory PrayerBookmarkData.fromJson(Map<String, dynamic> json) => PrayerBookmarkData(
    id: json["_id"],
    adminPostId: json["admin_post_id"],
    title: json["title"],
    description: json["description"],
    isAnonymous: json["is_anonymous"],
    isPrayed: json["is_prayed"],
    prayerCount: json["prayer_count"],
    postedBy: json["posted_by"] == null ? null : PostedBy.fromJson(json["posted_by"]),
    commentsCount: json["comments_count"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "admin_post_id": adminPostId,
    "title": title,
    "description": description,
    "is_anonymous": isAnonymous,
    "is_prayed": isPrayed,
    "prayer_count": prayerCount,
    "posted_by": postedBy?.toJson(),
    "comments_count": commentsCount,
    "createdAt": createdAt?.toIso8601String(),
  };
}

class PostedBy {
  String? id;
  String? firstName;
  String? lastName;
  String? email;
  String? countryCode;
  String? phone;
  String? password;
  bool? isVerifiedUser;
  String? profileUrl;
  bool? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  PostedBy({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.countryCode,
    this.phone,
    this.password,
    this.isVerifiedUser,
    this.profileUrl,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory PostedBy.fromJson(Map<String, dynamic> json) => PostedBy(
    id: json["_id"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    email: json["email"],
    countryCode: json["country_code"],
    phone: json["phone"],
    password: json["password"],
    isVerifiedUser: json["is_verified_user"],
    profileUrl: json["profile_url"],
    isActive: json["is_active"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "first_name": firstName,
    "last_name": lastName,
    "email": email,
    "country_code": countryCode,
    "phone": phone,
    "password": password,
    "is_verified_user": isVerifiedUser,
    "profile_url": profileUrl,
    "is_active": isActive,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}
