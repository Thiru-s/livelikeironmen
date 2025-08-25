// To parse this JSON data, do
//
//     final hitLikeResponse = hitLikeResponseFromJson(jsonString);

import 'dart:convert';

HitLikeResponse hitLikeResponseFromJson(String str) => HitLikeResponse.fromJson(json.decode(str));

String hitLikeResponseToJson(HitLikeResponse data) => json.encode(data.toJson());

class HitLikeResponse {
  bool? success;
  String? message;

  HitLikeResponse({
    this.success,
    this.message,
  });

  factory HitLikeResponse.fromJson(Map<String, dynamic> json) => HitLikeResponse(
    success: json["success"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
  };
}
