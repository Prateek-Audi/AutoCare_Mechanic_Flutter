import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mechanic/model/home_model.dart';

import '../model/vehicle_typeModel.dart';
import 'Dimensions.dart';
import 'Strings.dart';
import 'custom_image.dart';

class BannerView1 extends StatefulWidget {
  final List<HomeBanner>? banner;

  const BannerView1({super.key, this.banner});

  @override
  State<BannerView1> createState() => _BannerView1State();
}

class _BannerView1State extends State<BannerView1> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.banner == null || widget.banner!.isEmpty) return const SizedBox();

    final width = MediaQuery.of(context).size.width;

    return Container(
      width: width,
      height: width * 0.45,
      padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CarouselSlider.builder(
            options: CarouselOptions(
              autoPlay: true,
              enlargeCenterPage: true,
              disableCenter: true,
              viewportFraction: 0.95,
              autoPlayInterval: const Duration(seconds: 7),
              onPageChanged: (index, reason) {
                setState(() {
                  currentIndex = index;
                });
              },
            ),
            itemCount: widget.banner!.length,
            itemBuilder: (context, index, _) => InkWell(
              onTap: () {
                // Handle banner tap if needed
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(Dimensions.radiusExtraLarge),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey[200]!,
                      spreadRadius: 1,
                      blurRadius: 5,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                  child: CustomImage(
                    image: '${Strings.imageUrl}${widget.banner![index].image}',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            right: 15,
            bottom: 10,
            child: Row(
              children: List.generate(
                widget.banner!.length,
                    (index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: TabPageSelectorIndicator(
                    backgroundColor: index == currentIndex
                        ? Theme.of(context).cardColor
                        : Theme.of(context).disabledColor.withOpacity(0.2),
                    borderColor: Colors.grey.withOpacity(0.1),
                    size: index == currentIndex ? 7 : 7,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
