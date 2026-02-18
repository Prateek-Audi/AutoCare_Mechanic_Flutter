import 'dart:ui';

import 'package:mechanic/screens/uploadDoc/upload_doc.dart';
import 'package:mechanic/widgets/CustomButton.dart';
import 'package:mechanic/widgets/CustomText.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../widgets/AppColors.dart';
import '../../widgets/Strings.dart';
import '../../widgets/custom_appBar.dart';

class MyDocument extends StatefulWidget {
  const MyDocument({super.key});

  @override
  State<MyDocument> createState() => _MyDocumentState();
}

class _MyDocumentState extends State<MyDocument> {
  final GlobalKey<ScaffoldState> key = GlobalKey(); // Create a key

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(preferredSize: Size(MediaQuery.of(context).size.width, 80), child:  CustomAppBar(globalKey: key,)),
      floatingActionButton: CustomButton(cornerRadius: 15,
        height: 50,
        textStyle: const TextStyle(
          color: AppColors.whiteColor,
        ),
        backgroundColor: Theme.of(context).primaryColor,
        onPressed: () {

        },
        title: Strings.saveChange.toUpperCase(),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomButton(cornerRadius: 15,
              height: 80,
              paddingTop: 25,
              alignment: MainAxisAlignment.start,
              textStyle: const TextStyle(
                color: AppColors.whiteColor,
              ),
              leadingIcon: Padding(
                padding: const EdgeInsets.only(left: 20.0,right: 10),
                child: Image.asset("assets/icons/doc.png",height: 30,),
              ),
              backgroundColor: Theme.of(context).primaryColor,
              onPressed: () {

              },
              title: Strings.myDoc.toUpperCase(),
            ),

            getButton(Strings.rcDoc,true),
            getButton(Strings.puc,true),
            getButton(Strings.drivingLicence,true),
            getButton(Strings.insurance,false),
            getButton(Strings.rtoTax,false),
          ],
        ),
      ),
    );
  }

  getButton(text,isChange) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: BorderSide(color: Theme.of(context).primaryColor),
        ),
        trailing: Container(
          width: 150,
          padding: const EdgeInsets.all(8),
        child: isChange?Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CustomText(text: Strings.change,color: Theme.of(context).primaryColor,fontWeight: FontWeight.w700,fontSize: 13,),
            Icon(Icons.check,color: Theme.of(context).primaryColor,)
          ],
        ):SizedBox(),),
        // cornerRadius: 15,
        // height: 80,
        // paddingTop: 25,
        // elevation: 1,
        // alignment: MainAxisAlignment.start,
        // borderColor: Theme.of(context).primaryColor,
        // textStyle: const TextStyle(
        //     color: Colors.black54,
        //     fontWeight: FontWeight.w500,
        //     fontSize: 13
        // ),
        // trailing:  isChange?Padding(
        //   padding: const EdgeInsets.only(left: 20.0,right: 20),
        //     child: Row(
        //       children: [
        //         CustomText(text: Strings.change,color: Theme.of(context).primaryColor,fontWeight: FontWeight.w700,fontSize: 13,),
        //         Icon(Icons.check,color: Theme.of(context).primaryColor,)
        //       ],
        //     ),
        // ):Container(
        //   width: 150,
        //   padding: const EdgeInsets.only(left: 20.0,right: 20),
        //   //   child: Row(
        //   //     children: [
        //   //       CustomText(text: Strings.change,color: Theme.of(context).primaryColor,fontWeight: FontWeight.w700,fontSize: 13,),
        //   //       Icon(Icons.check,color: Theme.of(context).primaryColor,)
        //   //     ],
        //   //   ),
        // ),
        // backgroundColor: CupertinoColors.white,
        onTap: () {
          Get.to(()=>UploadDocScreen());
        },
        leading:CustomText(text: "        $text".toUpperCase(), color: Colors.black54,
            fontWeight: FontWeight.w500,
            fontSize: 13),
      ),
    );
  }
}
