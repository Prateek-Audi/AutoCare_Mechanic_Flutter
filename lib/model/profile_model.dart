class ProfileModel {
  ProfileModel({
    required this.statusCode,
    required this.data,
    required this.message,
    required this.success,
    required this.totalRecords,
    required this.recordsPerPage,
  });

  final int? statusCode;
  final ProfileData? data;
  final String? message;
  final bool? success;
  final dynamic totalRecords;
  final dynamic recordsPerPage;

  factory ProfileModel.fromJson(Map<String, dynamic> json){
    return ProfileModel(
      statusCode: json["statusCode"],
      data: json["data"] == null ? null : ProfileData.fromJson(json["data"]),
      message: json["message"],
      success: json["success"],
      totalRecords: json["totalRecords"],
      recordsPerPage: json["recordsPerPage"],
    );
  }

}

class ProfileData {
  ProfileData({
     this.sendRequestApproval,
     this.id,
     this.firstName,
     this.mobileNo,
     this.vendorServices,
     this.completeStep,
     this.gallery,
     this.address,
     this.city,
     this.email,
    this.pinCode,
    this.dob,
     this.lastName,
     this.state,
     this.shopAddress,
     this.shopName,
     this.image,
  });

  final SendRequestApproval? sendRequestApproval;
  final String? id;
  final String? firstName;
  final String? mobileNo;
  final List<VendorService>? vendorServices;
  final int? completeStep;
  final List<String>? gallery;
  final String? address;
  final String? city;
  final String? email;
  final String? dob;
  final String? pinCode;
  final String? lastName;
  final String? state;
  final String? shopAddress;
  final String? shopName;
  final String? image;

  factory ProfileData.fromJson(Map<String, dynamic> json){
    return ProfileData(
      sendRequestApproval: json["sendRequestApproval"] == null ? null : SendRequestApproval.fromJson(json["sendRequestApproval"]),
      id: json["_id"],
      firstName: json["firstName"],
      mobileNo: json["mobileNo"],
      vendorServices: json["vendorServices"] == null ? [] : List<VendorService>.from(json["vendorServices"]!.map((x) => VendorService.fromJson(x))),
      completeStep: json["complete_step"],
      gallery: json["gallery"] == null ? [] : List<String>.from(json["gallery"]!.map((x) => x)),
      address: json["address"],
      city: json["city"],
      email: json["email"],
      lastName: json["lastName"],
      state: json["state"],
      shopAddress: json["shopAddress"],
      pinCode: json["pinCode"],
      dob: json["dob"],
      shopName: json["shopName"],
      image: json["image"],
    );
  }

}

class SendRequestApproval {
  SendRequestApproval({
     this.notes,
    required this.isSent,
    required this.approvalStatus,
    required this.requestDate,
  });

  final dynamic notes;
  final bool? isSent;
  final String? approvalStatus;
  final String? requestDate;

  factory SendRequestApproval.fromJson(Map<String, dynamic> json){
    return SendRequestApproval(
      notes: json["notes"],
      isSent: json["isSent"],
      approvalStatus: json["approvalStatus"],
      requestDate: json["requestDate"],
    );
  }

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

}
