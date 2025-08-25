// To parse this JSON data, do
//
//     final addDevotionalContentData = addDevotionalContentDataFromJson(jsonString);

import 'dart:convert';
import 'dart:io';

AddDevotionalContentData addDevotionalContentDataFromJson(String str) => AddDevotionalContentData.fromJson(json.decode(str));

String addDevotionalContentDataToJson(AddDevotionalContentData data) => json.encode(data.toJson());

class AddDevotionalContentData {
  String? title;
  String? description;
  String? sculpture;
  String? author;
  String? url;
  File? imageFile;


  AddDevotionalContentData({
    this.title,
    this.description,
    this.author,
    this.sculpture,
    this.url,
  });

  factory AddDevotionalContentData.fromJson(Map<String, dynamic> json) => AddDevotionalContentData(
    title: json["title"],
    description: json["description"],
    author: json["author"],
    sculpture: json["sculpture"],
    url: json["url"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "description": description,
    "author": author,
    "sculpture": sculpture,
    "url": url,
  };
}
