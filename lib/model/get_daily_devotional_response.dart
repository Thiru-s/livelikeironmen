// To parse this JSON data, do
//
//     final getDailyDevotionalResponse = getDailyDevotionalResponseFromJson(jsonString);

import 'dart:convert';

GetDailyDevotionalResponse getDailyDevotionalResponseFromJson(String str) => GetDailyDevotionalResponse.fromJson(json.decode(str));

String getDailyDevotionalResponseToJson(GetDailyDevotionalResponse data) => json.encode(data.toJson());

class GetDailyDevotionalResponse {
  bool? success;
  String? message;
  Data? data;

  GetDailyDevotionalResponse({
    this.success,
    this.message,
    this.data,
  });

  factory GetDailyDevotionalResponse.fromJson(Map<String, dynamic> json) => GetDailyDevotionalResponse(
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
  List<DevotionalDetail>? devotionalDetails;
  List<BannerData>? banners;

  Data({
    this.devotionalDetails,
    this.banners,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    devotionalDetails: json["devotional_details"] == null ? [] : List<DevotionalDetail>.from(json["devotional_details"]!.map((x) => DevotionalDetail.fromJson(x))),
    banners: json["banners"] == null ? [] : List<BannerData>.from(json["banners"]!.map((x) => BannerData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "devotional_details": devotionalDetails == null ? [] : List<dynamic>.from(devotionalDetails!.map((x) => x.toJson())),
    "banners": banners == null ? [] : List<dynamic>.from(banners!.map((x) => x.toJson())),
  };
}

class BannerData {
  String? id;
  String? bannerUrl;

  BannerData({
    this.id,
    this.bannerUrl,
  });

  factory BannerData.fromJson(Map<String, dynamic> json) => BannerData(
    id: json["_id"],
    bannerUrl: json["banner_url"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "banner_url": bannerUrl,
  };
}

class DevotionalDetail {
  String? id;
  String? title;
  String? description;
  String? url;
  String? bannerUrl;
  String? sculpture;
  String? author;
  DateTime? scheduleAt;
  bool? isActive;
  PostedBy? postedBy;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  int? commentCount;
  Actions? actions;
  bool? isBookmarked;
  ActionCount? actionCount;

  DevotionalDetail({
    this.id,
    this.title,
    this.description,
    this.url,
    this.bannerUrl,
    this.sculpture,
    this.author,
    this.scheduleAt,
    this.isActive,
    this.postedBy,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.commentCount,
    this.actions,
    this.isBookmarked,
    this.actionCount,
  });

  factory DevotionalDetail.fromJson(Map<String, dynamic> json) => DevotionalDetail(
    id: json["_id"],
    title: json["title"],
    description: json["description"],
    url: json["url"],
    bannerUrl: json["banner_url"],
    sculpture: json["sculpture"],
    author: json["author"],
    scheduleAt: json["schedule_at"] == null ? null : DateTime.parse(json["schedule_at"]),
    isActive: json["is_active"],
    postedBy: json["posted_by"] == null ? null : PostedBy.fromJson(json["posted_by"]),
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
    commentCount: json["comment_count"],
    actions: json["actions"] == null ? null : Actions.fromJson(json["actions"]),
    isBookmarked: json["isBookmarked"],
    actionCount: json["actionCount"] == null ? null : ActionCount.fromJson(json["actionCount"]),
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "url": url,
    "banner_url": bannerUrl,
    "sculpture": sculpture,
    "schedule_at": scheduleAt?.toIso8601String(),
    "is_active": isActive,
    "posted_by": postedBy?.toJson(),
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
    "comment_count": commentCount,
    "actions": actions?.toJson(),
    "isBookmarked": isBookmarked,
    "actionCount": actionCount?.toJson(),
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

class Actions {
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

  Actions({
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

  factory Actions.fromJson(Map<String, dynamic> json) => Actions(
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
