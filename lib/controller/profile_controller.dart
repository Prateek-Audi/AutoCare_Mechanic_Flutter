import 'dart:io';
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mechanic/service/api/apiHelper.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../model/profile_model.dart';
import '../screens/Home/home_screen.dart';
import '../screens/Login/LoginScreen.dart';
import '../screens/Profile/add_service.dart';
import '../screens/Profile/add_serviceScreen.dart';
import '../service/api/httpServices.dart';
import '../widgets/AppColors.dart';
import '../widgets/Strings.dart';
import '../widgets/utils.dart';

class ProfileController extends GetxController {
  var isLoading = false.obs,isProfile=false.obs,isService=false.obs,isVerified=false.obs,isShop=false.obs,isApproved=false.obs,isLogin=false.obs,isPending=false.obs,isDash=false.obs;
  final HttpServices httpServices = HttpServices();
  final imageFile=File("").obs;
  var picker = ImagePicker().obs;
  var cropper = ImageCropper().obs;
  var box=GetStorage();
  var profileData=ProfileData().obs;
  var isVisible=false.obs;
  final emailController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final shopNameController = TextEditingController();

  final dobController = TextEditingController();
  final phoneController = TextEditingController();

  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final zipCodeController = TextEditingController();
  final localityController = TextEditingController();

  @override
  void onInit() {
    getProfile();
    super.onInit();

  }
  Future<void> pickImage() async {
    try {
      final pickedFile = await picker.value.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        await cropImage(pickedFile.path);
      }
    } catch (e) {
      print('Error picking image: $e');
      Utils.showSnackBar("Error", "Error picking image: $e");
    }
  }

  Future<void> cropImage(String filePath) async {
    try {
      final croppedFile = await cropper.value.cropImage(
        sourcePath: filePath,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: Strings.appName,
            toolbarColor: AppColors.primary,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false,
          ),
          IOSUiSettings(
            minimumAspectRatio: 1.0,

          )

        ],
      );
      imageFile.value = (croppedFile != null ? File(croppedFile.path) : null)!;
      uploadImage(imageFile.value);
    } catch (e) {
      print('Error cropping image: $e');
      Utils.showSnackBar("Error", "Error picking image: $e");
    }
  }
  Future<void> uploadImage(File imageFile) async {
    if (imageFile == null) return;

    var headers = {
      HttpHeaders.contentTypeHeader: 'application/json',
      'Authorization': 'Bearer ${box.read('token')}',
    };
    // var request = http.MultipartRequest('PATCH', Uri.parse('https://marketgy.com/api/v1/user/update/profile/image'));
    var request = http.MultipartRequest('PATCH', Uri.parse('${ApiBaseHelper.baseUrl}vendor/update/profile/image'));

    request.fields.addAll({
      '_id': box.read("userId"),
    });
    request.files.add(await http.MultipartFile.fromPath('image', imageFile.path,filename: imageFile.path.split('/').last,contentType: DioMediaType('image', 'jpeg'),));
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 201) {
      debugPrint(await response.stream.bytesToString());
      getProfile();

    }
    else {
      debugPrint(response.reasonPhrase);
      Utils.showToast('Something went wrong!'.toString());

    }

  }

  Future<void> getProfile() async {
    var res = await httpServices.getProfileApi();
    if (res!=null && res.success == true) {
      isLoading.value=false;
      profileData.value=res.data!;
      firstNameController.text=profileData.value.firstName??"".toString();
      lastNameController.text=profileData.value.lastName??"".toString();

      emailController.text=profileData.value.email??"".toString();
      dobController.text=profileData.value.dob??"".toString();
      phoneController.text=profileData.value.mobileNo??"".toString();
      addressController.text=profileData.value.address??"".toString();
      stateController.text=profileData.value.state??"".toString();
      cityController.text=profileData.value.city??"".toString();
      zipCodeController.text=profileData.value.pinCode??"".toString();

      box.write("phone",profileData.value.mobileNo??"");
      box.write("dob",profileData.value.dob??"");
      box.write("email",profileData.value.email??"");
      box.write("name",profileData.value.firstName??"");
      box.write("shopName",profileData.value.shopName??"");
      box.write("lastName",profileData.value.lastName??"");
      box.write("address",profileData.value.address??"");
      box.write("pinCode",profileData.value.pinCode??"");
      box.write("state",profileData.value.state??"");
      box.write("city",profileData.value.city??"");


      updateStepStatus(res.data?.completeStep);

      // box.write("image", res.data!.image);
    } else {
      isLoading.value=false;
    }
    update();
  }

  void updateStepStatus(int? completeStep) {
    // Reset all values to false
    box.write("isLogin", false);
    box.write("isVerified", false);
    box.write("isService", false);
    box.write("isShop", false);
    box.write("isPending", false);
    box.write("isApproved", false);
    isDash.value= box.read('isDash')??false;
    // Update the specific step value based on completeStep
    switch (completeStep) {
      case 1:
        print("Complete Step: 1 - User is logging in");
        isLogin.value = true;
        box.write('isLogin', isLogin.value);
        break;
      case 2:
        print("Complete Step: 2 - User is verified");
        isVerified.value = true;
        box.write('isVerified', isVerified.value);
        break;
      case 3:
        print("Complete Step: 3 - Service is active");
        isService.value = true;
        box.write('isService', isService.value);
        break;
      case 4:
        print("Complete Step: 4 - Shop setup is complete");
        isShop.value = true;
        box.write('isShop', isShop.value);
        break;
      case 5:
        print("Complete Step: 5 - User is Pending");
        isPending.value = true;
        box.write('isPending', isPending.value);
        break;
      case 6:
        print("Complete Step: 6 - User is approved");
        isApproved.value = true;
        box.write('isApproved', isApproved.value);
        box.write('isDash', true);
        break;
      default:
        print("Unexpected Complete Step: $completeStep");
    }

    print("Final Complete Step Value: $completeStep");
  }

  //Update api for user/or Create
  void saveProfile(shopName,nameController,lastNameController,phoneNo,emailController,dobController,address,city,locality,state,zipCode, bool redirect,lat,long) async{
    isLoading.value=true;

    // try {
      final res = await httpServices.updateProfile(
        shopName: shopName,
          firstName: nameController,
          lastName: lastNameController,
          number: phoneNo,
          email: emailController,
          dob: dobController,
          address: address,
          city: city,
          locality: locality,
          state: state,
          zipCode: zipCode,
          lat: lat,
          long: long
      );
      if (res != null && res.success == true) {
        print("profile-OnRes--${res.success}-/--${res.data}");
        isLoading.value = false;
        box.write("phone", profileData.value.mobileNo);
        box.write("dob", profileData.value.dob);
        box.write("email", profileData.value.email);
        box.write("name", profileData.value.firstName);
        box.write("shopName",profileData.value.shopName);
        box.write("lastName", profileData.value.lastName);
        box.write("address", profileData.value.address);
        box.write("pinCode", profileData.value.pinCode);
        box.write("state", profileData.value.state);
        box.write("city", profileData.value.city);
        if (redirect) {
          Get.to(() => AddServiceScreen(isEdit: false,));
        }
        Utils.showToast(res.message.toString());
      } else {
        print("profile-OnRes--${res?.success}-/--${res?.data}");

        isLoading.value = false;
        Utils.showToast("${res?.message}".toString());
      }
    // }catch (e){
    //   Utils.showToast("Error: $e".toString());
    //
    // }finally{
    //   isLoading(false);
    // }

  }



  void logoutApi() async {
    final res = await httpServices.logOut();
    if(res!=null && res.success==true){

      box.erase();
      Get.offAll(()=>const LoginScreen());
      Utils.showToast("${res?.message}");
    }else{
      print("objectOnelse");
      Utils.showToast("${res?.message}");
    }
  }
}