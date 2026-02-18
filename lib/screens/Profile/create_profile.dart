import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mechanic/controller/location_controller.dart';

import '../../controller/profile_controller.dart';
import '../../widgets/AppColors.dart';
import '../../widgets/CustomButton.dart';
import '../../widgets/CustomText.dart';
import '../../widgets/CustomTextFormField.dart';
import '../../widgets/Strings.dart';
import '../../widgets/utils.dart';

class CreateProfile extends StatefulWidget {
  final String mobile;
  bool isEdit;
  CreateProfile({super.key, required this.mobile, required this.isEdit});

  @override
  State<CreateProfile> createState() => _CreateProfileState();
}

class _CreateProfileState extends State<CreateProfile> {
  var controller = Get.put(ProfileController());
  var locController = Get.put(LocationController());

  final _formKey = GlobalKey<FormState>(); // Form key for validation
  bool isLoading = false;
  var box = GetStorage();

  @override
  void initState() {
    if (widget.isEdit) {
      setState(() {
        controller.shopNameController.text=box.read("shopName")??'';
        controller.firstNameController.text=box.read("name")??'';
        controller.lastNameController.text=box.read("lastName")??'';
        controller.emailController.text=box.read("email")??'';
        controller.dobController.text=box.read("dob")??'';
        controller.phoneController.text=box.read("phone")??'';
        controller.addressController.text=box.read('address')??'';
        controller.cityController.text=box.read('city')??'';
        controller.stateController.text=box.read('state')??'';
        controller.zipCodeController.text=box.read('pinCode')??'';

      });
    } else {
      controller.phoneController.text = widget.mobile;
    }
    super.initState();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime today = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: today,
      firstDate: DateTime(today.year - 100),
      lastDate: today,
    );

    if (picked != null) {
      String formattedDay = picked.day.toString().padLeft(2, '0');
      String formattedMonth = picked.month.toString().padLeft(2, '0');
      controller.dobController.text = "$formattedDay-$formattedMonth-${picked.year}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.whiteColor,
      height: MediaQuery.sizeOf(context).height,
      child: GetBuilder(
        init: ProfileController(),
        builder: (controller)=>
            Obx(()=>Scaffold(
              backgroundColor: CupertinoColors.white,
              appBar: AppBar(
                shadowColor: Colors.grey.withOpacity(0.2),
                surfaceTintColor: AppColors.whiteColor,
                backgroundColor: AppColors.whiteColor,
                toolbarHeight: 80,
                leading: IconButton(
                  onPressed: () {
                    if(widget.isEdit){
                      Get.back();
                    }

                  },
                  icon: const Icon(CupertinoIcons.back, size: 24),
                ),
                centerTitle: true,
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
                  isLoading: controller.isLoading.value,
                  backgroundColor: Theme.of(context).primaryColor,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      controller.saveProfile(
                        controller.shopNameController.text.trim(),
                        controller.firstNameController.text.trim(),
                        controller.lastNameController.text.trim(),
                        controller.phoneController.text.trim(),
                        controller.emailController.text.trim(),
                        controller.dobController.text.trim(),
                        controller.addressController.text.trim(),
                        controller.cityController.text.trim(),
                        controller.localityController.text.trim(),
                        controller.stateController.text.trim(),
                        controller.zipCodeController.text.trim(),
                        !widget.isEdit,
                        locController.initialLocation.latitude,
                        locController.initialLocation.longitude,
                      );
                    }
                  },
                  title: widget.isEdit? Strings.update : Strings.save.toUpperCase(),
                ),
              ),
              body: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    Center(
                      child: GestureDetector(
                        onTap: controller.pickImage,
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
                              ClipRRect(
                                borderRadius: BorderRadius.circular(60),
                                child: controller.profileData.value.image != null
                                    ? Image.network(Strings.imageUrl+controller.profileData.value.image.toString(),
                                    height: 100,
                                    width: 100,
                                      errorBuilder:((context,v,b){
                                        return Image.asset(
                                          "assets/images/lapCare.png",
                                          height: 64,
                                          width: 64,
                                          fit: BoxFit.cover,
                                        );})
                                      )
                                    : Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration:  BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: CupertinoColors.white,
                                      border: Border.all(color: AppColors.primary,width: 0.5),

                                    ),
                                    child: const Icon(Icons.person,color:Colors.grey,size: 70,)),
                              ),
                              IconButton(
                                  style: IconButton.styleFrom(
                                    fixedSize: Size(30, 30),
                                    minimumSize: Size(30,30),
                                    elevation: 1,

                                    padding: EdgeInsets.only(left: 10,top: 10)
                                  ),
                                  onPressed: controller.pickImage, icon: const Icon(Icons.camera,color: AppColors.primary,size: 30,))
                            ],
                          ),
                        )),
                      ),
                    ),

                    CustomText(
                      text: widget.isEdit?"  ":"  Create Your Account",
                      fontWeight: FontWeight.w600,
                      fontSize: 26,
                      fontFamily: "Righteous",
                      color: AppColors.blackColor,
                    ),
                    const SizedBox(height: 10),
                    CustomTextFormField(
                      onClick: () {},
                      onTap: false,
                      readOnly: false,
                      textEditingController: controller.shopNameController,
                      labelText: "Shop Name",
                      hintText: "Enter shop name",
                      inputType: TextInputType.name,
                      val: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your shop name';
                        }
                        return null;
                      },
                    ),
                    CustomTextFormField(
                      onClick: () {},
                      onTap: false,
                      readOnly: false,
                      textEditingController: controller.firstNameController,
                      labelText: "First Name",
                      hintText: "First Name",
                      inputType: TextInputType.name,
                      val: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your full name';
                        }
                        return null;
                      },
                    ),
                    CustomTextFormField(
                      onClick: () {},
                      onTap: false,
                      readOnly: false,
                      textEditingController: controller.lastNameController,
                      labelText: "Last Name",
                      hintText: "Last Name",
                      inputType: TextInputType.name,
                      val: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your last name';
                        }
                        return null;
                      },
                    ),
                    CustomTextFormField(
                      onClick: () {},
                      onTap: false,
                      readOnly: false,
                      textEditingController: controller.phoneController,
                      labelText: "Phone Number",
                      hintText: "Eg. XXXXXXXXXX",
                      inputFormatter: [
                        FilteringTextInputFormatter.digitsOnly, // Allow only digits
                        LengthLimitingTextInputFormatter(10),
                      ],
                      inputType: TextInputType.number,
                      val: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your phone number';
                        }
                        return null;
                      },
                    ),
                    CustomTextFormField(
                      onClick: () {},
                      onTap: false,
                      readOnly: false,
                      textEditingController: controller.emailController,
                      labelText: "Email",
                      hintText: "example@gmail.com",
                      inputType: TextInputType.emailAddress,
                      val: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        return null;
                      },
                    ),
                    CustomTextFormField(
                      onClick: () => _selectDate(context),
                      onTap: false,
                      readOnly: false,
                      radius: 0,
                      textEditingController: controller.dobController,
                      labelText: "Date Of Birth",
                      hintText: "DD-MM-YYYY",
                      suffixIcon: IconButton(
                        onPressed: () => _selectDate(context),
                        icon: const Icon(CupertinoIcons.calendar),
                      ),
                      inputType: TextInputType.datetime,
                      // val: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please select your date of birth';
                      //   }
                      //   return null;
                      // },
                    ),
                    const SizedBox(height: 10),
                    CustomTextFormField(
                      onClick: () {},
                      onTap: false,
                      readOnly: false,
                      labelText: "Address",
                      hintText: "Enter your address",
                      inputType: TextInputType.text,

                      val: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your address';
                        }
                        return null;
                      },
                      textEditingController: controller.addressController,
                    ),
                    CustomTextFormField(
                      onClick: () {},
                      onTap: false,
                      readOnly: false,
                      labelText: "City",
                      hintText: "Enter your city",
                      inputType: TextInputType.text,
                      val: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your city';
                        }
                        return null;
                      },
                      textEditingController: controller.cityController,
                    ),
                    CustomTextFormField(
                      onClick: () {},
                      onTap: false,
                      readOnly: false,
                      labelText: "Locality",
                      hintText: "Enter locality",
                      inputType: TextInputType.text,
                      val: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter locality';
                        }
                        return null;
                      },
                      textEditingController: controller.localityController,
                    ),
                    CustomTextFormField(
                      onClick: () {},
                      onTap: false,
                      readOnly: false,
                      labelText: "State/Province/Region",
                      hintText: "Enter your state/province/region",
                      inputType: TextInputType.text,
                      val: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your state/province/region';
                        }
                        return null;
                      },
                      textEditingController: controller.stateController,
                    ),
                    CustomTextFormField(
                      onClick: () {},
                      onTap: false,
                      readOnly: false,
                      labelText: "Zip Code (Postal Code)",
                      hintText: "Enter your zip code",
                      inputType: TextInputType.number,
                      val: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your zip code';
                        }
                        return null;
                      },
                      textEditingController: controller.zipCodeController,
                    ),
                    SizedBox(height: 80),
                  ],
                ),
              ),
            ),
            ),
      ),
    );
  }
}
