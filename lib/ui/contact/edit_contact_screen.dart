import 'package:base_flutter/ui/code_verification/code_verification_screen.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:flutter/material.dart';

import '../common/app_input_field.dart';

class EditContactScreen extends StatefulWidget {
  const EditContactScreen({super.key});

  @override
  State<EditContactScreen> createState() => _EditContactScreenState();
}

class _EditContactScreenState extends State<EditContactScreen> {
  final phoneController = TextEditingController();
  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    phoneController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    setState(() {
      isButtonEnabled = phoneController.text.trim().isNotEmpty;
    });
  }

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              height: 32,
              width: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromRGBO(241, 241, 248, 1),
              ),
              child: const Center(
                child: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
            ),
          ),
        ),
        title: const TextView(
          text: "EDIT",
          size: 16,
          weight: FontWeight.w500,
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  AppInputField(
                    label: 'Phone Number',
                    hint: 'Enter new phone number',
                    controller: phoneController,
                    prefixText: '+44 |', // Fixed prefix
                    isRequired: true,
                    keyboardType: TextInputType.number,
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            minimum: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: AppButton(
              text: "VERIFY",
              height: 56,
              width: double.infinity,
              onPressed: isButtonEnabled ? () {
                // Add your verification logic here
                Navigator.push(context, MaterialPageRoute(builder: (context)=>CodeVerificationScreen()));
              } : null,
            ),
          ),
        ],
      ),
    );
  }
}
