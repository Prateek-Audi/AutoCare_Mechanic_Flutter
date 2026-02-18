import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../controller/history_controller.dart';
import '../../controller/home_controller.dart';
import '../../model/history_model.dart';
import '../../widgets/AppColors.dart';
import '../../widgets/AppImage.dart';
import '../../widgets/CustomButton.dart';
import '../../widgets/CustomText.dart';
import '../../widgets/Strings.dart';
import '../../widgets/utils.dart';
import 'booking_details.dart';


class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _OrderHistoryState();
}

class _OrderHistoryState extends State<BookingScreen> {
  var controller = Get.put(HistoryController('pending'));

  @override
  void initState() {
    setState(() {
      controller.tab= "pending";
    });
    // controller.orderList.clear();
    controller.onInit();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DefaultTabController(
        length: 3,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                pinned: false,
                floating: false,
                snap: false,
                toolbarHeight: 50,
                centerTitle: true,
                elevation: 10,
                automaticallyImplyLeading: false,
                bottom: PreferredSize(
                  preferredSize: Size(MediaQuery.sizeOf(context).width, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TabBar(
                        onTap: (value) {
                          setState(() {
                            controller.isLoading.value = true;
                            controller.tab=value == 0
                                ? "pending"
                                : value == 1
                                ? "active"
                                :value == 2? "cancelled"
                                :"completed" ;
                          });

                          controller.fetchBookingData(controller.tab,isFirstLoad: true);
                        },
                        labelColor: CupertinoColors.white,
                        padding: EdgeInsets.zero,
                        overlayColor: const WidgetStatePropertyAll(CupertinoColors.white),
                        indicatorSize: TabBarIndicatorSize.label,
                        indicatorPadding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                        dividerColor: Colors.transparent,
                        indicator: BoxDecoration(
                          color: AppColors.primary,
                          border: Border.all(
                              color: Colors.grey.shade400
                                  .withOpacity(0.1), // set border color
                              width: 1.5),
                          borderRadius: const BorderRadius.all(Radius.circular(50.0)),
                          boxShadow: <BoxShadow>[
                            BoxShadow(
                              color: Colors.black12.withOpacity(0.1),
                              blurRadius: 1.0,
                              offset: const Offset(0.0, 0.0),
                            ),
                          ],
                        ),
                        tabs: const [
                          Tab(text: '     Pending     '),
                          Tab(text: '     Active     '),
                          Tab(text: '     Cancelled     '),
                          // Tab(text: 'Completed'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

            ];
          },
          body: TabBarView(
            physics: const NeverScrollableScrollPhysics(),
            children: [
              DeliveredTab(tab: "Pending"),
              DeliveredTab(
                tab: "Active",
              ),
              DeliveredTab(
                tab: "Cancelled",
              ),
              // DeliveredTab(
              //   tab: "Completed",
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class DeliveredTab extends StatelessWidget {
  String tab;
  DeliveredTab({super.key, required this.tab});
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: GetBuilder<HistoryController>(
        init: HistoryController(tab.toLowerCase()),
        builder: (controller) {
          _scrollController.addListener(() {
            if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 100 &&
                !controller.isMoreLoading.value &&
                controller.hasMoreData.value) {
              controller.fetchBookingData(tab.toLowerCase(), isFirstLoad: false);
            }
          });

          return Obx(() => Skeletonizer(
            enabled: controller.isLoading.value,
            child: controller.isLoading.value
                ? ListView.builder(
              itemCount: 5,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return orderWidget(HistoryData.fromJson({"": ""}), context, controller, tab, index);
              },
            )
                : controller.historyData.isNotEmpty
                ? ListView.builder(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(),
              itemCount: controller.historyData.length + (controller.isMoreLoading.value ? 1 : 0),
              itemBuilder: (context, index) {
                if (index < controller.historyData.length) {
                  final data = controller.historyData[index];
                  return orderWidget(data, context, controller, tab, index);
                } else {
                  return const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
              },
            )
                : const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.hourglass_empty_rounded, size: 50),
                  ListTile(
                    title: CustomText(
                      text: "No Services!",
                      fontSize: 20,
                      align: TextAlign.center,
                      fontWeight: FontWeight.w500,
                    ),
                    subtitle: CustomText(
                      maxLine: 2,
                      align: TextAlign.center,
                      text: "You have no service history.\nIt's never too late to start booking service :)",
                      fontSize: 10,
                    ),
                  )
                ],
              ),
            ),
          ));
        },
      ),
    );
  }

  Widget orderWidget(HistoryData data, BuildContext context, HistoryController controller, String tab, int index) {
    var controllerHome = Get.put(HomeController());

    return Container(
      // width: 100,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.rectangle,
        border: Border.all(
            color: Colors.grey.shade400.withOpacity(0.1), // set border color
            width: 1.5),
        borderRadius: const BorderRadius.all(Radius.circular(5.0)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black12.withOpacity(0.1),
            blurRadius: 5.0,
            offset: const Offset(0.0, 5.0),
          ),
        ],
      ),
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      width: MediaQuery
          .of(context)
          .size
          .width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Wrap(
                direction: Axis.horizontal,
                spacing: 20,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  CustomText(text: "${index+1}"),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(AppImages.splashIcon
                      ,height: 20,),
                  ),
                  CustomText(
                    text: data.vehicleDetails?.vehicleModel?.vehicleBrand!=null?"${data.vehicleDetails?.vehicleModel?.vehicleBrand?.name}":"".capitalizeFirst.toString(),
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    maxLine: 2,
                    overflow: TextOverflow.ellipsis,
                    color: AppColors.blackColor,
                  ),
                ],
              ),
              SizedBox(width: 10,),
              Expanded(
                child: CustomText(
                  text: data.createdAt != null
                      ? DateFormat("dd-MM-yyyy hh:mm a")
                      .format(DateTime.parse(data.createdAt.toString()).toLocal())
                      : "",
                  fontWeight: FontWeight.w400,
                  fontSize: 10,
                  align: TextAlign.end,
                  color: Colors.grey.shade400,
                ),
              ),

            ],
          ),

          const SizedBox(
            height: 5,
          ),

          SizedBox(
            height: 25,
            child: Row(
              children: [
                CustomText(
                  text: "Name    ",
                  align: TextAlign.start,
                  maxLine: 2,
                  fontSize: 14,
                  color: Theme.of(context).disabledColor,
                ),
                const SizedBox(width: 10,),
                CustomText(
                  text: (data.user?.firstName?.capitalizeFirst??"User").toString(),
                  align: TextAlign.start,
                  maxLine: 2,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ],
            ),
          ),
          SizedBox(
            child: Row(
              children: [
                CustomText(
                  text: "Address",
                  align: TextAlign.start,
                  maxLine: 2,
                  fontSize: 14,
                  color: Theme.of(context).disabledColor,
                ),
                const SizedBox(width: 10,),
                Expanded(
                  child: CustomText(
                    text: "${data.user?.address?.capitalizeFirst??"NA"}",
                    align: TextAlign.start,
                    maxLine: 2,
                    overflow: TextOverflow.ellipsis,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                margin: const EdgeInsets.all(5),
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Colors.black,
                    width: 2,
                  ),
                  boxShadow: const [
                    const BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const CustomText(
                      text: 'RC No :  ',
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                      align: TextAlign.center,
                    ),

                    CustomText(
                      text: data.vehicleDetails?.registrationNumber?.toUpperCase() ?? 'N/A',
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                      align: TextAlign.center,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: getStatusColor(data.bookingStatus),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: CustomText(
                  text: data.invoice!=null?"Completed":data.bookingStatus?.capitalizeFirst ?? "",
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: getStatusTextColor(data.bookingStatus),
                ),
              )

              // Row(
              //   children: [
              //     CustomText(
              //       text: "Status :".toString(),
              //       fontSize: 12,
              //       fontWeight: FontWeight.w800,
              //     ),
              //     CustomText(
              //       text: " ${data.bookingStatus?.capitalize}".toString(),
              //       fontSize: 12,
              //       fontWeight: FontWeight.bold,
              //       color: AppColors.greenLight,
              //     ),
              //   ],
              // ),

            ],
          ),
          const SizedBox(
            height: 5,
          ),
          tab=="Pending"? Obx(() {
            final isCurrent = controllerHome.clickedIndex.value == index;
            final loadingType = controllerHome.loadingType.value;

            final isAccepting = isCurrent && loadingType == 'accept';
            final isDeclining = isCurrent && loadingType == 'decline';

            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: CustomButton(
                    cornerRadius: 50,
                    height: 36,
                    textStyle: const TextStyle(fontSize: 12),
                    backgroundColor: AppColors.primary,
                    isLoading: isAccepting,
                    onPressed: () {
                      controllerHome.clickedIndex.value = index;
                      controllerHome.loadingType.value = 'accept';

                      controllerHome.confirmRequest(data.id, data.bookingType, 'accept').then((_) {
                        controller.fetchBookingData(tab.toLowerCase());
                        controllerHome.loadingType.value = '';
                      }).then((onValue){
                        controller.onInit();
                      });
                    },
                    title: "Accept",
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    cornerRadius: 50,
                    height: 36,
                    textStyle: const TextStyle(fontSize: 12, color: AppColors.primary),
                    borderColor: AppColors.primary,
                    isLoading: isDeclining,
                    onPressed: () {
                      controllerHome.clickedIndex.value = index;
                      controllerHome.loadingType.value = 'decline';

                      controllerHome.confirmRequest(data.id, data.bookingType, 'decline').then((_) {
                        controller.fetchBookingData(tab.toLowerCase());
                        controllerHome.loadingType.value = '';
                      }).then((onValue){
                        controller.onInit();
                      });
                    },
                    title: "Decline",
                  ),
                ),
              ],
            );
          })
              :Row(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CustomButton(
                  cornerRadius: 50,
                  width: 150,
                  height: 36,
                  textStyle: const TextStyle(
                      fontSize: 12
                  ),
                  borderColor: AppColors.primary,
                  onPressed: () {
                    launchDialer("${data.user?.mobileNo}");
                    // _showOrderDialog(context, controller,data);
                  },
                  leadingIcon: const Icon(Icons.call,color: AppColors.primary,),
                ),
              ),

              Expanded(
                child: CustomButton(
                  cornerRadius: 50,
                  width: 100,
                  height: 36,
                  textStyle: const TextStyle(
                      fontSize: 12
                  ),
                  backgroundColor: AppColors.primary,
                  onPressed: () {
                    Get.to(() => BookingDetails(details: data,tab:tab));
                  },
                  title: Strings.details ,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }
  void launchDialer(String phoneNumber) async {
    final Uri uri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch $phoneNumber';
    }
  }


  _showOrderDialog(context, HistoryController controller,HistoryData data){
    return showDialog(
        context: context,
        builder: (builder) {
          return Material(
            color: Colors.transparent,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 40),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(
                        Radius.circular(20),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(30.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Align(
                            alignment: Alignment.center,
                            child: CustomText(text: 'Incoming Booking',
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 15),
                          CustomText(
                            text: "Car Type - ${data.bookingType}",
                            align: TextAlign.center,
                            maxLine: 2,
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            height: 25,
                            child: ListTile(
                              leading:  CustomText(
                                text: "Name",
                                align: TextAlign.center,
                                maxLine: 2,
                                fontSize: 14,
                                color: Theme.of(context).disabledColor,
                              ),
                              title: CustomText(
                                text: "${data.user?.firstName?.capitalizeFirst}".toString(),
                                align: TextAlign.center,
                                maxLine: 2,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 25,
                            child: ListTile(
                              leading: CustomText(
                                text: "Address",
                                align: TextAlign.center,
                                maxLine: 2,
                                fontSize: 14,
                                color: Theme.of(context).disabledColor,
                              ),
                              title: CustomText(
                                text: "${data.user?.address?.capitalizeFirst}",
                                align: TextAlign.center,
                                maxLine: 2,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 30,),
                          //Buttons
                          Row(
                            children: [

                              Expanded(
                                child: CustomButton(
                                    cornerRadius: 25,
                                    width: MediaQuery
                                        .of(context)
                                        .size
                                        .width /
                                        5,
                                    height: 36,
                                    borderColor:
                                    AppColors.primary,
                                    textStyle: const TextStyle(
                                        color:
                                        AppColors.whiteColor,
                                        fontSize: 14,
                                        fontWeight:
                                        FontWeight.w500),
                                    backgroundColor:
                                    AppColors.primary,
                                    onPressed: () {
                                      Get.back();
                                      Utils.showToast("You order is submitted to cancel order");
                                      // controller.cancelOrder(data.id.toString());
                                    },
                                    title: "   Accept   "),
                              ),
                              Expanded(
                                child: CustomButton(
                                    cornerRadius: 25,
                                    width: MediaQuery
                                        .of(context)
                                        .size
                                        .width /
                                        5,
                                    height: 36,
                                    borderColor:
                                    AppColors.primary,
                                    textStyle: const TextStyle(
                                        color:
                                        AppColors.blackColor,
                                        fontSize: 14,
                                        fontWeight:
                                        FontWeight.w500),
                                    backgroundColor:
                                    AppColors.whiteColor,
                                    onPressed: () {
                                      Get.back();
                                    },
                                    title: "   Decline   "),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        });
  }

  String getSellAmount(List<VehicleService>? vehicleService) {
    var total = 0.0; // Initialize total as a double to accumulate the charges

    // Ensure that the list is not null and iterate through it to calculate the total
    vehicleService?.forEach((element) {
      total += (element.serviceCharge ?? 0.0) + (element.sparePartCharge ?? 0.0);
    });

    // Return the total as a string, ensuring proper formatting (e.g., 2 decimal places)
    return total.toStringAsFixed(2);
  }
  Color getStatusTextColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'confirmed':
      case 'completed':
      case 'active':
        return Colors.green.shade800;
      case 'cancelled':
      case 'rejected':
        return Colors.red.shade800;
      case 'pending':
        return Colors.orange.shade800;
      default:
        return Colors.black87;
    }
  }
  Color getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'confirmed':
      case 'completed':
      case 'active':
        return Colors.lightGreen.shade100;
      case 'cancelled':
      case 'rejected':
        return Colors.red.shade100;
      case 'pending':
        return Colors.orange.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

}
