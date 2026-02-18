import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mechanic/widgets/AppColors.dart';
import 'package:mechanic/widgets/AppImage.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../controller/vehicle_controller.dart';
import '../../widgets/CustomButton.dart';
import '../../widgets/CustomText.dart';
import '../../widgets/Strings.dart';
import '../../widgets/utils.dart';
import 'add_shop.dart';

class AddServiceScreen extends StatefulWidget {
  bool isEdit;
   AddServiceScreen({super.key, required this.isEdit});

  @override
  AddServiceScreenState createState() => AddServiceScreenState();
}

class AddServiceScreenState extends State<AddServiceScreen> {
  List<String> selectedTransportTypes = []; // Track selected transport types
  bool isButtonVisible = false;

  final List<Map<String, dynamic>> transportOptions = [
    {"name": "Car", "icon": Icons.directions_car},
    {"name": "Bike", "icon": Icons.two_wheeler},
    {"name": "LCV", "icon": Icons.local_shipping},
    {"name": "HCV", "icon": Icons.fire_truck}, // Can be changed to other HCV-related icons
  ];
  final List<dynamic> services = [
    {"title": "Engine Related Services", "subtitle": "Powering Your Drive with Precision", "image": "assets/icons/Battery.png"},
    {"title": "Wheel Related Services", "subtitle": "Grip the Road with Confidence", "image": "assets/icons/flat_tyre2.png"},
    {"title": "Body Related Services", "subtitle": "Driving Excellence, One Service at a Time", "image": "assets/icons/car_towing.png"},
    {"title": "Electric Related Services", "subtitle": "Energizing Your Drive", "image": "assets/icons/spark.png"},
    {"title": "AC Related Services", "subtitle": "Keeping You Cool, No Matter the Heat", "image": "assets/icons/car_ac.png"},
    {"title": "Others", "subtitle": "Other Services", "image": "assets/icons/flat_tyre.png"},
    // Add more services to the list
  ];
  List<String> selectedServiceIndices = []; // Store selected indices

  // Toggles selection of a service
  void onServiceSelected(String type) {
    setState(() {
      if (selectedServiceIndices.contains(type)) {
        selectedServiceIndices.remove(type);
      } else {
        selectedServiceIndices.add(type);
      }
    });
  }
  // Toggle transport type selection
  void onTransportTypeSelected(String transport) {
    setState(() {
      if (selectedTransportTypes.contains(transport)) {
        selectedTransportTypes.remove(transport);
      } else {
        selectedTransportTypes.add(transport);
      }
    });
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: VehicleController(),
        builder:  (controller) {
          return Obx(
                  () => Scaffold(
                    appBar: AppBar(
                      backgroundColor: Colors.white,
                      automaticallyImplyLeading: false,
                      leading: IconButton(onPressed: (){Get.back();}, icon: const Icon(CupertinoIcons.back,)),
                    ),
                    backgroundColor: AppColors.whiteColor,
                    floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
                    floatingActionButton:  Visibility(
                      // visible: _selectedServiceIndex!=-1,
                        child: CustomButton(cornerRadius: 10,
                          height: 50,
                          onPressed: (){
                            if(selectedServiceIndices.isNotEmpty&&selectedTransportTypes.isNotEmpty) {
                              controller.submitService(vendorServices:selectedServiceIndices,transportType:selectedTransportTypes,isEdit:widget.isEdit);
                            }else{
                              Utils.showSnackBar("Select Valid", "Please Select Valid Options.");
                            }
                          },
                          isLoading: controller.isAdding.value,
                          backgroundColor: AppColors.primary,title: "Continue",)),
                    body:  Skeletonizer(
                        enabled: controller.isLoading.value,
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Title Section
                              ListTile(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                                leading: Image.asset(
                                  "assets/icons/vehicles.png",
                                  color: AppColors.primary,
                                  width: 50,
                                ),
                                title: const CustomText(
                                  text: "Select Your Services",
                                  fontFamily: 'Righteous',
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),

                              // Services List
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: controller.services.length,
                                itemBuilder: (context, index) {
                                  var data = controller.services[index];
                                  bool isSelected = selectedServiceIndices.contains(data.id);

                                  return Card(
                                    margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                                    child: ListTile(
                                      onTap: () {
                                        onServiceSelected(data.id.toString());                                          },
                                      leading:  SizedBox(
                                        width: 30,
                                        child: Image.asset(AppImages.splashIcon, width: 10),
                                      ),
                                      title: CustomText(
                                        text: "${data.name}".capitalizeFirst.toString(),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      subtitle: CustomText(
                                        text: "${data.title}".capitalizeFirst.toString(),
                                        fontSize: 10,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      trailing: Checkbox(
                                        value: isSelected,
                                        onChanged: (bool? value) => onServiceSelected(data.id.toString()),
                                      ),
                                    ),
                                  );
                                },
                              ),

                              // Transport Selection Prompt
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                                child: Text(
                                  "Select the transport for which you provide services for?",
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                                ),
                              ),

                              // Transport Types Grid
                              SizedBox(
                                height: 200,
                                child: GridView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    childAspectRatio: 3,
                                    mainAxisSpacing: 10,
                                    crossAxisSpacing: 10,
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 20),
                                  itemCount: controller.typeData.length,
                                  itemBuilder: (context, index) {
                                    var transport = controller.typeData[index].name;
                                    bool isSelected = selectedTransportTypes.contains(transport);

                                    return GestureDetector(
                                      onTap: () => onTransportTypeSelected("$transport"),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 20,),
                                        decoration: BoxDecoration(
                                          color: isSelected ? AppColors.primary : Colors.white,
                                          border: Border.all(
                                            color: isSelected ? Colors.white : Colors.grey,
                                          ),
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: Center(
                                          child: CustomText(
                                            text: transport!.contains("HCV (Heavy Commercial Vehicle)")
                                                ? "HCV"
                                                : transport == "LCV (Light Commercial Vehicle)"
                                                ? "LCV"
                                                : transport?.capitalizeFirst.toString() ?? "",
                                            fontSize: 16,
                                            align: TextAlign.center,
                                            fontWeight: FontWeight.w800,
                                            color: isSelected ? Colors.white : Colors.black,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),

                              const SizedBox(height: 100),
                            ],
                          ),
                        ),
                      ),
                    ));
        }
    );
    // return Scaffold(
    //   appBar: AppBar(
    //     surfaceTintColor: Colors.white,
    //     backgroundColor: Colors.white,
    //     automaticallyImplyLeading: false,
    //     leading: IconButton(onPressed: (){
    //       Navigator.pop(context);
    //     }, icon: const Icon(CupertinoIcons.back,size: 24,)),
    //   ),
    //   floatingActionButton: Visibility(
    //     child: CustomButton(cornerRadius: 15,
    //       width: 325,
    //       height: 50,
    //       paddingTop: 25,
    //       textStyle: const TextStyle(
    //         color: AppColors.whiteColor,
    //       ),
    //       backgroundColor: Theme.of(context).primaryColor,
    //       onPressed: () {
    //         // saveProfile();
    //         Get.to(()=>const AddShopProfileScreen());
    //       },
    //       // isLoading: isLoading,
    //       title:Strings.next.toUpperCase(),
    //     ),
    //   ),
    //   body: SingleChildScrollView(
    //   physics: const BouncingScrollPhysics(),
    //   child: Column(
    //   crossAxisAlignment: CrossAxisAlignment.start,
    //     children: [
    //
    //       ListTile(
    //         contentPadding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
    //         leading: Image.asset(
    //           "assets/icons/vehicles.png",
    //           color: AppColors.primary,
    //           width: 50,
    //         ),
    //         title: const CustomText(
    //           text: "Select Your Services",
    //           fontFamily: 'Righteous',
    //           fontSize: 20,
    //           fontWeight: FontWeight.w700,
    //         ),
    //       ),
    //       SizedBox(
    //         height: MediaQuery.of(context).size.height/1.6,
    //         child: ListView.builder(
    //           itemCount: services.length,
    //           physics: const NeverScrollableScrollPhysics(),
    //           itemBuilder: (context, index) {
    //             bool isSelected = selectedServiceIndices.contains(index);
    //
    //             return Card(
    //               surfaceTintColor: Colors.grey,
    //               margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
    //               child: ListTile(
    //                 onTap: () {
    //                   _onServiceSelected(index);
    //                 },
    //                 leading: SizedBox(
    //                   width: 30,
    //                   child: Image.asset(
    //                     services[index]['image'],
    //                   ),
    //                 ),
    //                 title: CustomText(
    //                   text: services[index]['title'],
    //                   fontSize: 16,
    //                   fontWeight: FontWeight.w500,
    //                 ),
    //                 subtitle: CustomText(
    //                   text: services[index]['subtitle'],
    //                   fontSize: 10,
    //                   fontWeight: FontWeight.w400,
    //                 ),
    //                 trailing: Checkbox(
    //                   value: isSelected,
    //                   onChanged: (bool? value) {
    //                     _onServiceSelected(index);
    //                   },
    //                 ),
    //               ),
    //             );
    //           },
    //         ),
    //       ),
    //       const Padding(
    //         padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
    //         child: Text(
    //           "Select the transport for which you provide services for?",
    //           style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
    //         ),
    //       ),
    //
    //       // Transport Types Selection
    //       GridView.builder(
    //         shrinkWrap: true,
    //         physics: const NeverScrollableScrollPhysics(),
    //         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    //           crossAxisCount: 2, // Number of cards per row
    //           childAspectRatio: 3, // Adjust aspect ratio as needed
    //           mainAxisSpacing: 10,
    //           crossAxisSpacing: 10,
    //         ),
    //         padding: const EdgeInsets.symmetric(horizontal: 20),
    //         itemCount: transportOptions.length,
    //         itemBuilder: (context, index) {
    //           String transport = transportOptions[index]['name'];
    //           bool isSelected = _selectedTransportTypes.contains(transport);
    //           return GestureDetector(
    //             onTap: () {
    //               _onTransportTypeSelected(transport);
    //             },
    //             child: Container(
    //               height: 50,
    //               decoration:  BoxDecoration(
    //                 color:isSelected ? AppColors.primary : Colors.white,
    //                 shape: BoxShape.rectangle,
    //                 border: Border.all(
    //                   color: isSelected ? Colors.white : Colors.grey,
    //
    //                 ),
    //                 borderRadius: BorderRadius.all(
    //                   Radius.circular(10.0),),
    //               ),
    //               child: Column(
    //                 mainAxisAlignment: MainAxisAlignment.center,
    //                 children: [
    //                   // Icon(
    //                   //   transportOptions[index]['icon'],
    //                   //   size: 40,
    //                   //   color: isSelected ? Colors.blue : Colors.black54,
    //                   // ),
    //                   // const SizedBox(height: 10),
    //                   CustomText(
    //                     text:
    //                     transport,
    //                       fontSize: 16,
    //                       fontWeight: FontWeight.w800,
    //                       color: isSelected ? Colors.white : Colors.black,
    //                   ),
    //                 ],
    //               ),
    //             ),
    //           );
    //         },
    //       ),
    //       const SizedBox(height: 100),
    //     ],
    //   ),
    //       ),
    // );
  }
}
