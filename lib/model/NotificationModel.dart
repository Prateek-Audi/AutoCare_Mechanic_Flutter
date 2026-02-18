class NotificationModel {
  NotificationModel({
    required this.statusCode,
    required this.data,
    required this.message,
    required this.success,
    required this.totalRecords,
    required this.recordsPerPage,
  });

  final int? statusCode;
  final List<NotificationData> data;
  final String? message;
  final bool? success;
  final dynamic totalRecords;
  final dynamic recordsPerPage;

  factory NotificationModel.fromJson(Map<String, dynamic> json){
    return NotificationModel(
      statusCode: json["statusCode"],
      data: json["data"] == null ? [] : List<NotificationData>.from(json["data"]!.map((x) => NotificationData.fromJson(x))),
      message: json["message"],
      success: json["success"],
      totalRecords: json["totalRecords"],
      recordsPerPage: json["recordsPerPage"],
    );
  }

}

class NotificationData {
  NotificationData({
    required this.id,
    required this.title,
    required this.body,
    required this.user,
    required this.userType,
    required this.image,
    required this.url,
    required this.distributor,
    required this.isRead,
    required this.isReadDistributor,
    required this.adminUnreadCount,
    required this.distributorUnreadCount,
    required this.timeStamps,
    required this.status,
    required this.isDeleted,
    required this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  final String? id;
  final String? title;
  final String? body;
  final String? user;
  final String? userType;
  final dynamic image;
  final dynamic url;
  final dynamic distributor;
  final bool? isRead;
  final bool? isReadDistributor;
  final bool? adminUnreadCount;
  final bool? distributorUnreadCount;
  final String? timeStamps;
  final int? status;
  final bool? isDeleted;
  final dynamic deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  factory NotificationData.fromJson(Map<String, dynamic> json){
    return NotificationData(
      id: json["_id"],
      title: json["title"],
      body: json["body"],
      user: json["user"],
      userType: json["userType"],
      image: json["image"],
      url: json["url"],
      distributor: json["distributor"],
      isRead: json["isRead"],
      isReadDistributor: json["isReadDistributor"],
      adminUnreadCount: json["adminUnreadCount"],
      distributorUnreadCount: json["distributorUnreadCount"],
      timeStamps: json["timeStamps"],
      status: json["status"],
      isDeleted: json["isDeleted"],
      deletedAt: json["deletedAt"],
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
      v: json["__v"],
    );
  }

}
