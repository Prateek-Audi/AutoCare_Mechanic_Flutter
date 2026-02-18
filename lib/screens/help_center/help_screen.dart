import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/AppImage.dart';
import '../../widgets/CustomText.dart';



List<Map<String, String>> faqList = [
  {
    'question': 'What is the purpose of this app?',
    'answer': 'This app is designed to help users book car washing services and manage their documents.',
  },
  {
    'question': 'How do I book a car washing service?',
    'answer': 'To book a car washing service, simply tap on the "Book Car Washing" option in the drawer menu and follow the prompts.',
  },
  {
    'question': 'What types of documents can I store in the app?',
    'answer': 'You can store any type of document related to your car, such as insurance cards, registration, and maintenance records.',
  },
  {
    'question': 'How do I refer a friend to the app?',
    'answer': 'To refer a friend, tap on the "Refer and Earn" option in the drawer menu and follow the prompts to share your referral link.',
  },
  {
    'question': 'What if I have a question or issue with the app?',
    'answer': 'If you have a question or issue with the app, please visit our Help Center or contact our support team for assistance.',
  },
];

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: CupertinoColors.white,
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            centerTitle: true,
            leading: IconButton(
              icon: Icon(CupertinoIcons.back, size: 24),
              onPressed: () {
                Get.back();
              },
            ),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: ListTile(
                title:  Image.asset(
                  AppImages.dasLogo,
                  height: 80,
                  width: 80,
                ),
                subtitle:   const CustomText(text:
                "Frequently Asked Questions",
                  fontSize: 16,
                  align: TextAlign.center,
                  fontWeight: FontWeight.w600,
                ),),
            ),
            backgroundColor: Colors.white,
            shadowColor: Colors.grey.withOpacity(0.2),
            surfaceTintColor: Colors.white,
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (BuildContext context, int index) {
                // Use your data model here to build widgets
                final data = faqList[index];
                return childWidget(data);
              },
              childCount: faqList.length,
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(
              height: 50, // Adjust the height as needed
            ),
          ),
        ],
      )
    );
  }
  Widget childWidget(Map<String, String> data) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ExpansionTile(
        backgroundColor: CupertinoColors.white,
        collapsedShape:  RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: Colors.grey.withOpacity(0.5),
              width: 1),
        ),
        childrenPadding: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: Colors.grey.withOpacity(0.5),
              width: 1),
        ),
        title: CustomText(text: data['question']!.toString().toUpperCase(),fontSize: 16.0, fontWeight: FontWeight.w500,),
        children: <Widget>[
          CustomText(text: data['answer'].toString(),fontSize: 12.0, fontWeight: FontWeight.w500,maxLine: 5,)],
      ),
    );
  }

}
