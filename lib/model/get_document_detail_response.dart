// To parse this JSON data, do
//
//     final getDocumentDetailResponse = getDocumentDetailResponseFromJson(jsonString);

import 'dart:convert';

GetDocumentDetailResponse getDocumentDetailResponseFromJson(String str) => GetDocumentDetailResponse.fromJson(json.decode(str));

String getDocumentDetailResponseToJson(GetDocumentDetailResponse data) => json.encode(data.toJson());

class GetDocumentDetailResponse {
  bool? success;
  String? message;
  Data? data;

  GetDocumentDetailResponse({
    this.success,
    this.message,
    this.data,
  });

  factory GetDocumentDetailResponse.fromJson(Map<String, dynamic> json) => GetDocumentDetailResponse(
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
  List<DocumentDetail>? documentDetails;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.id,
    this.title,
    this.documentDetails,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["_id"],
    title: json["title"],
    documentDetails: json["document_details"] == null ? [] : List<DocumentDetail>.from(json["document_details"]!.map((x) => DocumentDetail.fromJson(x))),
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "document_details": documentDetails == null ? [] : List<dynamic>.from(documentDetails!.map((x) => x.toJson())),
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}

class DocumentDetail {
  String? subTitle;
  String? thumbnailUrl;
  String? documentUrl;
  String? credits;
  String? id;

  DocumentDetail({
    this.subTitle,
    this.thumbnailUrl,
    this.documentUrl,
    this.credits,
    this.id,
  });

  factory DocumentDetail.fromJson(Map<String, dynamic> json) => DocumentDetail(
    subTitle: json["sub_category_title"],
    thumbnailUrl: json["thumbnail_url"],
    documentUrl: json["document_url"],
    credits: json["credits"],
    id: json["_id"],
  );

  Map<String, dynamic> toJson() => {
    "sub_title": subTitle,
    "document_url": documentUrl,
    "credits": credits,
    "_id": id,
  };
}
