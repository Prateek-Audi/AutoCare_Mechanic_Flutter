import 'dart:ui';

import 'package:mechanic/widgets/CustomText.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import '../../widgets/AppColors.dart';
import '../../widgets/CustomButton.dart';
import '../../widgets/Strings.dart';

class UploadDocScreen extends StatefulWidget {
  @override
  _UploadDocScreenState createState() => _UploadDocScreenState();
}

class _UploadDocScreenState extends State<UploadDocScreen> {
  File? _image;
  final picker = ImagePicker();

  Future<void> _takePicture() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    setState(() {
      if (pickedFile != null) {
        _image = File(pickedFile.path);
      } else {
        _image = null;
      }
    });
  }

  Future<void> _selectFromGallery() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    setState(() {
      if (pickedFile != null) {
        _image = File(pickedFile.path);
      } else {
        _image = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 2,
        backgroundColor: CupertinoColors.white,
        title: const CustomText(text: 'Upload Image',fontSize: 16,fontWeight: FontWeight.w700,),
        automaticallyImplyLeading: false,
        leading: IconButton(onPressed: (){
          Get.back();
        }, icon: const Icon(CupertinoIcons.back)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // const Text(
            //   'Select Document Type:',
            //   style: TextStyle(fontSize: 18),
            // ),
            // const SizedBox(height: 10),
            // DropdownButtonFormField(
            //   decoration: const InputDecoration(
            //     border: OutlineInputBorder(),
            //     labelText: 'Document Type',
            //   ),
            //   items: const [
            //     DropdownMenuItem(
            //       child: Text('RC'),
            //       value: 'RC',
            //     ),
            //     DropdownMenuItem(
            //       child: Text('Aadhar'),
            //       value: 'Aadhar',
            //     ),
            //     DropdownMenuItem(
            //       child: Text('License'),
            //       value: 'License',
            //     ),
            //     // Add more document types as needed
            //   ],
            //   onChanged: (value) {
            //     // Handle document type selection
            //   },
            // ),
            // const SizedBox(height: 20),
            // const Text(
            //   'Upload Document:',
            //   style: TextStyle(fontSize: 18),
            // ),
            // const SizedBox(height: 10),
            _image != null
                ? Image.file(_image!,
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height/2,)
                : Container(
              alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(20),
                ),
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height/2,
                child: const CustomText(text: 'No image selected')),
            const SizedBox(height: 50,),
            CustomButton(cornerRadius: 15,
              height: 50,
              textStyle: const TextStyle(
                color: AppColors.whiteColor,
              ),
              backgroundColor: Theme.of(context).primaryColor,
              onPressed: () {
                Get.bottomSheet( CupertinoPopupSurface(
                  isSurfacePainted: false,
                  child: Container(
                    height: 250,
                    margin: const EdgeInsets.all(10),
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: CupertinoColors.white.withOpacity(0.1)
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [

                        Container(
                          height: 140,
                          margin: const EdgeInsets.all(10),
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: CupertinoColors.white
                          ),
                          child: Wrap(
                            children: [
                              CustomButton(
                                cornerRadius: 10,
                                onPressed: _selectFromGallery,
                                textStyle: const TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 18
                                ),
                                title: 'Photo Gallery',
                              ),
                              Divider(color: Colors.grey.withOpacity(0.5),),
                              CustomButton(
                                cornerRadius: 10,
                                elevation: 0,
                                onPressed: _takePicture,
                                textStyle: const TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 18
                                ),
                                title: 'Camera',
                              ),
                            ],
                          ),
                        ),

                        Container(
                          height: 70,
                          margin: const EdgeInsets.all(10),
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: CupertinoColors.white
                          ),
                          child: CustomButton(
                            cornerRadius: 10,
                            elevation: 0,
                            onPressed: (){
                              Get.back();
                            },
                            textStyle: const TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.w400,
                                fontSize: 18
                            ),
                            title: 'Cancel',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),);
              },
              title: Strings.upload.toUpperCase(),
            ),
          ],
        ),
      ),
    );
  }
}