class RatingModel {
  RatingModel({
    required this.statusCode,
    required this.data,
    required this.message,
    required this.success,
    required this.totalRecords,
    required this.recordsPerPage,
  });

  final int? statusCode;
  final List<RatingData> data;
  final String? message;
  final bool? success;
  final dynamic totalRecords;
  final dynamic recordsPerPage;

  factory RatingModel.fromJson(Map<String, dynamic> json){
    return RatingModel(
      statusCode: json["statusCode"],
      data: json["data"] == null ? [] : List<RatingData>.from(json["data"]!.map((x) => RatingData.fromJson(x))),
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

class RatingData {
  RatingData({
     this.id,
     this.product,
     this.user,
     this.rating,
     this.comment,
     this.status,
     this.isDeleted,
     this.createdAt,
     this.v,
     this.isEdit,
     this.ratingCount,
  });

  final String? id;
  final String? product;
  final User? user;
  final int? rating;
  final String? comment;
  final int? status;
  final bool? isDeleted;
  final dynamic createdAt;
  final int? v;
  final bool? isEdit;
  final List<RatingCount>? ratingCount;

  factory RatingData.fromJson(Map<String, dynamic> json){
    return RatingData(
      id: json["_id"],
      product: json["product"],
      user: json["user"] == null ? null : User.fromJson(json["user"]),
      rating: json["rating"],
      comment: json["comment"],
      status: json["status"],
      isDeleted: json["isDeleted"],
      createdAt: json["createdAt"],
      v: json["__v"],
      isEdit: json["isEdit"],
      ratingCount: json["ratingCount"] == null ? [] : List<RatingCount>.from(json["ratingCount"]!.map((x) => RatingCount.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
    "_id": id,
    "product": product,
    "user": user?.toJson(),
    "rating": rating,
    "comment": comment,
    "status": status,
    "isDeleted": isDeleted,
    "createdAt": createdAt,
    "__v": v,
    "isEdit": isEdit,
    "ratingCount": ratingCount?.map((x) => x.toJson()).toList(),
  };

}

class RatingCount {
  RatingCount({
    this.id,
    this.count,
  });

  final int? id;
  final int? count;

  factory RatingCount.fromJson(Map<String, dynamic> json){
    return RatingCount(
      id: json["_id"],
      count: json["count"],
    );
  }

  Map<String, dynamic> toJson() => {
    "_id": id,
    "count": count,
  };

}

class User {
  User({
    required this.id,
    required this.mobileNo,
    required this.email,
    required this.name,
    required this.image,
  });

  final String? id;
  final String? mobileNo;
  final String email,image,name;

  factory User.fromJson(Map<String, dynamic> json){
    return User(
      id: json["_id"],
      mobileNo: json["mobileNo"],
      name: json["fullName"],

      email: json["email"],
      image: json["image"],
    );
  }

  Map<String, dynamic> toJson() => {
    "_id": id,
    "mobileNo": mobileNo,
    "email": email,
    "fullName":name
  };

}
