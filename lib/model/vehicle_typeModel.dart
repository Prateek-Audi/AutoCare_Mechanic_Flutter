class VehicleTypeModel {
  VehicleTypeModel({
    required this.statusCode,
    required this.data,
    required this.message,
    required this.success,
    required this.totalRecords,
    required this.recordsPerPage,
  });

  final int? statusCode;
  final List<TypeData> data;
  final String? message;
  final bool? success;
  final dynamic totalRecords;
  final dynamic recordsPerPage;

  factory VehicleTypeModel.fromJson(Map<String, dynamic> json){
    return VehicleTypeModel(
      statusCode: json["statusCode"],
      data: json["data"] == null ? [] : List<TypeData>.from(json["data"]!.map((x) => TypeData.fromJson(x))),
      message: json["message"],
      success: json["success"],
      totalRecords: json["totalRecords"],
      recordsPerPage: json["recordsPerPage"],
    );
  }

}

class TypeData {
  TypeData({
     this.id,
     this.name,
     this.image,
     this.status,
     this.isDeleted,
     this.createdAt,
  });

  final String? id;
  final String? name;
  final String? image;
  final int? status;
  final bool? isDeleted;
  final DateTime? createdAt;

  factory TypeData.fromJson(Map<String, dynamic> json){
    return TypeData(
      id: json["_id"],
      name: json["name"],
      image: json["image"],
      status: json["status"],
      isDeleted: json["isDeleted"],
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
    );
  }

}
