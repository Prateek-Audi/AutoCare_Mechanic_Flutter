class OtpModel {
  OtpModel({
    required this.statusCode,
    required this.data,
    required this.message,
    required this.success,
    required this.totalRecords,
    required this.recordsPerPage,
  });

  final int? statusCode;
  final Data? data;
  final String? message;
  final bool? success;
  final dynamic totalRecords;
  final dynamic recordsPerPage;

  factory OtpModel.fromJson(Map<String, dynamic> json){
    return OtpModel(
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
    required this.id,
    required this.otp,
    required this.client,
    required this.status,
    required this.v,
  });

  final String? id;
  final int? otp;
  final String? client;
  final int? status;
  final int? v;

  factory Data.fromJson(Map<String, dynamic> json){
    return Data(
      id: json["_id"],
      otp: json["otp"],
      client: json["client"],
      status: json["status"],
      v: json["__v"],
    );
  }

  Map<String, dynamic> toJson() => {
    "_id": id,
    "otp": otp,
    "client": client,
    "status": status,
    "__v": v,
  };

}
