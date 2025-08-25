
import 'dart:convert';

GetAllPrayerCommentResponse getAllPrayerCommentResponseFromJson(String str) => GetAllPrayerCommentResponse.fromJson(json.decode(str));

String getAllPrayerCommentResponseToJson(GetAllPrayerCommentResponse data) => json.encode(data.toJson());


class GetAllPrayerCommentResponse {
  bool? success;
  String? message;
  List<Data1>? data;

  GetAllPrayerCommentResponse({this.success, this.message, this.data});

  GetAllPrayerCommentResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data1>[];
      json['data'].forEach((v) {
        data!.add(new Data1.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data1 {
  String? sId;
  List<Comments>? comments;

  Data1({this.sId, this.comments});

  Data1.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    if (json['comments'] != null) {
      comments = <Comments>[];
      json['comments'].forEach((v) {
        comments!.add(new Comments.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    if (this.comments != null) {
      data['comments'] = this.comments!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Comments {
  UserId? userId;
  String? commentText;
  String? sId;
  String? timestamp;
  List<Null>? reportedUsers;
  int? totalLikeCount;
  bool? isLike;

  Comments(
      {this.userId,
        this.commentText,
        this.sId,
        this.timestamp,
        this.reportedUsers,
        this.totalLikeCount,
        this.isLike});

  Comments.fromJson(Map<String, dynamic> json) {
    userId =
    json['user_id'] != null ? new UserId.fromJson(json['user_id']) : null;
    commentText = json['comment_text'];
    sId = json['_id'];
    timestamp = json['timestamp'];
    if (json['reported_users'] != null) {
      reportedUsers = <Null>[];
      json['reported_users'].forEach((v) {
        reportedUsers!.add(v);
      });
    }
    totalLikeCount = json['total_like_count'];
    isLike = json['is_like'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.userId != null) {
      data['user_id'] = this.userId!.toJson();
    }
    data['comment_text'] = this.commentText;
    data['_id'] = this.sId;
    data['timestamp'] = this.timestamp;
    if (this.reportedUsers != null) {
      data['reported_users'] =
          this.reportedUsers!.map((v) => v).toList();
    }
    data['total_like_count'] = this.totalLikeCount;
    data['is_like'] = this.isLike;
    return data;
  }
}

class UserId {
  String? sId;
  String? firstName;
  String? lastName;
  String? email;
  String? countryCode;
  String? phone;
  String? password;
  bool? isVerifiedUser;
  String? profileUrl;
  bool? isActive;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? countryDescription;
  List<String>? deviceToken;

  UserId(
      {this.sId,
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
        this.iV,
        this.countryDescription,
        this.deviceToken});

  UserId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    countryCode = json['country_code'];
    phone = json['phone'];
    password = json['password'];
    isVerifiedUser = json['is_verified_user'];
    profileUrl = json['profile_url'];
    isActive = json['is_active'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    countryDescription = json['country_description'];
    deviceToken = json['device_token'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['email'] = this.email;
    data['country_code'] = this.countryCode;
    data['phone'] = this.phone;
    data['password'] = this.password;
    data['is_verified_user'] = this.isVerifiedUser;
    data['profile_url'] = this.profileUrl;
    data['is_active'] = this.isActive;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    data['country_description'] = this.countryDescription;
    data['device_token'] = this.deviceToken;
    return data;
  }
}
