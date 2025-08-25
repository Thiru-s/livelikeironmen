
import 'dart:convert';

GetAllPrayerResponse getAllPrayerResponseFromJson(String str) => GetAllPrayerResponse.fromJson(json.decode(str));

String getAllPrayerResponseToJson(GetAllPrayerResponse data) => json.encode(data.toJson());

class GetAllPrayerResponse {
  bool? success;
  String? message;
  Data? data;

  GetAllPrayerResponse({
    this.success,
    this.message,
    this.data,
  });

  factory GetAllPrayerResponse.fromJson(Map<String, dynamic> json) => GetAllPrayerResponse(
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
  List<PrayerDetail>? prayerDetails;
  List<PrayerBanner>? banners;

  Data({
    this.prayerDetails,
    this.banners,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    prayerDetails: json["prayer_details"] == null ? [] : List<PrayerDetail>.from(json["prayer_details"]!.map((x) => PrayerDetail.fromJson(x))),
    banners: json["banners"] == null ? [] : List<PrayerBanner>.from(json["banners"]!.map((x) => PrayerBanner.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "prayer_details": prayerDetails == null ? [] : List<dynamic>.from(prayerDetails!.map((x) => x.toJson())),
    "banners": banners == null ? [] : List<dynamic>.from(banners!.map((x) => x.toJson())),
  };
}

class PrayerBanner {
  String? id;
  String? bannerUrl;

  PrayerBanner({
    this.id,
    this.bannerUrl,
  });

  factory PrayerBanner.fromJson(Map<String, dynamic> json) => PrayerBanner(
    id: json["_id"],
    bannerUrl: json["banner_url"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "banner_url": bannerUrl,
  };
}

class PrayerDetail {
  String? id;
  String? title;
  String? description;
  PostedBy? postedBy;
  bool? isAnonmyous;
  List<PrayerAction>? prayerAction;
  List<ReportedUser>? reportedUsers;
  List<Comment>? comments;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  int? likeCount;
  bool? isLove;
  int? prayerCount;
  bool? isPrayed;
  bool? isReported;
  int? commentsCount;
  String? timeStamp;
  bool? isBookmarked;
  bool isDescriptionExpanded = false;

  PrayerDetail({
    this.id,
    this.title,
    this.description,
    this.postedBy,
    this.isAnonmyous,
    this.prayerAction,
    this.reportedUsers,
    this.comments,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.likeCount,
    this.isPrayed,
    this.prayerCount,
    this.isLove,
    this.isReported,
    this.commentsCount,
    this.timeStamp,
    this.isBookmarked,
  });

  factory PrayerDetail.fromJson(Map<String, dynamic> json) => PrayerDetail(
    id: json["_id"],
    title: json["title"],
    description: json["description"],
    postedBy: json["posted_by"] == null ? null : PostedBy.fromJson(json["posted_by"]),
    isAnonmyous: json["is_anonmyous"],
    prayerAction: json["prayer_action"] == null ? [] : List<PrayerAction>.from(json["prayer_action"]!.map((x) => PrayerAction.fromJson(x))),
    reportedUsers: json["reported_users"] == null ? [] : List<ReportedUser>.from(json["reported_users"]!.map((x) => ReportedUser.fromJson(x))),
    comments: json["comments"] == null ? [] : List<Comment>.from(json["comments"]!.map((x) => Comment.fromJson(x))),
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
    likeCount: json["total_like_count"],
    prayerCount: json["prayer_count"],
    isLove: json["is_loved"],
    isPrayed: json["is_prayed"],
    isReported: json["is_reported"],
    commentsCount: json["comments_count"],
    timeStamp: json["timeStamp"],
    isBookmarked: json["is_bookmarked"],

  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "posted_by": postedBy?.toJson(),
    "is_anonmyous": isAnonmyous,
    "prayer_action": prayerAction == null ? [] : List<dynamic>.from(prayerAction!.map((x) => x.toJson())),
    "reported_users": reportedUsers == null ? [] : List<dynamic>.from(reportedUsers!.map((x) => x.toJson())),
    "comments": comments == null ? [] : List<dynamic>.from(comments!.map((x) => x.toJson())),
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
    "prayer_count": prayerCount,
    "total_like_count": likeCount,
    "is_loved": isLove,
    "is_prayed": isPrayed,
    "is_reported": isReported,
    "comments_count": commentsCount,
    "timeStamp": timeStamp,
  };
}

class Comment {
  String? userId;
  String? commentText;
  String? id;
  DateTime? timestamp;
  List<ReportedUser>? reportedUsers;

  Comment({
    this.userId,
    this.commentText,
    this.id,
    this.timestamp,
    this.reportedUsers,
  });

  factory Comment.fromJson(Map<String, dynamic> json) => Comment(
    userId: json["user_id"],
    commentText: json["comment_text"],
    id: json["_id"],
    timestamp: json["timestamp"] == null ? null : DateTime.parse(json["timestamp"]),
    reportedUsers: json["reported_users"] == null ? [] : List<ReportedUser>.from(json["reported_users"]!.map((x) => ReportedUser.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "comment_text": commentText,
    "_id": id,
    "timestamp": timestamp?.toIso8601String(),
    "reported_users": reportedUsers == null ? [] : List<dynamic>.from(reportedUsers!.map((x) => x.toJson())),
  };
}

class ReportedUser {
  String? userId;
  bool? isReported;
  String? id;
  DateTime? timestamp;

  ReportedUser({
    this.userId,
    this.isReported,
    this.id,
    this.timestamp,
  });

  factory ReportedUser.fromJson(Map<String, dynamic> json) => ReportedUser(
    userId: json["user_id"],
    isReported: json["is_reported"],
    id: json["_id"],
    timestamp: json["timestamp"] == null ? null : DateTime.parse(json["timestamp"]),
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "is_reported": isReported,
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

class PrayerAction {
  String? userId;
  String? isPrayed;
  String? id;
  DateTime? prayedAt;

  PrayerAction({
    this.userId,
    this.isPrayed,
    this.id,
    this.prayedAt,
  });

  factory PrayerAction.fromJson(Map<String, dynamic> json) => PrayerAction(
    userId: json["user_id"],
    isPrayed: json["is_prayed"],
    id: json["_id"],
    prayedAt: json["prayed_at"] == null ? null : DateTime.parse(json["prayed_at"]),
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "is_prayed": isPrayed,
    "_id": id,
    "prayed_at": prayedAt?.toIso8601String(),
  };
}
