import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:mechanic/screens/Home/home_screen.dart';
import 'package:mechanic/service/api/apiHelper.dart';
import '../service/api/httpServices.dart';
import '../widgets/utils.dart';

class AddShopProfileController extends GetxController {
  final ImagePicker _picker = ImagePicker();
  final HttpServices httpServices = HttpServices();

  // Observables for state management
  Rx<File?> shopProfileImage = Rx<File?>(null);
  RxList<File> shopImages = RxList<File>();
  final TextEditingController shopNameController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  var isLoading = false.obs,inProgress=false.obs;
  var box=GetStorage();
  // Pick a profile image
  Future<void> pickProfileImage() async {
    final XFile? pickedImage = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      shopProfileImage.value = File(pickedImage.path);
      uploadImage(File(pickedImage.path));
    }
  }

  // Pick additional shop images
  Future<void> pickShopImage() async {
    if (shopImages.length < 5) {
      final XFile? pickedImage = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedImage != null) {
        shopImages.add(File(pickedImage.path));
      }
    } else {
      Get.snackbar(
        "Limit Reached",
        "You can only upload up to 5 shop images.",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Remove an image from the shop images
  void removeShopImage(int index) {
    if (index >= 0 && index < shopImages.length) {
      shopImages.removeAt(index);
    }
  }
  Future<void> uploadImage(File imageFile) async {
    if (imageFile == null) return;

    var headers = {
      HttpHeaders.contentTypeHeader: 'application/json',
      'Authorization': 'Bearer ${box.read('token')}',
    };
    var request = http.MultipartRequest('PATCH', Uri.parse('${ApiBaseHelper.baseUrl}/vendor/update/profile/image'));

    request.fields.addAll({
      '_id': box.read("userId"),
    });
    request.files.add(await http.MultipartFile.fromPath('image', imageFile.path,filename: imageFile.path.split('/').last,contentType: DioMediaType('image', 'jpeg'),));
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 201) {
      debugPrint(await response.stream.bytesToString());

    }
    else {
      debugPrint(response.reasonPhrase);
      Utils.showToast('Something went wrong!'.toString());

    }

  }

  Future<void> saveShopDetails(locationController) async {
    String shopName = shopNameController.text.trim();
    String shopAddress = locationController;

    // if (shopName.isEmpty || shopAddress.isEmpty) {
    //   Get.snackbar(
    //     "Error",
    //     "Shop Name and Address are required.",
    //     snackPosition: SnackPosition.BOTTOM,
    //     backgroundColor: Colors.redAccent,
    //     colorText: Colors.white,
    //   );
    //   return;
    // }

    if (shopImages.isEmpty) {
      Get.snackbar(
        "Error",
        "Please upload at least one shop image.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    inProgress.value = true; // Show loading indicator

    try {
      var headers = {
        'Authorization': 'Bearer ${box.read('token')}'
      };

      var request = http.MultipartRequest(
          'PATCH', Uri.parse('${ApiBaseHelper.baseUrl}/vendor/update/shop/images'));
      request.headers.addAll(headers);

      // Add fields
      request.fields.addAll({
        // 'shopName': shopName,
        // 'shopAddress': shopAddress,
      });


      List<http.MultipartFile> files = [];

    if (shopImages.isEmpty) {
      Get.snackbar(
        "Error",
        "Please upload at least one shop image.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    } else {
      for (File shopImage in shopImages) {
        if (shopImage.existsSync()) {
          // Add image
          request.files.add(await http.MultipartFile.fromPath('shop', shopImage.path,contentType: DioMediaType('image', 'jpeg'),));
        } else {
          Get.snackbar(
            "Error",
            "One or more shop images are invalid.",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.redAccent,
            colorText: Colors.white,
          );
          return;
        }
      }
    }

      // Send the request
      http.StreamedResponse response = await request.send();
      print('response---${request.files.length}  ${response.statusCode}');

      if (response.statusCode == 201) {
        String responseData = await response.stream.bytesToString();
        var jsonResponse = json.decode(responseData);
        inProgress.value=false;
        print('response---$jsonResponse');
        // Handle success response
        Get.snackbar(
          "Success",
          "Shop details updated successfully.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        sendForApproval();
      } else {
        // Handle error response
        Get.snackbar(
          "Error",
          "Failed to update shop details. ${response.reasonPhrase}",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (error) {
      // Handle exceptions
      Get.snackbar(
        "Error",
        "An unexpected error occurred. Please try again.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
  inProgress.value = false; // Hide loading indicator
    }
  }


  Future<void> sendForApproval() async {
    try {
      isLoading.value = true;
      final res = await httpServices.sendApproval("","");
      if (res != null && res.success == true) {
        Get.offAll(()=>const HomeScreen()); // Navigate to home screen
        Utils.showToast( res.message ?? "Request Sent successfully.");
      } else {
        Get.offAll(()=>const HomeScreen()); // Navigate to home screen
        handleError(res?.message ?? "Failed to update services.");
      }
    } catch (e) {
      handleError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// Handle API errors
  void handleError(String errorMessage) {
    print("Error: $errorMessage");
    Utils.showSnackBar("Error", errorMessage);
  }
}
