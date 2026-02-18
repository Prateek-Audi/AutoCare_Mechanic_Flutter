import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../controller/content_controller.dart';
import '../../model/profile_model.dart';
import '../../widgets/AppColors.dart';
import '../../widgets/CustomButton.dart';

class ContactUsScreen extends StatefulWidget {
  ProfileData data;

  ContactUsScreen({super.key,required this.data});


  @override
  _ContactUsScreenState createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final _formKey = GlobalKey<FormState>();
  var contentController=Get.put(ContentController("contact_us"));
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController messageController = TextEditingController();

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      contentController.submitRequest(messageController.text.trim());
      // ScaffoldMessenger.of(context).showSnackBar(
      //   const SnackBar(
      //     content: Text("Your request has been submitted!"),
      //     backgroundColor: Colors.green,
      //   ),
      // );

      // Clear Fields
      nameController.clear();
      emailController.clear();
      phoneController.clear();
      messageController.clear();
    }
  }
  @override
  void initState() {
    setState(() {
      nameController.text=widget.data.firstName.toString();
      emailController.text=widget.data.email??"".toString();
      phoneController.text=widget.data.mobileNo.toString();

    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contact Us", style: TextStyle(fontWeight: FontWeight.normal))),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTextField(
                  controller: nameController,
                  label: "Full Name",
                  icon: Icons.person,
                  validator: (value) =>
                  value!.isEmpty ? "Name is required" : null,
                ),
                const SizedBox(height: 15),

                _buildTextField(
                  controller: emailController,
                  label: "Email",
                  icon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value!.isEmpty) return "Email is required";
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                      return "Enter a valid email";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),

                _buildTextField(
                  controller: phoneController,
                  label: "Phone Number",
                  icon: Icons.phone,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (value) {
                    if (value!.isEmpty) return "Phone number is required";
                    if (value.length != 10) {
                      return "Enter a valid 10-digit phone number";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),

                _buildTextField(
                  controller: messageController,
                  label: "Describe Your Issue",
                  icon: Icons.message,
                  maxLines: 3,
                  validator: (value) =>
                  value!.isEmpty ? "Issue description is required" : null,
                ),
                const SizedBox(height: 25),

                Obx(()=>
                    CustomButton(cornerRadius: 10,
                      isLoading:contentController.isSubmitting.value ,
                      backgroundColor: AppColors.primary,
                      height: 50,
                      onPressed: _submitForm,
                      elevation: 4,
                      textStyle: const TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                      title: "Submit Request",
                    )
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppColors.primary),
        filled: true,
        fillColor: AppColors.primary.withOpacity(0.1),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Theme.of(context).scaffoldBackgroundColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
      validator: validator,
    );
  }
}
