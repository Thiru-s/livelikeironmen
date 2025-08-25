class GetProfileResponse {
  final bool? success;
  final String? message;
  final Data? data;

  GetProfileResponse({
    this.success,
    this.message,
    this.data,
  });

  GetProfileResponse.fromJson(Map<String, dynamic> json)
      : success = json['success'] as bool?,
        message = json['message'] as String?,
        data = (json['data'] as Map<String,dynamic>?) != null ? Data.fromJson(json['data'] as Map<String,dynamic>) : null;

  Map<String, dynamic> toJson() => {
    'success' : success,
    'message' : message,
    'data' : data?.toJson()
  };
}

class Data {
  final String? id;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? countryCode;
  final String? countryDescription;
  final String? phone;
  final String? password;
  final bool? isVerifiedUser;
  final dynamic profileUrl;
  final bool? isActive;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  Data({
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
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  Data.fromJson(Map<String, dynamic> json)
      : id = json['_id'] as String?,
        firstName = json['first_name'] as String?,
        lastName = json['last_name'] as String?,
        email = json['email'] as String?,
        countryCode = json['country_code'] as String?,
        countryDescription = json['country_description'] as String?,
        phone = json['phone'] as String?,
        password = json['password'] as String?,
        isVerifiedUser = json['is_verified_user'] as bool?,
        profileUrl = json['profile_url'],
        isActive = json['is_active'] as bool?,
        createdAt = json['createdAt'] as String?,
        updatedAt = json['updatedAt'] as String?,
        v = json['__v'] as int?;

  Map<String, dynamic> toJson() => {
    '_id' : id,
    'first_name' : firstName,
    'last_name' : lastName,
    'email' : email,
    'country_code' : countryCode,
    'phone' : phone,
    'password' : password,
    'is_verified_user' : isVerifiedUser,
    'profile_url' : profileUrl,
    'is_active' : isActive,
    'createdAt' : createdAt,
    'updatedAt' : updatedAt,
    '__v' : v
  };
}