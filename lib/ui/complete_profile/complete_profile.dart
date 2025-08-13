// ignore_for_file: unused_local_variable

import 'dart:io';

import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/data/models/prompt/prompt_response.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_response.dart';
import 'package:base_flutter/data/network/status.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/helpers/snack_bar_helper.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/progress_bar.dart';
import 'package:base_flutter/ui/complete_profile/navigator/complete_profile_navigator.dart';
import 'package:base_flutter/ui/complete_profile/vm/complete_profile_view_model.dart';
import 'package:base_flutter/ui/dashboard/dashboard_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../helpers/image_picker.dart';
import '../../helpers/s3_file_upload.dart';
import '../common/app_btn.dart';
import '../common/app_droup_down_field.dart';
import '../common/app_input_field.dart';
import '../common/app_text_from_field.dart';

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
  String? selectedPreference;
  String? _initialPromtName;

  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  @override
  void initState() {
    super.initState();

    if (widget.response != null) {
      setData(widget.response!);
    }

    viewModel.addListener(() {
      if (!mounted) return;

      // Only try to match preference when prompt list is available
      if (viewModel.promptList.isNotEmpty && _initialPromtName != null) {
        setSelectedPreferenceFromResponse(_initialPromtName!);
        _initialPromtName = null; // Clear after setting
      }

      setState(() {}); // Refresh UI
    });

    viewModel.callGetPrompts();
  }

  /// Matches response.promtName to promptList and sets selected preference
  void setSelectedPreferenceFromResponse(String promtName) {
    final match = viewModel.promptList.firstWhere(
      (e) =>
          (e.categoryName?.toLowerCase().trim() ?? "") ==
          promtName.toLowerCase().trim(),
      orElse: () => Prompts(),
    );

    if (match.id != null && match.categoryName != null) {
      selectedPreference = match.categoryName;
      viewModel.promtCatId = match.id!;

      setState(() {}); // Trigger UI update
    } else {
      // Optionally, you could set a default or show a warning to the user
      // selectedPreference = null; // Keep it null since no match found
    }
  }

  @override
  Widget buildBody() {
    final ageOptions = List.generate(50, (i) => "${i + 18}");

    final preferenceOptions =
        viewModel.promptList.map((e) => e.categoryName ?? "").toList();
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
        // actions: widget.isEditMode
        //     ? [
        //         TextButton(
        //           onPressed: () {},
        //           child: Text(
        //             "RESET",
        //             style: AppTextStyles.text5_16
        //                 .copyWith(color: AppColors.primaryColor),
        //           ),
        //         )
        //       ]
        //     : null,
      ),
      body:
          Consumer<CompleteProfileViewModel>(builder: (context, viewModel, _) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                if (!widget.isEditMode)
                  Center(
                      child: GestureDetector(
                    onTap: () async {
                      final s3Uploader = S3Uploader2();
                      String? url = await s3Uploader.pickAndUploadImage(
                        context: context,
                        folderPath: "user-uploads/profile",
                      );

                      if (url != null) {
                        print("Uploaded Image URL: $url");
                        viewModel.updateProfileImage(url);
                      }
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      clipBehavior: Clip.none,
                      children: [
                        // Main circle (either color or image)
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFFD6D6F5)),
                            child: viewModel.uploadProfileImage.isNotEmpty
                                ? ClipOval(
                              child: CachedNetworkImage(
                                imageUrl: viewModel.uploadProfileImage,
                                fit: BoxFit.cover,
                                width: 120,
                                height: 120,
                                placeholder: (context, url) => const Center(
                                  child: SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(strokeWidth: 2),
                                  ),
                                ),
                                errorWidget: (context, url, error) => const Center(
                                  child: Icon(Icons.error, color: Colors.red),
                                ),
                              ),
                            )
                                : const Center(
                              child: Text(
                                "UPLOAD",
                                style: TextStyle(
                                  color: Color(0xFF4A3F8E),
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                  letterSpacing: 1.0,
                                ),
                              ),
                            ),
                          ),

                        //     image: viewModel.uploadProfileImage.isNotEmpty
                        //         ? DecorationImage(
                        //             image: NetworkImage(viewModel.uploadProfileImage),
                        //             fit: BoxFit.cover,
                        //           )
                        //         : null,
                        //   ),
                        //   child: viewModel.uploadProfileImage.isEmpty
                        //       ? const Center(
                        //           child: Text(
                        //             "UPLOAD",
                        //             style: TextStyle(
                        //               color: Color(0xFF4A3F8E),
                        //               fontWeight: FontWeight.w500,
                        //               fontSize: 16,
                        //               letterSpacing: 1.0,
                        //             ),
                        //           ),
                        //         )
                        //       : null,
                        // ),

                        // Small camera circle
                        Positioned(
                          bottom: -5,
                          right: -5,
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.camera_alt,
                              color: Color(0xFF4A3F8E),
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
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
                  items: viewModel.genderOptions,
                  value: viewModel.genderOptions.contains(viewModel.gender)
                      ? viewModel.gender
                      : null,
                  iconPath: "assets/svgIcon/drop_down_icon.svg",
                  onChanged: (val) =>
                      // selectedGender = val;
                      viewModel.updateGender(val ?? '')
                  // ✅ This was missing!
                  ,
                ),
                Builder(
                  builder: (_) {
                    final status = viewModel.promptResponse.status;

                    if (status == Status.ERROR ||
                        viewModel.promptList.isEmpty) {
                      return AppDropdownField(
                        label: 'Here For',
                        hint: 'No categories available',
                        items: const [],
                        value: null,
                        iconPath: "assets/svgIcon/drop_down_icon.svg",
                        onChanged: (value) {},
                      );
                    }

                    final promptNames = viewModel.promptList
                        .map((e) => e.categoryName ?? "")
                        .where((name) => name.isNotEmpty) // Filter empty names
                        .toList();

                    // Handle case where stored preference doesn't exist in current list
                    String? validatedPreference = selectedPreference;
                    if (selectedPreference != null &&
                        !promptNames.contains(selectedPreference)) {
                      // Reset to null since the stored preference doesn't exist
                      validatedPreference = null;
                      selectedPreference = null;
                    }

                    // Show a message if user had a preference that no longer exists
                    if (_initialPromtName != null &&
                        selectedPreference == null) {
                      // You could show a SnackBar or dialog to inform the user
                    }

                    return AppDropdownField(
                      label: 'Here For',
                      hint: 'Select Preference',
                      items: promptNames,
                      value: validatedPreference,
                      // Use validated preference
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
                  readonly: true,
                  label: 'Connection Image',
                  hint: viewModel.selectedConnectionImage.isNotEmpty
                      ? viewModel.selectedConnectionImage
                      : 'Upload Connection Image',
                  controller: TextEditingController(
                      text: viewModel.selectedConnectionImage),
                  suffix: GestureDetector(
                    onTap:
                        () /*=> showCommonImagePicker(
                      context: context,
                      onImagePicked: (source) =>
                          viewModel.pickKycFileFromImageSource(source),
                    ),*/
                        async {
                      final s3Uploader = S3Uploader2();
                      String? url = await s3Uploader.pickAndUploadImage(
                        context: context,
                        folderPath: "user-uploads/profile",
                      );

                      if (url != null) {
                        print("Uploaded Image URL: $url");
                        viewModel.updateConnectionImage(url);
                      }
                    },
                    child: SvgPicture.asset("assets/svgIcon/file-upload.svg"),
                  ),
                ),
                AppInputField(
                  readonly: true,
                  label: 'KYC Verify',
                  hint: viewModel.selectedCKYCImage.isNotEmpty
                      ? viewModel.selectedCKYCImage
                      : 'Upload verification document',
                  controller:
                      TextEditingController(text: viewModel.selectedCKYCImage),
                  suffix: GestureDetector(
                    onTap: () async {
                      final s3Uploader = S3Uploader2();
                      String? url = await s3Uploader.pickAndUploadImage(
                        context: context,
                        folderPath: "user-uploads/profile",
                      );

                      if (url != null) {
                        print("Uploaded Image URL: $url");
                        viewModel.updateKYCImage(url);
                      }
                    },
                    child: SvgPicture.asset("assets/svgIcon/file-upload.svg"),
                  ),
                ),
                LoaderWidget(
                  viewModel.postProfileResponse.status == Status.LOADING,
                  child: AppButton(
                    height: 56,
                    width: 370,
                    text: 'Submit',
                    onPressed: () {
                      // if (viewModel.gender.isEmpty) {
                      //   return;
                      // }
                      viewModel.callAddUserProfileApi();
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      }),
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
    return Future.value(true);
  }

  @override
  void navigateToScreen() {
    if (widget.isEditMode) {
      SnackBarHelper.showNewSuccessMessageDialog(
          context, " profile details updated successfully.");
      pop();
    } else {
      push(widget: DashboardScreen());
    }
  }

  void setData(UserProfileResponse response) {
    viewModel.firstName = response.firstName ?? "";
    viewModel.firstNameController.text = viewModel.firstName;
    viewModel.lastName = response.lastName ?? "";
    viewModel.lastNameController.text = viewModel.lastName;
    viewModel.age = response.age.toString();
    viewModel.ageController.text = viewModel.age;
    viewModel.shortBio = response.shortBio ?? "";
    viewModel.shortBioController.text = viewModel.shortBio;
    viewModel.gender = response.gender ?? ""; // set gender from API response
    viewModel.selectedConnectionImage = response.showConnectionImage ?? "";
    viewModel.selectedCKYCImage = response.kycFile ?? "";

    // Store the initial prompt name, don't set selectedPreference directly
    _initialPromtName = response.promtName;
  }
}
