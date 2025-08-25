// To parse this JSON data, do
//
//     final getHomeScreenBannerResponse = getHomeScreenBannerResponseFromJson(jsonString);

import 'dart:convert';

GetHomeScreenBannerResponse getHomeScreenBannerResponseFromJson(String str) => GetHomeScreenBannerResponse.fromJson(json.decode(str));

String getHomeScreenBannerResponseToJson(GetHomeScreenBannerResponse data) => json.encode(data.toJson());

class GetHomeScreenBannerResponse {
  final bool? success;
  final String? message;
  final Data? data;

  GetHomeScreenBannerResponse({
    this.success,
    this.message,
    this.data,
  });

  GetHomeScreenBannerResponse.fromJson(Map<String, dynamic> json)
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
  final String? type;
  final String? bannerUrl;
  final bool? isActive;
  final String? createdAt;
  final String? updatedAt;
  final int? v;
  final List<Banners>? banners;

  Data({
    this.id,
    this.type,
    this.bannerUrl,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.banners,
  });

  Data.fromJson(Map<String, dynamic> json)
      : id = json['_id'] as String?,
        type = json['type'] as String?,
        bannerUrl = json['banner_url'] as String?,
        isActive = json['is_active'] as bool?,
        createdAt = json['createdAt'] as String?,
        updatedAt = json['updatedAt'] as String?,
        v = json['__v'] as int?,
        banners = (json['banners'] as List?)?.map((dynamic e) => Banners.fromJson(e as Map<String,dynamic>)).toList();

  Map<String, dynamic> toJson() => {
    '_id' : id,
    'type' : type,
    'banner_url' : bannerUrl,
    'is_active' : isActive,
    'createdAt' : createdAt,
    'updatedAt' : updatedAt,
    '__v' : v,
    'banners' : banners?.map((e) => e.toJson()).toList()
  };
}

class Banners {
  final String? id;
  final String? type;
  final String? bannerUrl;
  final bool? isActive;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  Banners({
    this.id,
    this.type,
    this.bannerUrl,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  Banners.fromJson(Map<String, dynamic> json)
      : id = json['_id'] as String?,
        type = json['type'] as String?,
        bannerUrl = json['banner_url'] as String?,
        isActive = json['is_active'] as bool?,
        createdAt = json['createdAt'] as String?,
        updatedAt = json['updatedAt'] as String?,
        v = json['__v'] as int?;

  Map<String, dynamic> toJson() => {
    '_id' : id,
    'type' : type,
    'banner_url' : bannerUrl,
    'is_active' : isActive,
    'createdAt' : createdAt,
    'updatedAt' : updatedAt,
    '__v' : v
  };
}
