class VerifyOtpModel {
  VerifyOtpModel({
    required this.statusCode,
    required this.data,
    required this.message,
    required this.success,
    required this.totalRecords,
    required this.recordsPerPage,
  });

  final int? statusCode;
  final VerifyData? data;
  final String? message;
  final bool? success;
  final dynamic totalRecords;
  final dynamic recordsPerPage;

  factory VerifyOtpModel.fromJson(Map<String, dynamic> json){
    return VerifyOtpModel(
      statusCode: json["statusCode"],
      data: json["data"] == null ? null : VerifyData.fromJson(json["data"]),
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

class VerifyData {
  VerifyData({
    required this.user,
    required this.accessToken,
    required this.refreshToken,
  });

  final User? user;
  final String? accessToken;
  final String? refreshToken;

  factory VerifyData.fromJson(Map<String, dynamic> json){
    return VerifyData(
      user: json["user"] == null ? null : User.fromJson(json["user"]),
      accessToken: json["accessToken"],
      refreshToken: json["refreshToken"],
    );
  }

  Map<String, dynamic> toJson() => {
    "user": user?.toJson(),
    "accessToken": accessToken,
    "refreshToken": refreshToken,
  };

}

class User {
  User({
    required this.userCode,
    required this.id,
    required this.mobileNo,
    required this.timeStamps,
    required this.status,
    required this.isDeleted,
    required this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.fullName,
    required this.email,
    required this.image,
    required this.dob,
    required this.deviceToken,
    required this.wallet,
    required this.deviceType,
  });

  final dynamic userCode;
  final String? id;
  final String? mobileNo;
  final int? timeStamps;
  final int? status;
  final bool? isDeleted;
  final DateTime? deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;
  final String? fullName;
  final String? email;
  final String? image;
  final String? dob;
  final String? deviceToken;
  final int? wallet;
  // final double? lat;
  // final double? long;
  final String? deviceType;

  factory User.fromJson(Map<String, dynamic> json){
    return User(
      userCode: json["userCode"],
      id: json["_id"],
      mobileNo: json["mobileNo"],
      timeStamps: json["timeStamps"],
      status: json["status"],
      isDeleted: json["isDeleted"],
      deletedAt: DateTime.tryParse(json["deletedAt"] ?? ""),
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
      v: json["__v"],
      fullName: json["firstName"],
      email: json["email"],
      image: json["image"],
      dob: json["dob"],
      deviceToken: json["deviceToken"],
      wallet: json["wallet"],
      deviceType: json["deviceType"],
    );
  }

  Map<String, dynamic> toJson() => {
    "userCode": userCode,
    "_id": id,
    "mobileNo": mobileNo,
    "timeStamps": timeStamps,
    "status": status,
    "isDeleted": isDeleted,
    "deletedAt": deletedAt?.toIso8601String(),
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
    "fullName": fullName,
    "email": email,
    "image": image,
    "dob": dob,
    "deviceToken": deviceToken,
    "wallet": wallet,
    "deviceType": deviceType,
  };

}
