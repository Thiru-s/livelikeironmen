import 'dart:convert';

GetAllCommentsResponse getAllComentsResponseFromJson(String str) => GetAllCommentsResponse.fromJson(json.decode(str));

String getAllComentsResponseToJson(GetAllCommentsResponse data) => json.encode(data.toJson());

// class GetAllCommentsResponse {
//   bool? success;
//   String? message;
//   List<Datum>? data;
//
//   GetAllCommentsResponse({
//     this.success,
//     this.message,
//     this.data,
//   });
//
//   factory GetAllCommentsResponse.fromJson(Map<String, dynamic> json) => GetAllCommentsResponse(
//     success: json["success"],
//     message: json["message"],
//     data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "success": success,
//     "message": message,
//     "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
//   };
// }
//
// class Datum {
//   String? id;
//   List<CommentData>? comments;
//
//   Datum({
//     this.id,
//     this.comments,
//   });
//
//   factory Datum.fromJson(Map<String, dynamic> json) => Datum(
//     id: json["_id"],
//     comments: json["comments"] == null ? [] : List<CommentData>.from(json["comments"]!.map((x) => CommentData.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "_id": id,
//     "comments": comments == null ? [] : List<dynamic>.from(comments!.map((x) => x.toJson())),
//   };
// }
//
// class CommentData {
//   UserId? userId;
//   String? commentText;
//   String? id;
//   DateTime? timestamp;
//
//   CommentData({
//     this.userId,
//     this.commentText,
//     this.id,
//     this.timestamp,
//   });
//
//   factory CommentData.fromJson(Map<String, dynamic> json) => CommentData(
//     userId: json["user_id"] == null ? null : UserId.fromJson(json["user_id"]),
//     commentText: json["comment_text"],
//     id: json["_id"],
//     timestamp: json["timestamp"] == null ? null : DateTime.parse(json["timestamp"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "user_id": userId?.toJson(),
//     "comment_text": commentText,
//     "_id": id,
//     "timestamp": timestamp?.toIso8601String(),
//   };
// }
//
// class UserId {
//   String? id;
//   String? firstName;
//   String? lastName;
//   String? email;
//   String? countryCode;
//   String? phone;
//   String? password;
//   bool? isVerifiedUser;
//   String? profileUrl;
//   bool? isActive;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   int? v;
//
//   UserId({
//     this.id,
//     this.firstName,
//     this.lastName,
//     this.email,
//     this.countryCode,
//     this.phone,
//     this.password,
//     this.isVerifiedUser,
//     this.profileUrl,
//     this.isActive,
//     this.createdAt,
//     this.updatedAt,
//     this.v,
//   });
//
//   factory UserId.fromJson(Map<String, dynamic> json) => UserId(
//     id: json["_id"],
//     firstName: json["first_name"],
//     lastName: json["last_name"],
//     email: json["email"],
//     countryCode: json["country_code"],
//     phone: json["phone"],
//     password: json["password"],
//     isVerifiedUser: json["is_verified_user"],
//     profileUrl: json["profile_url"],
//     isActive: json["is_active"],
//     createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
//     updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
//     v: json["__v"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "_id": id,
//     "first_name": firstName,
//     "last_name": lastName,
//     "email": email,
//     "country_code": countryCode,
//     "phone": phone,
//     "password": password,
//     "is_verified_user": isVerifiedUser,
//     "profile_url": profileUrl,
//     "is_active": isActive,
//     "createdAt": createdAt?.toIso8601String(),
//     "updatedAt": updatedAt?.toIso8601String(),
//     "__v": v,
//   };
// }


class GetAllCommentsResponse {
  final bool? success;
  final String? message;
  final List<DataD>? data;

  GetAllCommentsResponse({
    this.success,
    this.message,
    this.data,
  });

  GetAllCommentsResponse.fromJson(Map<String, dynamic> json)
      : success = json['success'] as bool?,
        message = json['message'] as String?,
        data = (json['data'] as List?)?.map((dynamic e) => DataD.fromJson(e as Map<String,dynamic>)).toList();

  Map<String, dynamic> toJson() => {
    'success' : success,
    'message' : message,
    'data' : data?.map((e) => e.toJson()).toList()
  };
}

class DataD {
  final String? id;
  final List<CommentData>? comments;

  DataD({
    this.id,
    this.comments,
  });

  DataD.fromJson(Map<String, dynamic> json)
      : id = json['_id'] as String?,
        comments = (json['comments'] as List?)?.map((dynamic e) => CommentData.fromJson(e as Map<String,dynamic>)).toList();

  Map<String, dynamic> toJson() => {
    '_id' : id,
    'comments' : comments?.map((e) => e.toJson()).toList()
  };
}

class CommentData {
  final UserId? userId;
  final String? commentText;
  final String? id;
  final String? timestamp;
  final List<dynamic>? reportedUsers;
   int? totalLikeCount;
   bool? isLike;

  CommentData({
    this.userId,
    this.commentText,
    this.id,
    this.timestamp,
    this.reportedUsers,
    this.totalLikeCount,
    this.isLike,
  });

  CommentData.fromJson(Map<String, dynamic> json)
      : userId = (json['user_id'] as Map<String,dynamic>?) != null ? UserId.fromJson(json['user_id'] as Map<String,dynamic>) : null,
        commentText = json['comment_text'] as String?,
        id = json['_id'] as String?,
        timestamp = json['timestamp'] as String?,
        reportedUsers = json['reported_users'] as List?,
        totalLikeCount = json['total_like_count'] as int?,
        isLike = json['is_like'] as bool?;

  Map<String, dynamic> toJson() => {
    'user_id' : userId?.toJson(),
    'comment_text' : commentText,
    '_id' : id,
    'timestamp' : timestamp,
    'reported_users' : reportedUsers,
    'total_like_count' : totalLikeCount,
    'is_like' : isLike
  };
}

class UserId {
  final String? id;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? countryCode;
  final String? countryDescription;
  final String? phone;
  final String? password;
  final bool? isVerifiedUser;
  final String? profileUrl;
  final bool? isActive;
  final List<String>? deviceToken;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  UserId({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.countryCode,
    this.countryDescription,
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

  UserId.fromJson(Map<String, dynamic> json)
      : id = json['_id'] as String?,
        firstName = json['first_name'] as String?,
        lastName = json['last_name'] as String?,
        email = json['email'] as String?,
        countryCode = json['country_code'] as String?,
        countryDescription = json['country_description'] as String?,
        phone = json['phone'] as String?,
        password = json['password'] as String?,
        isVerifiedUser = json['is_verified_user'] as bool?,
        profileUrl = json['profile_url'] as String?,
        isActive = json['is_active'] as bool?,
        deviceToken = (json['device_token'] as List?)?.map((dynamic e) => e as String).toList(),
        createdAt = json['createdAt'] as String?,
        updatedAt = json['updatedAt'] as String?,
        v = json['__v'] as int?;

  Map<String, dynamic> toJson() => {
    '_id' : id,
    'first_name' : firstName,
    'last_name' : lastName,
    'email' : email,
    'country_code' : countryCode,
    'country_description' : countryDescription,
    'phone' : phone,
    'password' : password,
    'is_verified_user' : isVerifiedUser,
    'profile_url' : profileUrl,
    'is_active' : isActive,
    'device_token' : deviceToken,
    'createdAt' : createdAt,
    'updatedAt' : updatedAt,
    '__v' : v
  };
}