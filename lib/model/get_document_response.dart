// To parse this JSON data, do
//
//     final getDocumentResponse = getDocumentResponseFromJson(jsonString);

import 'dart:convert';

GetDocumentOrVideoResponse getDocumentResponseFromJson(String str) => GetDocumentOrVideoResponse.fromJson(json.decode(str));

String getDocumentResponseToJson(GetDocumentOrVideoResponse data) => json.encode(data.toJson());

class GetDocumentOrVideoResponse {
  bool? success;
  String? message;
  List<DocumentData>? data;

  GetDocumentOrVideoResponse({
    this.success,
    this.message,
    this.data,
  });

  factory GetDocumentOrVideoResponse.fromJson(Map<String, dynamic> json) => GetDocumentOrVideoResponse(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<DocumentData>.from(json["data"]!.map((x) => DocumentData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class DocumentData {
  String? id;
  String? title;
  String? categoryThumbnail;

  DocumentData({
    this.id,
    this.title,
    this.categoryThumbnail,
  });

  factory DocumentData.fromJson(Map<String, dynamic> json) => DocumentData(
    id: json["_id"],
    title: json["title"],
    categoryThumbnail: json["category_thumbnail"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
  };
}
