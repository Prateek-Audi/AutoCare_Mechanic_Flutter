class ServiceModel {
  ServiceModel({
    required this.statusCode,
    required this.data,
    required this.message,
    required this.success,
    required this.totalRecords,
    required this.recordsPerPage,
  });

  final int? statusCode;
  final List<ServiceData> data;
  final String? message;
  final bool? success;
  final int? totalRecords;
  final dynamic recordsPerPage;

  factory ServiceModel.fromJson(Map<String, dynamic> json){
    return ServiceModel(
      statusCode: json["statusCode"],
      data: json["data"] == null ? [] : List<ServiceData>.from(json["data"]!.map((x) => ServiceData.fromJson(x))),
      message: json["message"],
      success: json["success"],
      totalRecords: json["totalRecords"],
      recordsPerPage: json["recordsPerPage"],
    );
  }

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "data": data.map((x) => x?.toJson()).toList(),
    "message": message,
    "success": success,
    "totalRecords": totalRecords,
    "recordsPerPage": recordsPerPage,
  };

}

class ServiceData {
  ServiceData({
    required this.id,
    required this.name,
    required this.title,
    required this.image,
    required this.price,
  });

  final String? id;
  final String? name;
  final String? title;
  final String? image;
  final dynamic? price;

  factory ServiceData.fromJson(Map<String, dynamic> json){
    return ServiceData(
      id: json["_id"],
      name: json["name"],
      title: json["title"],
      image: json["image"],
      price: json["price"],
    );
  }

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "title": title,
    "image": image,
    "price": price,
  };

}
