// To parse this JSON data, do
//
//     final getDevotionalBookmarkResponse = getDevotionalBookmarkResponseFromJson(jsonString);

import 'dart:convert';

GetDevotionalBookmarkResponse getDevotionalBookmarkResponseFromJson(String str) => GetDevotionalBookmarkResponse.fromJson(json.decode(str));

String getDevotionalBookmarkResponseToJson(GetDevotionalBookmarkResponse data) => json.encode(data.toJson());

class GetDevotionalBookmarkResponse {
  bool? success;
  String? message;
  List<DevotionalBookmarkData>? data;

  GetDevotionalBookmarkResponse({
    this.success,
    this.message,
    this.data,
  });

  factory GetDevotionalBookmarkResponse.fromJson(Map<String, dynamic> json) => GetDevotionalBookmarkResponse(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<DevotionalBookmarkData>.from(json["data"]!.map((x) => DevotionalBookmarkData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class DevotionalBookmarkData {
  String? id;
  String? adminPostId;
  String? title;
  String? description;
  String? sculpture;
  String? author;
  String? bannerUrl;
  String? url;
  Action? action;
  ActionCount? actionCount;
  int? commentsCount;
  PostedBy? postedBy;

  DevotionalBookmarkData({
    this.id,
    this.adminPostId,
    this.title,
    this.description,
    this.sculpture,
    this.author,
    this.bannerUrl,
    this.url,
    this.action,
    this.actionCount,
    this.commentsCount,
    this.postedBy,
  });

  factory DevotionalBookmarkData.fromJson(Map<String, dynamic> json) => DevotionalBookmarkData(
    id: json["_id"],
    adminPostId: json["admin_post_id"],
    title: json["title"],
    description: json["description"],
    sculpture: json["sculpture"],
    author: json["author"],
    bannerUrl: json["banner_url"],
    url: json["url"],
    action: json["action"] == null ? null : Action.fromJson(json["action"]),
    actionCount: json["actionCount"] == null ? null : ActionCount.fromJson(json["actionCount"]),
    commentsCount: json["comments_count"],
    postedBy: json["posted_by"] == null ? null : PostedBy.fromJson(json["posted_by"]),
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "admin_post_id": adminPostId,
    "title": title,
    "description": description,
    "sculpture": sculpture,
    "author": author,
    "banner_url": bannerUrl,
    "url": url,
    "action": action?.toJson(),
    "actionCount": actionCount?.toJson(),
    "comments_count": commentsCount,
    "posted_by": postedBy?.toJson(),
  };
}

class Action {
  String? userId;
  String? reactionType;
  bool? isLiked;
  bool? isLoved;
  bool? isWow;
  bool? isHaha;
  bool? isSad;
  bool? isPray;
  String? id;
  DateTime? timestamp;

  Action({
    this.userId,
    this.reactionType,
    this.isLiked,
    this.isLoved,
    this.isWow,
    this.isHaha,
    this.isSad,
    this.isPray,
    this.id,
    this.timestamp,
  });

  factory Action.fromJson(Map<String, dynamic> json) => Action(
    userId: json["user_id"],
    reactionType: json["reaction_type"],
    isLiked: json["is_liked"],
    isLoved: json["is_loved"],
    isWow: json["is_wow"],
    isHaha: json["is_haha"],
    isSad: json["is_sad"],
    isPray: json["is_pray"],
    id: json["_id"],
    timestamp: json["timestamp"] == null ? null : DateTime.parse(json["timestamp"]),
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "reaction_type": reactionType,
    "is_liked": isLiked,
    "is_loved": isLoved,
    "is_wow": isWow,
    "is_haha": isHaha,
    "is_sad": isSad,
    "is_pray": isPray,
    "_id": id,
    "timestamp": timestamp?.toIso8601String(),
  };
}

class ActionCount {
  int? likesCount;
  int? loveCount;
  int? wowCount;
  int? prayCount;
  int? sadCount;
  int? hahaCount;

  ActionCount({
    this.likesCount,
    this.loveCount,
    this.wowCount,
    this.prayCount,
    this.sadCount,
    this.hahaCount,
  });

  factory ActionCount.fromJson(Map<String, dynamic> json) => ActionCount(
    likesCount: json["likes_count"],
    loveCount: json["love_count"],
    wowCount: json["wow_count"],
    prayCount: json["pray_count"],
    sadCount: json["sad_count"],
    hahaCount: json["haha_count"],
  );

  Map<String, dynamic> toJson() => {
    "likes_count": likesCount,
    "love_count": loveCount,
    "wow_count": wowCount,
    "pray_count": prayCount,
    "sad_count": sadCount,
    "haha_count": hahaCount,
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
  dynamic profileUrl;
  bool? isActive;
  List<String>? deviceToken;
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
    this.deviceToken,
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
    deviceToken: json["device_token"] == null ? [] : List<String>.from(json["device_token"]!.map((x) => x)),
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
    "device_token": deviceToken == null ? [] : List<dynamic>.from(deviceToken!.map((x) => x)),
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}
