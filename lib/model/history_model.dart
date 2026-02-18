class HistoryModel {
  HistoryModel({
    required this.statusCode,
    required this.data,
    required this.message,
    required this.success,
    required this.totalRecords,
    required this.recordsPerPage,
  });

  final int? statusCode;
  final List<HistoryData> data;
  final String? message;
  final bool? success;
  final int? totalRecords;
  final dynamic recordsPerPage;

  factory HistoryModel.fromJson(Map<String, dynamic> json){
    return HistoryModel(
      statusCode: json["statusCode"],
      data: json["data"] == null ? [] : List<HistoryData>.from(json["data"]!.map((x) => HistoryData.fromJson(x))),
      message: json["message"],
      success: json["success"],
      totalRecords: json["totalRecords"],
      recordsPerPage: json["recordsPerPage"],
    );
  }

}

class HistoryData {
  HistoryData({
    required this.id,
    required this.user,
    required this.vehicleDetails,
    required this.vehicleService,
    required this.other,
    required this.bookingStatus,
    required this.bookingType,
    required this.createdAt,
    required this.orderNumber,
    required this.isInvoiceGenerated,
    required this.isUserAccepted,
    required this.invoice,
    required this.paymentParams,
    required this.rating,
    required this.comment,
  });

  final String? orderNumber;
  final DateTime? createdAt;
  final String? id;
  final User? user;
  final VehicleDetails? vehicleDetails;
  final List<VehicleService> vehicleService;
  final String? other;
  final String? bookingStatus;
  final String? bookingType;
  final String? invoice;
  final PaymentParams? paymentParams;
  final bool isInvoiceGenerated;
  final bool isUserAccepted;
  final String? rating;
  final String? comment;


  factory HistoryData.fromJson(Map<String, dynamic> json){
    return HistoryData(
      id: json["_id"],
      user: json["user"] == null ? null : User.fromJson(json["user"]),
      vehicleDetails: json["vehicleDetails"] == null ? null : VehicleDetails.fromJson(json["vehicleDetails"]),
      vehicleService: json["vehicleService"] == null ? [] : List<VehicleService>.from(json["vehicleService"]!.map((x) => VehicleService.fromJson(x))),
      other: json["other"],
      orderNumber: json["orderNumber"],
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      bookingStatus: json["bookingStatus"],
      bookingType: json["bookingType"],
      isInvoiceGenerated: json["is_invoice_generated"]??false,
      isUserAccepted: json["is_user_accepted"]??false,
      invoice: json["invoice_image"],
      paymentParams: json["paymentParams"] == null ? null : PaymentParams.fromJson(json["paymentParams"]),
      rating: json["rating"],
      comment: json["comment"],
    );
  }

}


class PaymentParams {
  PaymentParams({
    required this.key,
    required this.txnid,
    required this.amount,
    required this.productinfo,
    required this.firstname,
    required this.email,
    required this.phone,
    required this.surl,
    required this.furl,
    required this.hash,
  });

  final String? key;
  final String? txnid;
  final int? amount;
  final String? productinfo;
  final String? firstname;
  final String? email;
  final String? phone;
  final String? surl;
  final String? furl;
  final String? hash;

  factory PaymentParams.fromJson(Map<String, dynamic> json){
    return PaymentParams(
      key: json["key"],
      txnid: json["txnid"],
      amount: json["amount"],
      productinfo: json["productinfo"],
      firstname: json["firstname"],
      email: json["email"],
      phone: json["phone"],
      surl: json["surl"],
      furl: json["furl"],
      hash: json["hash"],
    );
  }

}

class Time {
  Time({
    required this.hr,
    required this.min,
    required this.ampm,
  });

  final int? hr;
  final int? min;
  final String? ampm;

  factory Time.fromJson(Map<String, dynamic> json){
    return Time(
      hr: json["hr"],
      min: json["min"],
      ampm: json["ampm"],
    );
  }

}


class User {
  User({
    required this.id,
    required this.firstName,
    required this.mobileNo,
    required this.address,
    required this.email,
    required this.lastName,
  });

  final String? id;
  final String? firstName;
  final String? mobileNo;
  final String? address;
  final String? email;
  final String? lastName;

  factory User.fromJson(Map<String, dynamic> json){
    return User(
      id: json["_id"],
      firstName: json["firstName"],
      mobileNo: json["mobileNo"],
      address: json["address"],
      email: json["email"],
      lastName: json["lastName"],
    );
  }

}

class VehicleDetails {
  VehicleDetails({
    required this.id,
    required this.vehicleModel,
    required this.manufacturerYear,
    required this.registrationNumber,
  });

  final String? id;
  final VehicleModel? vehicleModel;
  final int? manufacturerYear;
  final String? registrationNumber;

  factory VehicleDetails.fromJson(Map<String, dynamic> json){
    return VehicleDetails(
      id: json["_id"],
      vehicleModel: json["vehicleModel"] == null ? null : VehicleModel.fromJson(json["vehicleModel"]),
      manufacturerYear: json["manufacturerYear"],
      registrationNumber: json["registrationNumber"],
    );
  }

}

class VehicleModel {
  VehicleModel({
    required this.id,
    required this.name,
    required this.image,
    required this.vehicleBrand,
  });

  final String? id;
  final String? name;
  final String? image;
  final Vehicle? vehicleBrand;


  factory VehicleModel.fromJson(Map<String, dynamic> json){
    return VehicleModel(
      id: json["_id"],
      name: json["name"],
      image: json["image"],
      vehicleBrand: json["vehicleBrand"] == null ? null : Vehicle.fromJson(json["vehicleBrand"]),
    );
  }

}

class VehicleService {
  VehicleService({
    required this.vehicle,
    required this.serviceCharge,
    required this.sparePartCharge,
    required this.id,
  });

  final Vehicle? vehicle;
  int? serviceCharge;
  int? sparePartCharge;
  final String? id;

  factory VehicleService.fromJson(Map<String, dynamic> json){
    return VehicleService(
      vehicle: json["vehicle"] == null ? null : Vehicle.fromJson(json["vehicle"]),
      serviceCharge: json["serviceCharge"],
      sparePartCharge: json["sparePartCharge"],
      id: json["_id"],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "vehicle": vehicle?.toJson(),
      "serviceCharge": serviceCharge,
      "sparePartCharge": sparePartCharge,
      "_id": id,
    };
  }
  Map<String, dynamic> toShortJson() {
    return {
      'serviceCharge': serviceCharge,
      'sparePartCharge': sparePartCharge,
      '_id': id,
    };
  }
}

class Vehicle {
  Vehicle({
    required this.id,
    required this.name,
    required this.title,
    required this.price,
  });

  final String? id;
  final String? name;
  final String? title;
  var price;

  factory Vehicle.fromJson(Map<String, dynamic> json){
    return Vehicle(
      id: json["_id"],
      name: json["name"],
      title: json["title"],
      price: json["price"],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "name": name,
      "title": title,
      "price": price,
    };
  }
}
