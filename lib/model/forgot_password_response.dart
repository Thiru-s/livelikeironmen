class ForgotPasswordResponse {
  final bool? success;
  final String? message;
  final Data? data;

  ForgotPasswordResponse({
    this.success,
    this.message,
    this.data,
  });

  ForgotPasswordResponse.fromJson(Map<String, dynamic> json)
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
  final String? token;

  Data({
    this.token,
  });

  Data.fromJson(Map<String, dynamic> json)
      : token = json['token'] as String?;

  Map<String, dynamic> toJson() => {
    'token' : token
  };
}