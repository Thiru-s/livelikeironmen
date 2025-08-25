class SignInResponse {
  final bool? success;
  final Data? data;

  SignInResponse({
    this.success,
    this.data,
  });

  SignInResponse.fromJson(Map<String, dynamic> json)
      : success = json['success'] as bool?,
        data = (json['data'] as Map<String,dynamic>?) != null ? Data.fromJson(json['data'] as Map<String,dynamic>) : null;

  Map<String, dynamic> toJson() => {
    'success' : success,
    'data' : data?.toJson()
  };
}

class Data {
  final String? id;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? countryCode;
  final String? phone;
  final String? password;
  final bool? isVerifiedUser;
  final String? profileUrl;
  final int? v;
  final String? updatedAt;
  final String? token;

  Data({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.countryCode,
    this.phone,
    this.password,
    this.isVerifiedUser,
    this.profileUrl,
    this.v,
    this.updatedAt,
    this.token,
  });

  Data.fromJson(Map<String, dynamic> json)
      : id = json['_id'] as String?,
        firstName = json['first_name'] as String?,
        lastName = json['last_name'] as String?,
        email = json['email'] as String?,
        countryCode = json['country_code'] as String?,
        phone = json['phone'] as String?,
        password = json['password'] as String?,
        isVerifiedUser = json['is_verified_user'] as bool?,
        profileUrl = json['profile_url'] as String?,
        v = json['__v'] as int?,
        updatedAt = json['updatedAt'] as String?,
        token = json['token'] as String?;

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
    '__v' : v,
    'updatedAt' : updatedAt,
    'token' : token
  };
}