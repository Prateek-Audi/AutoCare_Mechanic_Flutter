class HomeModel {
  HomeModel({
    required this.statusCode,
    required this.data,
    required this.message,
    required this.success,
    required this.totalRecords,
    required this.recordsPerPage,
  });

  final int? statusCode;
  final HomeData? data;
  final String? message;
  final bool? success;
  final dynamic totalRecords;
  final dynamic recordsPerPage;

  factory HomeModel.fromJson(Map<String, dynamic> json){
    return HomeModel(
      statusCode: json["statusCode"],
      data: json["data"] == null ? null : HomeData.fromJson(json["data"]),
      message: json["message"],
      success: json["success"],
      totalRecords: json["totalRecords"],
      recordsPerPage: json["recordsPerPage"],
    );
  }

}

class HomeData {
  HomeData({
    this.banner,
    this.allBooking,
  });

  final List<HomeBanner>? banner;
  final List<AllBooking>? allBooking;

  factory HomeData.fromJson(Map<String, dynamic> json){
    return HomeData(
      banner: json["banner"] == null ? [] : List<HomeBanner>.from(json["banner"]!.map((x) => HomeBanner.fromJson(x))),
      allBooking: json["allBooking"] == null ? [] : List<AllBooking>.from(json["allBooking"]!.map((x) => AllBooking.fromJson(x))),
    );
  }

}

class AllBooking {
  AllBooking({
    required this.id,
    required this.count,
  });

  final String? id;
  final int? count;

  factory AllBooking.fromJson(Map<String, dynamic> json){
    return AllBooking(
      id: json["_id"],
      count: json["count"],
    );
  }

}

class HomeBanner {
  HomeBanner({
    required this.name,
    required this.image,
    required this.url,
    required this.timeStamps,
    required this.status,
    required this.v,
  });

  final String? name;
  final String? image;
  final String? url;
  final String? timeStamps;
  final int? status;
  final int? v;

  factory HomeBanner.fromJson(Map<String, dynamic> json){
    return HomeBanner(
      name: json["name"],
      image: json["image"],
      url: json["url"],
      timeStamps: json["timeStamps"],
      status: json["status"],
      v: json["__v"],
    );
  }

}
