
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pannable_rating_bar/flutter_pannable_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../controller/RatingController.dart';
import '../../model/RatingModel.dart';
import '../../widgets/AppColors.dart';
import '../../widgets/CustomButton.dart';
import '../../widgets/CustomText.dart';
import '../../widgets/Strings.dart';
import 'ReviewCard.dart';


class RatingScreen extends StatefulWidget {
  var ratingId;
  String? orderId;
  RatingScreen(this.ratingId, this.orderId, {super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CupertinoColors.white,
      child:  GetBuilder(
          init: RatingController(widget.ratingId),
          builder:  (controller) {
            return Scaffold(
              appBar: AppBar(
                elevation: 2,
                shadowColor: Colors.grey.withOpacity(0.2),
                surfaceTintColor: AppColors.whiteColor,
                backgroundColor: AppColors.whiteColor,
                toolbarHeight: 80,
                leading: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: const Icon(
                      CupertinoIcons.back,
                      size: 24,
                    )),
                centerTitle: true,
              ),

              body: Obx(()=> Skeletonizer(
                  enabled: controller.isLoading.value,
                  child: ratingCard(controller.isLoading.value?RxList.from([RatingData.fromJson({"":""})]):controller.reviewList),
                ),
              ),
            );
          }),
    );
  }

  String formatDate(DateTime? createdAt) {
    String dateString = "2024-05-23 16:50:30.517Z";
    DateTime dateTime = DateTime.parse(dateString.toString());
    String formattedDate = DateFormat('MMMM d, yyyy').format(dateTime!);
    setState(() {});
    return "      $formattedDate";
  }

  ratingCard(RxList<RatingData> reviewList) {
    return reviewList.isNotEmpty?Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          const SizedBox(height: 10,),
          const CustomText(
            text: "  Rating&Reviews",
            fontWeight: FontWeight.w700,
            fontSize: 34,
            color: AppColors.blackColor,
          ),
          const SizedBox(height: 10,),
          Column(
              children:
              reviewList.map((item){
                return Column(
                  children: [
                    SizedBox(
                      height: 110,
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                        title: Wrap(
                          direction: Axis.vertical,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomText(
                                    text:item.rating!=null?item.rating!.toDouble().toString():"0.0",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 45,
                                    color: AppColors.blackColor,
                                  ),
                                  CustomText(
                                      text: "${reviewList.length} ratings",
                                      fontSize: 12, color: Colors.grey),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 150,
                              width: MediaQuery.of(context).size.width/1.5,
                              child: ListView.builder(
                                physics:const BouncingScrollPhysics(),
                                reverse: true,
                                // scrollDirection: Axis.horizontal,
                                itemCount: item.ratingCount?.length,
                                itemBuilder: (context, index) {
                                  var ratingCount = item.ratingCount?[index];
                                  return Row(
                                    children: [
                                      PannableRatingBar(
                                        // direction: Axis.vertical,
                                        verticalDirection: VerticalDirection.down,
                                        rate: double.parse("${4 - index}".toString()),
                                        items: List.generate(
                                          5,
                                              (index) => const RatingWidget(
                                            selectedColor: Colors.transparent,
                                            unSelectedColor: Color(0XFFffbf00),
                                            child: Icon(
                                              Icons.star,
                                              size: 16,
                                            ),
                                          ),
                                        ),
                                        onChanged: (value) {
                                          // the rating value is updated on tap or drag.
                                        },
                                      ),
                                      const SizedBox(width: 10), // Gap between loading indicator and number
                                      SizedBox(
                                        width: 125,
                                        child: LinearProgressIndicator(
                                          minHeight: 8,
                                          color: Colors.red.shade700,
                                          backgroundColor: Colors.transparent,
                                          borderRadius: BorderRadius.circular(10),
                                          value: ((1.0+ratingCount!.count!.toInt()).toDouble() ?? 0) / 10,

                                        ),
                                      ),
                                      const SizedBox(width: 10), // Gap between loading indicator and number
                                      CustomText(
                                        text:ratingCount?.count?.toString() ?? '0',
                                        fontSize: 14,
                                        color: Colors.black.withOpacity(0.8),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox( height: 15,),
                    ListTile(
                      tileColor: Colors.white,
                      title: CustomText(
                        text: "${widget.ratingId!.length} reviews",
                        fontWeight: FontWeight.w600,
                        fontSize: 24,
                        color: AppColors.blackColor,
                      ),
                      trailing: Checkbox(value: false, onChanged: (v) {}),
                    ),
                    Container(
                      color: Colors.white,
                      padding: const EdgeInsets.all(20),
                      child: Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets
                                .all(5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape
                                  .rectangle,
                              border: Border.all(
                                  color: Colors.grey
                                      .shade400
                                      .withOpacity(
                                      0.1),
                                  // set border color
                                  width: 1.5),
                              borderRadius: const BorderRadius
                                  .all(
                                  Radius.circular(
                                      10.0)),
                              boxShadow: <BoxShadow>[
                                BoxShadow(
                                  color: Colors
                                      .black12
                                      .withOpacity(
                                      0.1),
                                  spreadRadius: 5,
                                  blurRadius: 40.0,
                                  offset: const Offset(
                                      0.0, 0.0),
                                ),
                              ],
                            ),
                            margin: const EdgeInsets.symmetric(
                                horizontal: 15,vertical: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ListTile(
                                  title:                                   Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      CustomText(
                                        text: item.user?.name?.toString() ?? 'User',  // Provide a default value
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,),
                                      CustomText(
                                        text: item.createdAt != null
                                            ? DateFormat('MMMM d, yyyy').format(DateTime.parse(item.createdAt.toString()))
                                            : '',  // Provide a fallback text for null value
                                        fontWeight: FontWeight.w200,
                                        fontSize: 10,
                                      ),

                                    ],
                                  ),
                                  subtitle: PannableRatingBar(
                                    alignment: WrapAlignment.start,
                                    rate: item.rating!=null?double.parse("${item.rating}".toString()):4,
                                    items: List.generate(
                                      5,
                                          (index) => RatingWidget(
                                        unSelectedColor: Colors.grey,
                                        selectedColor: const Color(0XFFffbf00),
                                        child: Icon(
                                          Icons.star,
                                          size: 14,
                                        ),
                                      ),
                                    ),
                                    onChanged: (value) {
                                      // the rating value is updated on tap or drag.
                                    },
                                  ),

                                ),
                                ListTile(
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 0),
                                  minVerticalPadding: 0,
                                  title: CustomText(text: item.comment.toString(),
                                    fontSize: 14,fontWeight: FontWeight.w400,
                                    align: TextAlign.left,),
                                  // trailing: Padding(
                                  //   padding: const EdgeInsets.only(top: 20.0),
                                  //   child: TextButton.icon(icon:Icon(Icons.thumb_up,color: Colors.grey.shade400,), onPressed: () {  }, label: CustomText(text: "Helpful!",color: Colors.grey.shade300,),),
                                  // ),
                                )
                              ],
                            ),
                          ),
                          item.user!=null?ClipRRect(
                            borderRadius: BorderRadius.circular(50),
                            child: Image.network(
                              Strings.imageUrl +
                                  item.user!.image.toString(),
                              height: 30,
                              width: 30,
                            ),
                          ):const SizedBox(
                            height: 30,
                            width: 30,
                          ),
                        ],
                      ),
                    )
                  ],
                );
              }).toList()
          ),
          const SizedBox(height: 20,),
        ]
    ):Center(child: Container(color: Colors.white,
        height: MediaQuery.of(context).size.height,
        alignment: Alignment.center,
        child: Container(
          // margin:const EdgeInsets.symmetric(horizontal: 40),
          decoration:const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.all(
                Radius.circular(10.0)),
          ),
          child: ListTile(
              title: SizedBox(height: 150,
                child: Column(
                  children: [
                    Container(
                      // width: 250,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.rectangle,
                        border: Border.all(
                            color: Colors.amber.shade400.withOpacity(0.4), // set border color
                            width: 1.5),
                        borderRadius: const BorderRadius.all(
                            Radius.circular(10.0)),
                        boxShadow:  <BoxShadow>[
                          BoxShadow(
                            color: Colors.amber.withOpacity(0.5),
                            blurRadius: 0.0,
                            offset: const Offset(0.0, 0.0),
                          ),
                        ],
                      ),
                      margin: const EdgeInsets.symmetric(
                          horizontal: 0,vertical: 6),
                      child: Row(

                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (index) => GestureDetector(
                          onTap: () {},
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Icon(
                              index<4 ? Icons.star : Icons.star,
                              color: index < 4 ?Colors.amber:Colors.grey.withOpacity(0.5),
                              size: 40,
                            ),
                          ),
                        )),
                      ),
                    ),
                    const CustomText(text: "Customer Rating!",
                      fontSize: 50,
                      align: TextAlign.center,
                      fontWeight: FontWeight.w500,),
                  ],
                ),
              ),
            subtitle: const CustomText(text: "No Rating Available Yet",align: TextAlign.center,),
          ),
        )));
  }
}
