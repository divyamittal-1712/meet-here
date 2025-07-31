import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/complete_profile/navigator/complete_profile_navigator.dart';
import 'package:base_flutter/ui/complete_profile/vm/complete_profile_view_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../common/app_btn.dart';
import '../common/app_droup_down_field.dart';
import '../common/app_input_field.dart';
import '../common/text_view.dart';

class CompleteProfile extends StatefulWidget {
  final bool isEditMode;
  const CompleteProfile({super.key,this.isEditMode=false});

  @override
  State<CompleteProfile> createState() => _CompleteProfileState();
}

class _CompleteProfileState extends BaseState<CompleteProfile,CompleteProfileViewModel> implements CompleteProfileNavigator {

  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  @override
  Widget buildBody() {
    final firstNameController = TextEditingController();
    final lastNameController = TextEditingController();
    final shortBioController = TextEditingController();

    String? selectedAge;
    String? selectedGender;
    String? selectedPreference;

    final ageOptions = List.generate(50, (i) => "${i + 18}");
    final genderOptions = ['Male', 'Female', 'Other'];
    final preferenceOptions = ['Friendship', 'Dating', 'Networking'];
    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: GestureDetector(onTap: (){
            Navigator.pop(context);
          }, child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg")),
        ),
        title: widget.isEditMode? Text("EDIT",style: AppTextStyles.text5_16,): const Text("Complete Profile"),
        centerTitle: true,
        elevation: 0,
        actions: widget.isEditMode? [
          TextButton(
            onPressed: () {},
            child: Text(
              "RESET",
              style: AppTextStyles.text5_16.copyWith(color: AppColors.primaryColor),
            ),
          )
        ]:null,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              if (!widget.isEditMode)
                GestureDetector(
                  onTap: () {}, // image picker
                  child: CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.purple[100],
                    child: const Icon(Icons.camera_alt, size: 30),
                  ),
                ),
              if (!widget.isEditMode) const SizedBox(height: 24),
        
              AppInputField(
                label: 'First Name',
                hint: 'Enter First Name',
                controller: firstNameController,
                isRequired: true,
              ),
              AppInputField(
                label: 'Last Name',
                hint: 'Enter Last Name',
                controller: lastNameController,
                isRequired: true,
              ),
              AppDropdownField(
                label: 'Age',
                hint: 'Select Age',
                items: ageOptions,
                value: selectedAge,
                iconPath: "assets/svgIcon/drop_down_icon.svg",
                onChanged: (val) => setState(() => selectedAge = val),
              ),
              AppDropdownField(
                label: 'Gender',
                hint: 'Select Gender',
                items: genderOptions,
                value: selectedGender,
                iconPath: "assets/svgIcon/drop_down_icon.svg",
                onChanged: (val) => setState(() => selectedGender = val),
              ),
              AppDropdownField(
                label: 'Here For',
                hint: 'Select Preference',
                items: preferenceOptions,
                value: selectedPreference,
                iconPath: "assets/svgIcon/drop_down_icon.svg",
                onChanged: (val) => setState(() => selectedPreference = val),
              ),
              AppInputField(
                label: 'Short Bio',
                hint: 'Enter short bio about yourself',
                controller: shortBioController,
                maxLines: 4,
              ),
              AppInputField(
                label: 'Short Bio',
                hint: 'Enter short bio about yourself',
                controller: shortBioController,
                suffix: GestureDetector(onTap: (){
                  debugPrint("File upload button tap");
                }, child: SvgPicture.asset("assets/svgIcon/file-upload.svg")),
              ),
              AppButton(height:56,width: 370, text: 'Submit', onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }

  @override
  getNavigator() => this;

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.completeProfile;

  @override
  void loadPageData({value}) {

  }

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    throw UnimplementedError();
  }

}
