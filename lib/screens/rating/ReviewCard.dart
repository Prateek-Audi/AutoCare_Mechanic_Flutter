


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../controller/RatingController.dart';
import '../../widgets/AppColors.dart';
import '../../widgets/CustomButton.dart';
import '../../widgets/CustomText.dart';
import '../../widgets/CustomTextFormField.dart';
import '../../widgets/utils.dart';

class ReviewCard extends StatefulWidget {
  RatingController controller;
  String? orderId;
  ReviewCard({super.key, required this.controller,required this.orderId});

  @override
  ReviewCardState createState() => ReviewCardState();
}

class ReviewCardState extends State<ReviewCard> {
  int _rating = 0;
  final _commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.rectangle,
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Rating Section
              Column(
                children: [
                  // const CustomText(text: 'RATE US !',
                  // fontWeight: FontWeight.w500,
                  // fontSize: 20,),
                  // const SizedBox(width: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: List.generate(5, (index) => GestureDetector(
                      onTap: () {
                        setState(() {
                          _rating = index + 1;
                        });
                      },
                      child: Icon(
                        index < _rating ? Icons.star : Icons.star_border,
                        color: Colors.amber,
                        size: 50,
                      ),
                    )),
                  ),
                ],
              ),
              const SizedBox(height: 16),
          
              // Comment Section
              CustomTextFormField(onClick: () {},
                onTap: false,
                readOnly: false,
                radius: 0,
                labelText: "Write a review",
                hintText: "Write for product review(min 24 characters)",
                inputType: TextInputType.name,
                maxLines: 5,
                textEditingController: _commentController,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.0),
                child: CustomText(text: "Review should have a minimum of three characters and a maximum of 200 characters.*",maxLine: 2,fontSize: 8,),
              ),
              const SizedBox(height: 16),
          
              // Submit Button
              Obx(()=> CustomButton(
                  height: 60,
                  backgroundColor: AppColors.buttonColor,
                  onPressed: () {
                    if (widget.orderId != null) {
                      final commentText = _commentController.text.trim();

                      if (commentText.isNotEmpty&&commentText.length >= 3 && commentText.length <= 200) {
                        setState(() {
                          widget.controller.isEnable.value = true;
                        });
                        widget.controller.createRating(widget.controller.ratingId, _rating, commentText, widget.orderId);
                      } else {
                        final message = commentText.isEmpty
                            ? "No stars picked! Your input means a lot to us!"
                            : "Min 3 words, max 200 characters.";
                        Utils.showToast(message);
                      }
                    } else {
                      Utils.showToast("Rating unavailable. Please complete your purchase first.");
                    }


                    // Submit the review here
                    print('Rating: $_rating');
                    print('Comment: ${_commentController.text}');
                  },
                  isLoading: widget.controller.isEnable.value,
                  cornerRadius: 50,
                  title: 'Submit Review',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}