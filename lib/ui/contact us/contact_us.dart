import 'package:base_flutter/constants/strings.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/app_droup_down_field.dart';
import 'package:base_flutter/ui/common/app_input_field.dart';
import 'package:flutter/material.dart';

import '../common/text_view.dart';

class ContactUs extends StatefulWidget {
  const ContactUs({super.key});

  @override
  State<ContactUs> createState() => _ContactUsState();
}

class _ContactUsState extends State<ContactUs> {
  final fullNameController=TextEditingController();
  final emailController=TextEditingController();
  final messageController=TextEditingController();
  final preferenceOptions = ['Feedback'];
  String? selectedPreference;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          leading: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const CircleAvatar(
                backgroundColor: Color(0xFFF1F1F8),
                radius: 16,
                child: Icon(Icons.arrow_back_ios, size: 16, color: Colors.black),
              ),
            ),
          ),
          title: TextView(text: "CONTACT ADMIN",size: 16,weight: FontWeight.w500,)
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 30,
            ),
            AppInputField(
              label: 'Full Name',
              hint: 'Enter First Name',
              controller: fullNameController,
              isRequired: true,
            ),SizedBox(
              height: 10,
            ),
            AppInputField(
              label: 'Email Address',
              hint: 'Enter email address',
              controller: emailController,
              isRequired: true,
            ),
            SizedBox(
              height: 10,
            ),
            AppDropdownField(
              label: 'Subject',
              hint: 'Select Subject',
              items: preferenceOptions,
              value: selectedPreference,
              onChanged: (val) => setState(() => selectedPreference = val),
            ),
            SizedBox(
              height: 10,
            ),
            AppInputField(
              label: 'Message',
              hint: 'Enter message',
              controller: messageController,
              isRequired: true,
              maxLines: 4,
            ),
            SizedBox(
              height: 200,
            ),
            AppButton(
              text: "SEND MESSAGE",
              height: 56,
              width: double.infinity,
              onPressed:  () {
                // Add your verification logic here
              } ,
            ),
          ],
        ),
      ),
    );
  }
}
