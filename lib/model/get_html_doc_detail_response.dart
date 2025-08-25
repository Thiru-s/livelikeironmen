// To parse this JSON data, do
//
//     final getHtmlDocDetailResponse = getHtmlDocDetailResponseFromJson(jsonString);

import 'dart:convert';

GetHtmlDocDetailResponse getHtmlDocDetailResponseFromJson(String str) => GetHtmlDocDetailResponse.fromJson(json.decode(str));

String getHtmlDocDetailResponseToJson(GetHtmlDocDetailResponse data) => json.encode(data.toJson());

class GetHtmlDocDetailResponse {
  bool? success;
  String? message;
  Data? data;

  GetHtmlDocDetailResponse({
    this.success,
    this.message,
    this.data,
  });

  factory GetHtmlDocDetailResponse.fromJson(Map<String, dynamic> json) => GetHtmlDocDetailResponse(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
  };
}

class Data {
  String? id;
  String? title;
  String? categoryThumbnail;
  List<HtmlDocumentDetail>? htmlDocumentDetails;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.id,
    this.title,
    this.categoryThumbnail,
    this.htmlDocumentDetails,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["_id"],
    title: json["title"],
    categoryThumbnail: json["category_thumbnail"],
    htmlDocumentDetails: json["html_document_details"] == null ? [] : List<HtmlDocumentDetail>.from(json["html_document_details"]!.map((x) => HtmlDocumentDetail.fromJson(x))),
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "category_thumbnail": categoryThumbnail,
    "html_document_details": htmlDocumentDetails == null ? [] : List<dynamic>.from(htmlDocumentDetails!.map((x) => x.toJson())),
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}

class HtmlDocumentDetail {
  String? id;
  String? subCategoryTitle;
  String? credits;
  String? url;
  String? thumbnailUrl;

  HtmlDocumentDetail({
    this.id,
    this.subCategoryTitle,
    this.credits,
    this.url,
    this.thumbnailUrl,
  });

  factory HtmlDocumentDetail.fromJson(Map<String, dynamic> json) => HtmlDocumentDetail(
    id: json["_id"],
    subCategoryTitle: json["sub_category_title"],
    credits: json["credits"],
    url: json["url"],
    thumbnailUrl: json["thumbnail_url"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "sub_category_title": subCategoryTitle,
    "credits": credits,
    "url": url,
    "thumbnail_url": thumbnailUrl,
  };
}
