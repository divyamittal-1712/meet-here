import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/constants/strings.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/app_droup_down_field.dart';
import 'package:base_flutter/ui/common/app_input_field.dart';
import 'package:base_flutter/ui/contact%20us/navigator/contact_us_navigator.dart';
import 'package:base_flutter/ui/contact%20us/vm/contact_us_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../common/text_view.dart';

class ContactUs extends StatefulWidget {
  const ContactUs({super.key});

  @override
  State<ContactUs> createState() => _ContactUsState();
}

class _ContactUsState extends BaseState<ContactUs,ContactUsViewModel> implements ContactUsNavigator {
  final fullNameController=TextEditingController();
  final emailController=TextEditingController();
  final messageController=TextEditingController();
  final preferenceOptions = ['Feedback'];
  String? selectedPreference;
  @override
  AppBarWidget? buildAppBar() {
    return null;
  }
  @override
  Widget buildBody() {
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
              child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg")
            ),
          ),
          title: Text("CONTACT ADMIN",style: AppTextStyles.text5_16.copyWith(color: AppColors.black),)
      ),
      body: SingleChildScrollView(
        child: Padding(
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
                iconPath: "assets/svgIcon/drop_down_icon.svg",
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
                height: 180,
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
      ),
    );
  }
  @override
  getNavigator() {
    return this;
  }

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.contactUs;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    throw UnimplementedError();
  }
}
