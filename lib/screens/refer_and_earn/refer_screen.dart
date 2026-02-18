import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../widgets/AppColors.dart';
import '../../widgets/AppImage.dart';
import '../../widgets/CustomButton.dart';
import '../../widgets/CustomText.dart';
import '../../widgets/Strings.dart';

class ReferEarn extends StatelessWidget {
  ReferEarn({super.key});

  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CupertinoColors.white,
      key: _scaffoldKey,
      appBar: AppBar(
        shadowColor: Colors.grey.withOpacity(0.2),
        surfaceTintColor: AppColors.whiteColor,
        backgroundColor: AppColors.whiteColor,
        toolbarHeight: 80,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(CupertinoIcons.back, size: 24),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: Size(MediaQuery.of(context).size.width, 50),
          child: Image.asset(
            AppImages.dasLogo,
            height: 80,
            width: 80,
          ),
        ),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 10),
          CustomText(
            text: "{First Name},",
            fontWeight: FontWeight.w600,
            fontSize: 22,
            align: TextAlign.center,
            color: Theme.of(context).primaryColor,
          ),
          const SizedBox(height: 10),
          const CustomText(
            text: "Refer and Earn",
            fontWeight: FontWeight.w600,
            fontSize: 22,
            align: TextAlign.center,
            color: AppColors.blackColor,
          ),
          const SizedBox(height: 10),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: CustomText(
              text:
              "Copy the link below to refer your friends. Once they login using your referral code you get reward point/cashback toend, as a thank you.\n\n\nIt’s a win-win 🥳",
              fontWeight: FontWeight.w400,
              fontSize: 18,
              maxLine: 10,
              align: TextAlign.center,
              color: AppColors.blackColor,
            ),
          ),
          const SizedBox(height: 30),
          CustomText(
            text: "Share Your Link",
            fontWeight: FontWeight.w600,
            fontSize: 22,
            align: TextAlign.center,
            color: Theme.of(context).primaryColor,
          ),
          const SizedBox(height: 30),
          Container(
            alignment: Alignment.center,
            margin: const EdgeInsets.symmetric(horizontal: 100),
            child: InkWell(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text('Share via social handles!'),
                ));
              },
              child: Image.asset("assets/images/socialLink.png", width: 165,color: Theme.of(context).primaryColor,),
            ),
          ),
          Container(
            height: 150,
            padding: const EdgeInsets.all(10),
            margin: const EdgeInsets.only(top: 40, left: 10, right: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.rectangle,
              border: Border.all(
                color: Theme.of(context).primaryColor,
              ),
              borderRadius: const BorderRadius.all(
                Radius.circular(10.0),
              ),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: Colors.black12.withOpacity(0.1),
                  blurRadius: 0.0,
                  offset: const Offset(0.0, 0.0),
                ),
              ],
            ),
            child: Column(
              children: [
                CustomText(
                  text: "https://the-referral-link.com",
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                  align: TextAlign.center,
                  color: Theme.of(context).primaryColor,
                ),
                CustomButton(
                  cornerRadius: 8,
                  height: 48,
                  paddingTop: 25,
                  textStyle:  const TextStyle(
                    color: AppColors.whiteColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  backgroundColor: Theme.of(context).primaryColor,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text('Link Copied!'),
                    ));
                  },
                  title: Strings.copyLink,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}