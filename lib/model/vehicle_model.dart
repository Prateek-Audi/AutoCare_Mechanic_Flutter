class VehicleModel {
  VehicleModel({
    required this.statusCode,
    required this.data,
    required this.message,
    required this.success,
    required this.totalRecords,
    required this.recordsPerPage,
  });

  final int? statusCode;
  final List<VehicleData> data;
  final String? message;
  final bool? success;
  final int? totalRecords;
  final dynamic recordsPerPage;

  factory VehicleModel.fromJson(Map<String, dynamic> json){
    return VehicleModel(
      statusCode: json["statusCode"],
      data: json["data"] == null ? [] : List<VehicleData>.from(json["data"]!.map((x) => VehicleData.fromJson(x))),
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

class VehicleData {
  VehicleData({
    this.id,
    this.firstName,
    this.mobileNo,
  });

  final String? id;
  final String? firstName;
  final String? mobileNo;

  factory VehicleData.fromJson(Map<String, dynamic> json){
    return VehicleData(
      id: json["_id"],
      firstName: json["firstName"],
      mobileNo: json["mobileNo"],
    );
  }

  Map<String, dynamic> toJson() => {
    "_id": id,
    "firstName": firstName,
    "mobileNo": mobileNo,
  };

}
