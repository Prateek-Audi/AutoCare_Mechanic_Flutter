import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mechanic/screens/order_history/genrate_bill.dart';
import 'package:mechanic/widgets/CustomButton.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../controller/home_controller.dart';
import '../../model/history_model.dart';
import '../../widgets/AppColors.dart';
import '../../widgets/AppImage.dart';
import '../../widgets/CustomText.dart';
import '../../widgets/Dimensions.dart';
import '../../widgets/Strings.dart';
import '../../widgets/utils.dart';

class BookingDetails extends StatefulWidget {
  HistoryData details;
  String tab;
  BookingDetails({super.key, required this.details, required this.tab});

  @override
  State<BookingDetails> createState() => _BookingDetailsState();
}

class _BookingDetailsState extends State<BookingDetails> {
  var controller=Get.put(HomeController());
  bool isEdit=false,isGenerating=false;
  late List<TextEditingController> sparePartControllers;
  late List<TextEditingController> serviceChargeControllers;

  @override
  void initState() {
    super.initState();
    _requestStoragePermission();
    // Initialize controllers for each field
    sparePartControllers = widget.details.vehicleService
        .map((data) => TextEditingController(text: data.sparePartCharge.toString()))
        .toList();

    serviceChargeControllers = widget.details.vehicleService
        .map((data) => TextEditingController(text: data.serviceCharge.toString()))
        .toList();
  }

  Future<bool> _requestStoragePermission() async {
    if (Platform.isAndroid) {
      final info = await DeviceInfoPlugin().androidInfo;
      final sdkInt = info.version.sdkInt;

      if (sdkInt >= 33) {
        // No runtime permission needed to write to Downloads from app
        return true;
      } else if (sdkInt >= 30) {
        return await Permission.manageExternalStorage.request().isGranted;
      } else {
        return await Permission.storage.request().isGranted;
      }
    }
    return true;
  }

  @override
  void dispose() {
    // Dispose controllers
    for (var controller in sparePartControllers) {
      controller.dispose();
    }
    for (var controller in serviceChargeControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void updateAndPrintData() {
    bool isValid = true;

    for (int i = 0; i < widget.details.vehicleService.length; i++) {
      final spareText = sparePartControllers[i].text.trim();
      final serviceText = serviceChargeControllers[i].text.trim();

      final spare = int.tryParse(spareText) ?? 0;
      final service = int.tryParse(serviceText) ?? 0;

      if (spare == 0 && service == 0) {
        isValid = false;
        Utils.showToast('Row ${i + 1}: Enter a value greater than 0 for Spare Part or Service Charge');
        break;
      }

      // Assign parsed values to model
      widget.details.vehicleService[i].sparePartCharge = spare;
      widget.details.vehicleService[i].serviceCharge = service;
    }

    if (!isValid) return;

    // Debug print values
    for (var item in widget.details.vehicleService) {
      debugPrint("data-- Spare: ${item.sparePartCharge}, Service: ${item.serviceCharge}");
    }

    // Proceed with API update
    controller.updateData(widget.details.id, widget.details.vehicleService, widget.details.bookingType);
    setState(() {
      isEdit=false;
    });
  }


  @override
  Widget build(BuildContext context) {
    var controller=Get.put(HomeController());
    return Container(
      color: AppColors.whiteColor,
      child: Scaffold(
        backgroundColor: Colors.white,
          appBar:  AppBar(
            shadowColor: Colors.grey.withOpacity(0.2),
            surfaceTintColor: AppColors.whiteColor,
            backgroundColor: AppColors.whiteColor,
            toolbarHeight: 80,
            elevation: 5,
            title:  const CustomText(text: "Booking Details",
              // fontWeight: FontWeight.w500,
              fontSize: 18,
              color: AppColors.blackColor,),
            leading: IconButton(onPressed: (){
              Navigator.pop(context);
            }, icon: const Icon(CupertinoIcons.back,size: 24,)),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.only(left: 10, right: 10, bottom: 50),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Brand + Created Date
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            text: widget.details.vehicleDetails?.vehicleModel?.vehicleBrand?.name
                                ?.toUpperCase() ??
                                "",
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: AppColors.blackColor,
                          ),
                          CustomText(
                            text: widget.details.createdAt != null
                                ? DateFormat("dd-MM-yyyy hh:mm a").format(
                                DateTime.parse(widget.details.createdAt.toString()).toLocal())
                                : "",
                            fontWeight: FontWeight.w400,
                            fontSize: 10,
                            align: TextAlign.end,
                            color: Colors.grey.shade600,
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      /// Vehicle Model + Year + Fuel
                      Row(
                        children: [
                          if (widget.details.vehicleDetails?.vehicleModel?.name != null)
                            CustomText(
                              text: "Model: ${widget.details.vehicleDetails?.vehicleModel?.name}",
                              fontSize: 12,
                              color: Colors.grey.shade700,
                            ),
                          const SizedBox(width: 12),
                          if (widget.details.vehicleDetails?.manufacturerYear != null)
                            CustomText(
                              text: "Year: ${widget.details.vehicleDetails?.manufacturerYear}",
                              fontSize: 12,
                              color: Colors.grey.shade700,
                            ),
                          const SizedBox(width: 12),
                          // if (widget.details.vehicleDetails?. != null)
                          //   CustomText(
                          //     text: "Fuel: ${widget.details.vehicleDetails?.fuelType}",
                          //     fontSize: 12,
                          //     color: Colors.grey.shade700,
                          //   ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      /// Registration No + Status
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            text: widget.details.vehicleDetails?.registrationNumber ?? "N/A",
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade500,
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.greenLight.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: CustomText(
                              text: widget.details.invoice!=null?"Completed":widget.details.bookingStatus?.capitalizeFirst ?? "",
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.greenLight,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      /// Order No + Booking Type
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (widget.details.orderNumber != null)
                            CustomText(
                              text: "Order #: ${widget.details.orderNumber}",
                              fontSize: 12,
                              color: Colors.grey.shade700,
                            ),
                          if (widget.details.bookingType != null)
                            CustomText(
                              text: "Booking: ${widget.details.bookingType}",
                              fontSize: 12,
                              color: Colors.grey.shade700,
                            ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      /// Booking Rating (if available)
                      if (widget.details.comment != null)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const CustomText(
                              text: "Service Rating",
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                            const SizedBox(height: 8),
                            RatingBar.builder(
                              initialRating: double.parse(widget.details.rating ?? "0") ,
                              minRating: 1,
                              direction: Axis.horizontal,
                              allowHalfRating: true,
                              itemCount: 5,
                              itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                              itemBuilder: (context, _) => const Icon(
                                Icons.star,
                                color: Colors.amber,
                              ),
                              onRatingUpdate: (double value) {  },
                            ),
                            const SizedBox(height: 10),
                            if (widget.details.comment != null && widget.details.comment!.isNotEmpty)
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomText(text: "${widget.details.comment}", fontSize: 12,fontWeight: FontWeight.w600,align: TextAlign.left),
                                  CustomText(text: "\nBy ${widget.details.user?.firstName?.capitalizeFirst} ${widget.details.user?.lastName?.capitalizeFirst}", fontSize: 10,align: TextAlign.right,),
                                ],
                              ),
                          ],
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                Visibility(
                  visible: widget.details.invoice!=null&&widget.details.isInvoiceGenerated,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      const CustomText(
                        text: "Invoice",
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade400),
                        ),
                        height: MediaQuery.of(context).size.height * 0.55,
                        child: SfPdfViewer.network(
                          Strings.imageUrl + widget.details.invoice.toString(),
                          canShowScrollHead: true,
                          canShowScrollStatus: true,
                          pageSpacing: 8,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20,),
                // Editable Container
                Visibility(
                  visible: widget.details.invoice==null ,
                  child: Container(
                    height: MediaQuery.sizeOf(context).height / 2,
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey[200]!,
                          spreadRadius: 5,
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Visibility(
                          visible: widget.tab!="Cancelled",
                          child: IconButton(
                            padding: const EdgeInsets.all(5),
                            onPressed: () => setState(() => isEdit = !isEdit),
                            icon: Image.asset("assets/icons/edit.png", height: 24, width: 24),
                          ),
                        ),

                        // Service list
                        Expanded(
                          child: ListView.builder(
                            itemCount: widget.details.vehicleService.length,
                            itemBuilder: (context, index) {
                              var data = widget.details.vehicleService[index];
                              return buildServiceItem(context, data, index);
                            },
                          ),
                        ),
                        const SizedBox(height: 20),

                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Update Button
                Visibility(
                  visible: widget.tab!="Cancelled" && !widget.details.isInvoiceGenerated,
                  child: Column(
                    children: [
                      Obx(() => controller.isUpdating.value
                          ? const Center(child: SizedBox(height:30,width:30,child: CircularProgressIndicator()))
                          :Align(
                        alignment: Alignment.center,
                        child: MaterialButton(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                            side: const BorderSide(color: AppColors.primary, width: 0.5),
                          ),
                          onPressed: updateAndPrintData,
                          child:  const CustomText(
                            text: "Update Service",
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )),

                      // Generate Invoice Button
                      Visibility(
                        visible: widget.details.isUserAccepted && !widget.details.isInvoiceGenerated,
                        child: isGenerating
                            ? const Center(child: SizedBox(height:30,width:30,child: CircularProgressIndicator()))
                            : Align(
                          alignment: Alignment.center,
                          child: MaterialButton(
                            color: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                              side: const BorderSide(color: Colors.white, width: 0.5),
                            ),
                            onPressed: () {
                              setState(() => isGenerating = true);
                              Future.delayed(const Duration(seconds: 2)).then((_) {
                                setState(() => isGenerating = false);
                              });
                              requestStoragePermission().then((onValue){
                                var totalAmount = getTotal(sparePartControllers, serviceChargeControllers);
                                generateInvoice(
                                  widget.details,
                                  generateInvoiceId(prefix: "INV", suffix: ""),
                                  totalAmount,
                                );
                              });

                            },
                            child: const CustomText(
                              text: "Generate Invoice",
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          )
      ),
    );
  }

  String generateInvoiceId({String prefix = '', String suffix = '', int length = 8}) {

    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    final randomString = List.generate(length, (index) => characters[random.nextInt(characters.length)]).join();

    // Combine prefix, random string, and suffix
    final timestamp = DateTime.now().millisecondsSinceEpoch.toString(); // Optional for uniqueness
    return '$prefix$randomString-$timestamp$suffix';
  }

  double getTotal(List<TextEditingController> sparePartControllers, List<TextEditingController> serviceChargeControllers) {
    // Sum up spare part totals
    double sparePartTotal = sparePartControllers.fold(0.0, (sum, controller) {
      double value = double.tryParse(controller.text) ?? 0.0;
      return sum + value;
    });

    // Sum up service charge totals
    double serviceChargeTotal = serviceChargeControllers.fold(0.0, (sum, controller) {
      double value = double.tryParse(controller.text) ?? 0.0;
      return sum + value;
    });
      controller.isGenerating.value=false;
    return sparePartTotal + serviceChargeTotal;
  }


  Future<void> checkAndRequestStoragePermission() async {
    await Permission.storage.request();
    var status = await Permission.storage.status;

    if (!status.isGranted) {
      // Request the permission
      status = await Permission.storage.request();
      if (status.isGranted) {
        print("Storage permission granted.");

      } else {
        print("Storage permission denied.");
      }
    } else {
      print("Storage permission already granted.");
    }
  }

  Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      if (await Permission.storage.request().isGranted) return true;

      if (await Permission.manageExternalStorage.isGranted) return true;

      // Try requesting manageExternalStorage if API >= 30
      final status = await Permission.manageExternalStorage.request();
      return status.isGranted;
    }
    return true;
  }
  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    required double width,
  }) {
    return SizedBox(
      width: width,
      child: TextFormField(
        enabled: isEdit,
        controller: controller,
        keyboardType: TextInputType.number,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter a value';
          }
          final number = double.tryParse(value);
          if (number == null || number == 0) {
            return 'Value cannot be zero';
          }
          return null;
        },
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.grey.withOpacity(0.2),
          labelText: label,
          labelStyle: const TextStyle(fontSize: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.white),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.white),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget buildServiceItem(BuildContext context, VehicleService data, int index) {
    return Column(
      children: [
        ListTile(
          title: CustomText(
            text: "  ${data.vehicle?.name ?? ""}",
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: AppColors.blackColor,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            buildTextField(
              controller: sparePartControllers[index],
              label: "Spare Part Charge",
              width: MediaQuery.sizeOf(context).width / 2,
            ),
            buildTextField(
              controller: serviceChargeControllers[index],
              label: "Service Charge",
              width: MediaQuery.sizeOf(context).width / 3,
            ),
          ],
        ),
      ],
    );
  }
}
