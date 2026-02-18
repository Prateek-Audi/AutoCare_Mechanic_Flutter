class SubmitServiceModel {
  SubmitServiceModel({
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

  factory SubmitServiceModel.fromJson(Map<String, dynamic> json){
    return SubmitServiceModel(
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
    required this.firstName,
    required this.mobileNo,
    required this.status,
    required this.completeStep,
    required this.email,
    required this.lastName,
    required this.vendorServices,
    required this.transportType,
  });

  final String? id;
  final String? firstName;
  final String? mobileNo;
  final int? status;
  final int? completeStep;
  final String? email;
  final String? lastName;
  final List<VendorService> vendorServices;
  final List<String> transportType;

  factory Data.fromJson(Map<String, dynamic> json){
    return Data(
      id: json["_id"],
      firstName: json["firstName"],
      mobileNo: json["mobileNo"],
      status: json["status"],
      completeStep: json["complete_step"],
      email: json["email"],
      lastName: json["lastName"],
      vendorServices: json["vendorServices"] == null ? [] : List<VendorService>.from(json["vendorServices"]!.map((x) => VendorService.fromJson(x))),
      transportType: json["transportType"] == null ? [] : List<String>.from(json["transportType"]!.map((x) => x)),
    );
  }

  Map<String, dynamic> toJson() => {
    "_id": id,
    "firstName": firstName,
    "mobileNo": mobileNo,
    "status": status,
    "complete_step": completeStep,
    "email": email,
    "lastName": lastName,
    "vendorServices": vendorServices.map((x) => x?.toJson()).toList(),
    "transportType": transportType.map((x) => x).toList(),
  };

}

class VendorService {
  VendorService({
    required this.id,
    required this.name,
    required this.title,
    required this.image,
  });

  final String? id;
  final String? name;
  final String? title;
  final String? image;

  factory VendorService.fromJson(Map<String, dynamic> json){
    return VendorService(
      id: json["_id"],
      name: json["name"],
      title: json["title"],
      image: json["image"],
    );
  }

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "title": title,
    "image": image,
  };

}
