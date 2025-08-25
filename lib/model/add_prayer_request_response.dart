class AddPrayerRequestResponse {
  final bool? success;
  final String? message;
  final Data? data;

  AddPrayerRequestResponse({
    this.success,
    this.message,
    this.data,
  });

  AddPrayerRequestResponse.fromJson(Map<String, dynamic> json)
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
  final num? id;

  Data({
  this.id
});

Data.fromJson(Map<String, dynamic> json)
    :  id = json['id'] as num?;

Map<String, dynamic> toJson() => {
  'id' : id,
};
}