import 'dart:io';
import 'package:get_storage/get_storage.dart';
import 'package:mechanic/model/home_model.dart';
import 'package:mechanic/model/submit_ServiceModel.dart';
import 'package:mechanic/model/vehicle_typeModel.dart';
import '../../model/ContentModel.dart';
import '../../model/NotificationModel.dart';
import '../../model/RatingModel.dart';
import '../../model/common_model.dart';
import '../../model/history_model.dart';
import '../../model/login_model.dart';
import '../../model/otp_model.dart';
import '../../model/profile_model.dart';
import '../../model/service_model.dart';
import '../../model/verify_otpModel.dart';
import '../../widgets/utils.dart';
import 'apiHelper.dart';
import 'package:get/get.dart';


class HttpServices {
  final ApiBaseHelper apiHelper = ApiBaseHelper();
  final box = GetStorage();

  showExceptionToast(Object? e) {
    Utils.showToast(e.toString());
  }

  Future<LoginModel?> loginApi({
    required String mobile,
  }) async {
    try {
      Map<String, String> reqBody = {
        "mobileNo": mobile,
        "deviceType": Platform.isAndroid ? "android" : "ios",
        "deviceToken": box.read("fcmToken"),
        "referCode": "",
      };
      final response = await apiHelper.postApi('vendor/login', reqBody);
      return LoginModel.fromJson(response);
    } catch (e) {
      showExceptionToast(e);
      return null;
    }
  }



  Future<VerifyOtpModel?> verifyOtpApi({
    required String clientId,
    required String otp,
  }) async {
    try {

      Map<String, String> reqBody = {
        "vendorId": clientId,
        "otp": otp
      };
      final response = await apiHelper.postApi('vendor/verify/otp', reqBody);
      return VerifyOtpModel.fromJson(response);

  } catch (e) {
      showExceptionToast(e);
      return null;
    }
  }
  Future<OtpModel?> otpApi({required String clientId}) async {
    try {
      Map<String, String> reqBody = {
        "clientId": clientId,
      };
      final response = await apiHelper.postApi('vendor/get/otp', reqBody);
      return OtpModel.fromJson(response);
      //   var response = await apiHelper.postApi('login', reqBody);
      //   print("res--${response['statusCode']}");
      //
      //   if (response["statusCode"] == 200) {
      //     print("res--200");
      //   return right (LoginModel.fromJson(response["data"]));
      // }
      // throw 'Some unexpected error occurred!';
    } catch (e) {
      return null;
    }
  }
  Future<ProfileModel?> getProfileApi() async {
      Map<String, String> reqBody = {
      };
      final response = await apiHelper.getBearer('vendor/get/profile', reqBody);

      return ProfileModel.fromJson(response);
    try {

    } catch (e) {
      return null;
    }
  }

  Future<RatingModel?> getAllRating(id) async {
    Map<String, String> reqBody = {
      "user": box.read("userId"),
      "product":id
    };

    final response = await apiHelper.postApi('user/review/get', reqBody);

    return RatingModel.fromJson(response);
    try {} catch (e) {
      showExceptionToast(e);
      return null;
    }
  }

  Future<RatingModel?> createReview(id,star,comment,orderId) async {
    Map<String, String> reqBody = {
      "user": box.read("userId"),
      "order":orderId.toString(),
      "product":id,
      "rating": "$star",
      "comment": comment
    };

    final response = await apiHelper.postBearer('review/create', reqBody);

    return RatingModel.fromJson(response);
    try {} catch (e) {
      showExceptionToast(e);
      return null;
    }
  }
  Future<VehicleTypeModel?> vehicleTypeApi() async {
    Map<String, String> reqBody = {

    };

    final response = await apiHelper.getBearer('vendor/fetch/vehicle', reqBody);

    return VehicleTypeModel.fromJson(response);
    try {} catch (e) {
      showExceptionToast(e);
      return null;
    }
  }

  Future<HomeModel?> homeApi() async {
    Map<String, String> reqBody = {

    };

    final response = await apiHelper.getBearer('vendor/home', reqBody);

    return HomeModel.fromJson(response);
    try {} catch (e) {
      showExceptionToast(e);
      return null;
    }
  }
  Future<CommonResponse?> updateCharges(String id,vehicleService,String type) async {
    Map<String, dynamic> reqBody = {
      "_id": id,
      "vehicleService": vehicleService,
      "bookingType": type
    };

    final response = await apiHelper.postBearer('vendor/update/booking/service', reqBody);

    return CommonResponse.fromJson(response);
    try {} catch (e) {
      showExceptionToast(e);
      return null;
    }
  }
//
  Future<ProfileModel?> updateProfile({
    required String shopName,

    required String firstName,
    required String lastName,
    required String email,
    required String dob,
    required String address,
    required String city,
    required String locality,
    required String state,
    required String zipCode,number,lat,long
  }) async {
    // try {
      Map<String, String> reqBody = {
        "_id": box.read("userId"),
        "shopName":shopName,
        "firstName": firstName,
        "lastName": lastName,
        "mobileNo": number,
        "email": email,
        if(dob!=null &&dob!='')
          "dob": dob,
        "address": address,
        "city": city,
        "state": state,
        "locality": locality,
        "pinCode": zipCode,
        "long": long.toString(),
        "lat": lat.toString(),
      };
      final response = await apiHelper.postBearer('vendor/update/profile', reqBody);

      return ProfileModel.fromJson(response);
    // } catch (e) {
    //   return null;
    // }
  }


  Future<ServiceModel?> getAllServiceApi() async {
    Map<String, String> reqBody = {

    };

    final response = await apiHelper.getApi('user/all/vehicle-service', reqBody);

    return ServiceModel.fromJson(response);
    try {} catch (e) {
      showExceptionToast(e);
      return null;
    }
  }

  Future<SubmitServiceModel?> updateServiceApi(vendorServices, listType
      ) async {
    Map<String, dynamic> reqBody = {
      "_id":box.read("userId"),
      "vendorServices":vendorServices,
      "transportType":listType
    };

    final response = await apiHelper.postBearer('vendor/update/services', reqBody);

    return SubmitServiceModel.fromJson(response);
    try {} catch (e) {
      showExceptionToast(e);
      return null;
    }
  }


  Future<SubmitServiceModel?> sendApproval(isSent, listType
      ) async {
    Map<String, dynamic> reqBody = {
      "sendRequestApproval":{
        "isSent":true,
        "approvalStatus":"pending"
      }
    };

    final response = await apiHelper.postBearer('vendor/send/approval/request', reqBody);

    return SubmitServiceModel.fromJson(response);
    try {} catch (e) {
      showExceptionToast(e);
      return null;
    }
  }


  Future<NotificationModel?> fetchNotifications() async {
    Map<String, String> reqBody = {
    };

    final response = await apiHelper.get('vendor/notification/get', reqBody);

    return NotificationModel.fromJson(response);
    try {} catch (e) {
      showExceptionToast(e);
      return null;
    }
  }

  Future<HistoryModel?> historyApi(query, {required int page, required int limit}) async {
    Map<String, String> reqBody = {
    "page":"$page",
      "limit":"$limit"
    };

    final response = await apiHelper.get('vendor/all/booking-service/$query', reqBody);

    return HistoryModel.fromJson(response);
    try {} catch (e) {
      showExceptionToast(e);
      return null;
    }
  }
  Future<CommonResponse?> updateRequest(String id, String type,String request) async {
    Map<String, String> reqBody = {
      "_id":id,
      "bookingType":type,
      "status":request
    };

    final response = await apiHelper.postBearer('vendor/accept/decline/booking-service', reqBody);

    return CommonResponse.fromJson(response);
    try {} catch (e) {
      showExceptionToast(e);
      return null;
    }
  }

  Future<ContentModel?> contactUsApi(String desc) async {
    Map<String, dynamic> reqBody = {
      "description":desc
    };

    final response = await apiHelper.postBearer('/create/contact', reqBody);

    return ContentModel.fromJson(response);
    try {} catch (e) {
      showExceptionToast(e);
      return null;
    }
  }

  Future<ContentModel?> queryApi(String s) async {
    Map<String, String> reqBody = {};

    final response = await apiHelper.get('user/get/content/$s', reqBody);

    return ContentModel.fromJson(response);
    try {} catch (e) {
      showExceptionToast(e);
      return null;
    }
  }
  Future<CommonResponse?>  logOut() async {
    Map<String, String> reqBody = {
    "_id":box.read("userId")
    };

    final response = await apiHelper.postBearer('logout', reqBody);

    return CommonResponse.fromJson(response);
    try {} catch (e) {
      showExceptionToast(e);
      return null;
    }
  }



  //
// Future<BrandModel?> brands(query) async {
//   Map<String, String> reqBody = {
//   };
//
//   final response = await apiHelper.get('all/vehicle-brand/$query', reqBody);
//
//   return BrandModel.fromJson(response);
//   try {} catch (e) {
//     showExceptionToast(e);
//     return null;
//   }
// }
//
//
//   Future<VehModel?> models(query) async {
//     Map<String, String> reqBody = {
//     };
//
//     final response = await apiHelper.get('all/vehicle-model/$query', reqBody);
//
//     return VehModel.fromJson(response);
//     try {} catch (e) {
//       showExceptionToast(e);
//       return null;
//     }
//   }

}