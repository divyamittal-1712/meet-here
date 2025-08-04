import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/data/models/prompt/prompt_response.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_response.dart';
import 'package:base_flutter/data/network/status.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/complete_profile/navigator/complete_profile_navigator.dart';
import 'package:base_flutter/ui/complete_profile/vm/complete_profile_view_model.dart';
import 'package:base_flutter/ui/dashboard/dashboard_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../common/app_btn.dart';
import '../common/app_droup_down_field.dart';
import '../common/app_input_field.dart';
import '../common/app_text_from_field.dart';
import '../common/input_error.dart';
import '../common/text_view.dart';

class CompleteProfile extends StatefulWidget {
  final bool isEditMode;
  final UserProfileResponse? response;

  const CompleteProfile({super.key, this.isEditMode = false, this.response});

  @override
  State<CompleteProfile> createState() => _CompleteProfileState();
}

class _CompleteProfileState
    extends BaseState<CompleteProfile, CompleteProfileViewModel>
    implements CompleteProfileNavigator {
  String? selectedAge;
  String? selectedGender;
  String? selectedPreference;
  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  @override
  void initState() {
    super.initState();
    viewModel.addListener(() {
      if (mounted) setState(() {});
    });

    if(widget.response != null){
      setData(widget.response!);
    }

    viewModel.callGetPrompts();
  }

  @override
  Widget buildBody() {


    final ageOptions = List.generate(50, (i) => "${i + 18}");
    final genderOptions = ['Male', 'Female', 'Other'];
    final preferenceOptions = viewModel.promptList.map((e) => e.categoryName ?? "").toList();
    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg")),
        ),
        title: widget.isEditMode
            ? Text(
                "EDIT",
                style: AppTextStyles.text5_16,
              )
            : const Text("Complete Profile"),
        centerTitle: true,
        elevation: 0,
        actions: widget.isEditMode
            ? [
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "RESET",
                    style: AppTextStyles.text5_16
                        .copyWith(color: AppColors.primaryColor),
                  ),
                )
              ]
            : null,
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
              AppTextFromField(
                label: 'First Name',
                hint: 'Enter First Name',
                controller: viewModel.firstNameController,
                isRequired: true,
                onChanged: viewModel.updateFirstName,
              ),
              AppTextFromField(
                label: 'Last Name',
                hint: 'Enter Last Name',
                controller: viewModel.lastNameController,
                isRequired: true,
                onChanged: viewModel.updateLastName,
              ),
              AppTextFromField(
                label: 'Age',
                hint: 'Select Age',
                controller: viewModel.ageController,
                isRequired: true,
                onChanged: viewModel.updateAge,
              ),
              AppDropdownField(
                label: 'Gender',
                hint: 'Select Gender',
                items: genderOptions,
                value: selectedGender,
                iconPath: "assets/svgIcon/drop_down_icon.svg",
                onChanged: (val) => setState(() => selectedGender = val),
              ),
              Builder(
                builder: (_) {
                  final status = viewModel.promptResponse.status;

                  if (status == Status.ERROR || viewModel.promptList.isEmpty) {
                    return AppDropdownField(
                      label: 'Here For',
                      hint: 'No categories available',
                      items: const [],
                      value: null,
                      iconPath: "assets/svgIcon/drop_down_icon.svg",
                      onChanged: (value){},
                    );
                  }

                  final promptNames = viewModel.promptList.map((e) => e.categoryName ?? "").toList();

                  // Ensure selectedPreference is one of the fetched options
                  if (selectedPreference != null &&
                      !promptNames.contains(selectedPreference)) {
                    selectedPreference = null;
                  }

                  return AppDropdownField(
                    label: 'Here For',
                    hint: 'Select Preference',
                    items: promptNames,
                    value: selectedPreference,
                    iconPath: "assets/svgIcon/drop_down_icon.svg",
                    onChanged: (val) => setState(() {
                      selectedPreference = val;
                      final selectedPrompt = viewModel.promptList.firstWhere(
                            (p) => p.categoryName == val,
                        orElse: () => Prompts(),
                      );
                      viewModel.promtCatId = selectedPrompt.id ?? 0;
                    }),
                  );

                },
              ),


              AppTextFromField(
                label: 'Short Bio',
                hint: 'Enter short bio about yourself',
                controller: viewModel.shortBioController,
                maxLines: 4,
                onChanged: viewModel.updateShortBio,
              ),
              AppInputField(
                label: 'Short Bio',
                hint: 'Enter short bio about yourself',
                controller: viewModel.shortBioController,
                suffix: GestureDetector(
                    onTap: () {
                      debugPrint("File upload button tap");
                    },
                    child: SvgPicture.asset("assets/svgIcon/file-upload.svg")),
              ),
              AppButton(
                  height: 56,
                  width: 370,
                  text: 'Submit',
                  onPressed: () {
                    viewModel.callAddUserProfileApi();
                  }),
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
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    throw UnimplementedError();
  }

  @override
  void navigateToScreen() {
    if (widget.isEditMode) {
    } else {
      push(widget: DashboardScreen());
    }
  }

  void setData(UserProfileResponse response){
    viewModel.firstName = response.firstName ?? "";
    viewModel.firstNameController.text = viewModel.firstName;
    viewModel.lastName = response.lastName ?? "";
    viewModel.lastNameController.text = viewModel.lastName;
    viewModel.age = response.age.toString() ?? "";
    viewModel.ageController.text = viewModel.age;
    viewModel.shortBio = response.shortBio ?? "";
    viewModel.shortBioController.text = viewModel.shortBio;
  }
}
