// class GetAllPrayerResponse {
//   final bool? success;
//   final String? message;
//   final List<Data>? data;
//
//   GetAllPrayerResponse({
//     this.success,
//     this.message,
//     this.data,
//   });
//
//   GetAllPrayerResponse.fromJson(Map<String, dynamic> json)
//       : success = json['success'] as bool?,
//         message = json['message'] as String?,
//         data = (json['data'] as List?)?.map((dynamic e) => Data.fromJson(e as Map<String,dynamic>)).toList();
//
//   Map<String, dynamic> toJson() => {
//     'success' : success,
//     'message' : message,
//     'data' : data?.map((e) => e.toJson()).toList()
//   };
// }
//
// class Data {
//   final bool? isAnonmyous;
//   final String? id;
//   final String? title;
//   final String? description;
//   final PostedBy? postedBy;
//   final List<PrayerAction>? prayerAction;
//   final List<dynamic>? reportedUsers;
//   final String? createdAt;
//   final String? updatedAt;
//   final int? v;
//   final int? prayerCount;
//   final bool? isPrayed;
//   final bool? isReported;
//   final String? timeStamp;
//
//   Data({
//     this.isAnonmyous,
//     this.id,
//     this.title,
//     this.description,
//     this.postedBy,
//     this.prayerAction,
//     this.reportedUsers,
//     this.createdAt,
//     this.updatedAt,
//     this.v,
//     this.prayerCount,
//     this.isPrayed,
//     this.isReported,
//     this.timeStamp,
//   });
//
//   Data.fromJson(Map<String, dynamic> json):
//         isAnonmyous = json['is_anonmyous'] as bool?,
//         id = json['_id'] as String?,
//         title = json['title'] as String?,
//         description = json['description'] as String?,
//         postedBy = (json['posted_by'] as Map<String,dynamic>?) != null ? PostedBy.fromJson(json['posted_by'] as Map<String,dynamic>) : null,
//         prayerAction = (json['prayer_action'] as List?)?.map((dynamic e) => PrayerAction.fromJson(e as Map<String,dynamic>)).toList(),
//         reportedUsers = json['reported_users'] as List?,
//         createdAt = json['createdAt'] as String?,
//         updatedAt = json['updatedAt'] as String?,
//         v = json['__v'] as int?,
//         prayerCount = json['prayer_count'] as int?,
//         isPrayed = json['is_prayed'] as bool?,
//         isReported = json['is_reported'] as bool?,
//         timeStamp = json['timeStamp'] as String?;
//
//   Map<String, dynamic> toJson() => {
//     '_id' : id,
//     'title' : title,
//     'description' : description,
//     'posted_by' : postedBy?.toJson(),
//     'prayer_action' : prayerAction?.map((e) => e.toJson()).toList(),
//     'reported_users' : reportedUsers,
//     'createdAt' : createdAt,
//     'updatedAt' : updatedAt,
//     '__v' : v,
//     'prayer_count' : prayerCount,
//     'is_prayed' : isPrayed,
//     'is_reported' : isReported,
//     'timeStamp' : timeStamp
//   };
// }
//
// class PostedBy {
//   final String? id;
//   final String? firstName;
//   final String? lastName;
//   final String? email;
//   final String? countryCode;
//   final String? phone;
//   final String? password;
//   final bool? isVerifiedUser;
//   final dynamic profileUrl;
//   final bool? isActive;
//   final String? createdAt;
//   final String? updatedAt;
//   final int? v;
//
//   PostedBy({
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
//   PostedBy.fromJson(Map<String, dynamic> json)
//       : id = json['_id'] as String?,
//         firstName = json['first_name'] as String?,
//         lastName = json['last_name'] as String?,
//         email = json['email'] as String?,
//         countryCode = json['country_code'] as String?,
//         phone = json['phone'] as String?,
//         password = json['password'] as String?,
//         isVerifiedUser = json['is_verified_user'] as bool?,
//         profileUrl = json['profile_url'],
//         isActive = json['is_active'] as bool?,
//         createdAt = json['createdAt'] as String?,
//         updatedAt = json['updatedAt'] as String?,
//         v = json['__v'] as int?;
//
//   Map<String, dynamic> toJson() => {
//     '_id' : id,
//     'first_name' : firstName,
//     'last_name' : lastName,
//     'email' : email,
//     'country_code' : countryCode,
//     'phone' : phone,
//     'password' : password,
//     'is_verified_user' : isVerifiedUser,
//     'profile_url' : profileUrl,
//     'is_active' : isActive,
//     'createdAt' : createdAt,
//     'updatedAt' : updatedAt,
//     '__v' : v
//   };
// }
//
// class PrayerAction {
//   final String? userId;
//   final String? isPrayed;
//   final String? id;
//   final String? prayedAt;
//
//   PrayerAction({
//     this.userId,
//     this.isPrayed,
//     this.id,
//     this.prayedAt,
//   });
//
//   PrayerAction.fromJson(Map<String, dynamic> json)
//       : userId = json['user_id'] as String?,
//         isPrayed = json['is_prayed'] as String?,
//         id = json['_id'] as String?,
//         prayedAt = json['prayed_at'] as String?;
//
//   Map<String, dynamic> toJson() => {
//     'user_id' : userId,
//     'is_prayed' : isPrayed,
//     '_id' : id,
//     'prayed_at' : prayedAt
//   };
// }