class ContentModel {
  ContentModel({
     this.statusCode,
    this.data,
    this.message,
    this.success,
    this.totalRecords,
    this.recordsPerPage,
  });

  final int? statusCode;
  final Data? data;
  final String? message;
  final bool? success;
  final dynamic totalRecords;
  final dynamic recordsPerPage;

  factory ContentModel.fromJson(Map<String, dynamic> json){
    return ContentModel(
      statusCode: json["statusCode"],
      data: json["data"] == null ? null : Data.fromJson(json["data"]),
      message: json["message"],
      success: json["success"],
      totalRecords: json["totalRecords"],
      recordsPerPage: json["recordsPerPage"],
    );
  }

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "data": data?.toJson(),
    "message": message,
    "success": success,
    "totalRecords": totalRecords,
    "recordsPerPage": recordsPerPage,
  };

}

class Data {
  Data({
    this.id,
    this.title,
    this.description,
    this.type,
    this.timeStamps,
    this.status,
    this.v,
  });

  final String? id;
  final String? title;
  final String? description;
  final String? type;
  final int? timeStamps;
  final int? status;
  final int? v;

  factory Data.fromJson(Map<String, dynamic> json){
    return Data(
      id: json["_id"],
      title: json["title"],
      description: json["description"],
      type: json["type"],
      timeStamps: json["timeStamps"],
      status: json["status"],
      v: json["__v"],
    );
  }

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "type": type,
    "timeStamps": timeStamps,
    "status": status,
    "__v": v,
  };

}
