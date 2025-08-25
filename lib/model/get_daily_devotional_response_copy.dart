// class GetDailyDevotionalResponse {
//   final bool? success;
//   final String? message;
//   final List<DailyDevotionData>? data;
//
//   GetDailyDevotionalResponse({
//     this.success,
//     this.message,
//     this.data,
//   });
//
//   GetDailyDevotionalResponse.fromJson(Map<String, dynamic> json)
//       : success = json['success'] as bool?,
//         message = json['message'] as String?,
//         data = (json['data'] as List?)?.map((dynamic e) => DailyDevotionData.fromJson(e as Map<String,dynamic>)).toList();
//
//   Map<String, dynamic> toJson() => {
//     'success' : success,
//     'message' : message,
//     'data' : data?.map((e) => e.toJson()).toList()
//   };
// }
//
// class DailyDevotionData {
//   final String? id;
//   final String? title;
//   final String? description;
//   final String? url;
//   final String? bannerUrl;
//   final PostedData? postedBy;
//   final  DateTime? createdAt;
//   final  DateTime? updatedAt;
//   final int? v;
//   final int? commentCount;
//   final Actions? actions;
//   final bool? isBookmarked;
//   final ActionCount? actionCount;
//   String? sculpture;
//
//   DailyDevotionData({
//     this.id,
//     this.title,
//     this.description,
//     this.url,
//     this.bannerUrl,
//     this.postedBy,
//     this.createdAt,
//     this.updatedAt,
//     this.v,
//     this.commentCount,
//     this.actions,
//     this.isBookmarked,
//     this.actionCount,
//     this.sculpture,
//   });
//
//   DailyDevotionData.fromJson(Map<String, dynamic> json)
//       : id = json['_id'] as String?,
//         title = json['title'] as String?,
//         description = json['description'] as String?,
//         url = json['url'] as String?,
//         bannerUrl = json['banner_url'] as String?,
//         postedBy = json['posted_by'] == null?null: PostedData.fromJson(json['posted_by']),
//         createdAt = json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
//         updatedAt = json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
//         v = json['__v'] as int?,
//         commentCount = json['comment_count'] as int?,
//         actions = (json['actions'] as Map<String,dynamic>?) != null ? Actions.fromJson(json['actions'] as Map<String,dynamic>) : null,
//         isBookmarked = json['isBookmarked'] as bool?,
//         actionCount = (json['actionCount'] as Map<String,dynamic>?) != null ? ActionCount.fromJson(json['actionCount'] as Map<String,dynamic>) : null,
//         sculpture = json["sculpture"]??"";
//
//   Map<String, dynamic> toJson() => {
//     '_id' : id,
//     'title' : title,
//     'description' : description,
//     'url' : url,
//     'banner_url' : bannerUrl,
//     'posted_by' : postedBy,
//     'createdAt' : createdAt,
//     'updatedAt' : updatedAt,
//     '__v' : v,
//     'comment_count' : commentCount,
//     'actions' : actions?.toJson(),
//     'isBookmarked' : isBookmarked,
//     'actionCount' : actionCount?.toJson(),
//     "sculpture": sculpture,
//   };
// }
//
// class Actions {
//   final String? userId;
//   final String? reactionType;
//   final bool? isLiked;
//   final bool? isLoved;
//   final bool? isWow;
//   final bool? isHaha;
//   final bool? isSad;
//   final bool? isPray;
//   final String? id;
//   final String? timestamp;
//
//   Actions({
//     this.userId,
//     this.reactionType,
//     this.isLiked,
//     this.isLoved,
//     this.isWow,
//     this.isHaha,
//     this.isSad,
//     this.isPray,
//     this.id,
//     this.timestamp,
//   });
//
//   Actions.fromJson(Map<String, dynamic> json)
//       : userId = json['user_id'] as String?,
//         reactionType = json['reaction_type'] as String?,
//         isLiked = json['is_liked'] as bool?,
//         isLoved = json['is_loved'] as bool?,
//         isWow = json['is_wow'] as bool?,
//         isHaha = json['is_haha'] as bool?,
//         isSad = json['is_sad'] as bool?,
//         isPray = json['is_pray'] as bool?,
//         id = json['_id'] as String?,
//         timestamp = json['timestamp'] as String?;
//
//   Map<String, dynamic> toJson() => {
//     'user_id' : userId,
//     'reaction_type' : reactionType,
//     'is_liked' : isLiked,
//     'is_loved' : isLoved,
//     'is_wow' : isWow,
//     'is_haha' : isHaha,
//     'is_sad' : isSad,
//     'is_pray' : isPray,
//     '_id' : id,
//     'timestamp' : timestamp
//   };
// }
//
// class ActionCount {
//   final int? likesCount;
//   final int? loveCount;
//   final int? wowCount;
//   final int? prayCount;
//   final int? sadCount;
//   final int? hahaCount;
//
//   ActionCount({
//     this.likesCount,
//     this.loveCount,
//     this.wowCount,
//     this.prayCount,
//     this.sadCount,
//     this.hahaCount,
//   });
//
//   ActionCount.fromJson(Map<String, dynamic> json)
//       : likesCount = json['likes_count'] as int?,
//         loveCount = json['love_count'] as int?,
//         wowCount = json['wow_count'] as int?,
//         prayCount = json['pray_count'] as int?,
//         sadCount = json['sad_count'] as int?,
//         hahaCount = json['haha_count'] as int?;
//
//   Map<String, dynamic> toJson() => {
//     'likes_count' : likesCount,
//     'love_count' : loveCount,
//     'wow_count' : wowCount,
//     'pray_count' : prayCount,
//     'sad_count' : sadCount,
//     'haha_count' : hahaCount
//   };
// }
//
// class PostedData {
//   String? id;
//   String? firstName;
//   String? lastName;
//   String? email;
//   String? countryCode;
//   String? phone;
//   String? password;
//   bool? isVerifiedUser;
//   dynamic profileUrl;
//   bool? isActive;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   int? v;
//
//   PostedData({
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
//   factory PostedData.fromJson(Map<String, dynamic> json) => PostedData(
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
