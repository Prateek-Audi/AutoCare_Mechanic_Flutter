import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mechanic/controller/location_controller.dart';
import 'package:mechanic/screens/Home/home_screen.dart';
import 'package:mechanic/widgets/utils.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'dart:io';

import '../../controller/add_shopProfileController.dart';
import '../../widgets/AppColors.dart';
import '../../widgets/CustomButton.dart';
import '../../widgets/CustomText.dart';
import '../../widgets/CustomTextFormField.dart';
import '../../widgets/NetworkImageWidget.dart';
import '../../widgets/Strings.dart';
class AddShopProfileScreen extends StatelessWidget {
  AddShopProfileScreen({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    var locationController=Get.put(LocationController());
    return GetBuilder(
      init:AddShopProfileController(),
      builder: ( controller) =>
       Obx(()=>Skeletonizer(
         enabled: controller.isLoading.value,
         child: Scaffold(
            appBar: AppBar(
              surfaceTintColor: Colors.white,
              backgroundColor: Colors.white,
              automaticallyImplyLeading: false,
              leading: IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: const Icon(CupertinoIcons.back, size: 24),
              ),
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
            floatingActionButton: Visibility(
              child: CustomButton(
                cornerRadius: 15,
                height: 50,
                paddingTop: 25,
                textStyle: const TextStyle(
                  color: AppColors.whiteColor,
                ),
                backgroundColor: Theme.of(context).primaryColor,
                onPressed: (){
                  if(locationController.addressController.toString().isNotEmpty && controller.shopImages.length>0){
                    controller.saveShopDetails(locationController.addressController.value.text);
                  }else{
                    Utils.showToast("Provide all details.");
                  }
                },
                isLoading: controller.inProgress.value,
                title: Strings.requestApproval.toUpperCase(),
              ),
            ),
            body: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomText(
                    text: "Add shop details",
                    fontFamily: 'Righteous',
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                  const SizedBox(height: 10),
                  // Shop Profile Image
                  Center(
                    child: GestureDetector(
                      onTap: controller.pickProfileImage,
                      child: Obx(() => Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.grey
                          )
                        ),
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            CircleAvatar(
                              radius: 60,
                              backgroundColor: controller.shopProfileImage.value == null
                                  ? Colors.white
                                  : Colors.grey.shade300,
                              backgroundImage: controller.shopProfileImage.value != null
                                  ? FileImage(controller.shopProfileImage.value!)
                                  : null,
                              child: controller.shopProfileImage.value == null
                                  ? Image.asset(
                                "assets/images/lapCare.png",
                                height: 64,
                                width: 64,
                                fit: BoxFit.cover,
                              )
                                  : null,
                            ),
                            IconButton(onPressed: controller.pickProfileImage, icon: Icon(Icons.camera,color: AppColors.primary,size: 30,))
                          ],
                        ),
                      )),
                    ),
                  ),
                  // const SizedBox(height: 20),
                  // Shop Name
                  // CustomTextFormField(
                  //   onClick: () {},
                  //   onTap: false,
                  //   readOnly: false,
                  //   textEditingController: controller.shopNameController,
                  //   labelText: "Shop Name",
                  //   hintText: "Shop Name",
                  //   inputType: TextInputType.name,
                  // ),
                  const SizedBox(height: 20),
                  // Set Location Button
                  CustomTextFormField(
                      onClick: () {
                        print("Set Location");
                      },
                      onTap: false,
                      readOnly: false,
                      enable: false,
                      textEditingController: locationController.addressController.value,
                      labelText: "Set Location",
                      hintText: "",
                      suffixIcon: InkWell(
                        onTap: locationController.getCurrentLocation,
                        child: locationController.isLoading.value? Container(
                            height: 30,
                            width: 30,
                            alignment: Alignment.centerRight,
                            child: const Center(child: CircularProgressIndicator(),))
                            :const Icon(
                        Icons.location_searching_outlined,
                        color: AppColors.primary,
                      )),
                      inputType: TextInputType.streetAddress,
                  ),
                  const SizedBox(height: 20),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                    child: Text(
                      "Add up to 5 photos of your Shop",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Shop Images
                  Obx(() => Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: List.generate(
                      controller.shopImages.length + 1,
                          (index) {
                        if (index == controller.shopImages.length) {
                          return GestureDetector(
                            onTap: controller.pickShopImage,
                            child: Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.add,
                                size: 40,
                                color: AppColors.primary,
                              ),
                            ),
                          );
                        } else {
                          return Stack(
                            children: [
                              Container(
                                width: 100,
                                height: 100,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(
                                    image: FileImage(controller.shopImages[index]),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Positioned(
                                right: 0,
                                top: 0,
                                child: GestureDetector(
                                  onTap: () => controller.removeShopImage(index),
                                  child: const CircleAvatar(
                                    radius: 12,
                                    backgroundColor: Colors.red,
                                    child: Icon(
                                      Icons.close,
                                      size: 15,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }
                      },
                    ),
                  )),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
       ),
      ),
    );
  }
}
