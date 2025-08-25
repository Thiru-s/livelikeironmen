// To parse this JSON data, do
//
//     final getSupportUrlResponse = getSupportUrlResponseFromJson(jsonString);

import 'dart:convert';

GetSupportUrlResponse getSupportUrlResponseFromJson(String str) => GetSupportUrlResponse.fromJson(json.decode(str));

String getSupportUrlResponseToJson(GetSupportUrlResponse data) => json.encode(data.toJson());

class GetSupportUrlResponse {
  bool? success;
  String? message;
  List<Datum>? data;

  GetSupportUrlResponse({
    this.success,
    this.message,
    this.data,
  });

  factory GetSupportUrlResponse.fromJson(Map<String, dynamic> json) => GetSupportUrlResponse(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  String? id;
  String? storeUrl;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Datum({
    this.id,
    this.storeUrl,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["_id"],
    storeUrl: json["store_url"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "store_url": storeUrl,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}