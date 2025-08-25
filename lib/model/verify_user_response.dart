class VerifyUserResponse {
  final bool? success;
  final String? message;
  final Data? data;

  VerifyUserResponse({
    this.success,
    this.message,
    this.data,
  });

  VerifyUserResponse.fromJson(Map<String, dynamic> json)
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
  final String? email;
  final String? firstName;
  final String? lastName;
  final String? countryCode;
  final String? phone;
  final String? token;
  final bool? isVerifiedUser;
  final String? storeUrl;

  Data({
    this.id,
    this.email,
    this.firstName,
    this.lastName,
    this.countryCode,
    this.phone,
    this.token,
    this.isVerifiedUser,
    this.storeUrl,
  });

  Data.fromJson(Map<String, dynamic> json)
      : email = json['email'] as String?,
        id = json['_id'] as String?,
        firstName = json['first_name'] as String?,
        lastName = json['last_name'] as String?,
        countryCode = json['country_code'] as String?,
        phone = json['phone'] as String?,
        token = json['token'] as String?,
        isVerifiedUser = json['is_verified_user'] as bool?,
        storeUrl = json['store_url'] as String?;

  Map<String, dynamic> toJson() => {
    'email' : email,
    'first_name' : firstName,
    'last_name' : lastName,
    'country_code' : countryCode,
    'phone' : phone,
    'token' : token,
    'is_verified_user' : isVerifiedUser
  };
}