// ignore_for_file: unused_local_variable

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
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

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
  String? selectedAge;
  String? selectedGender;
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

  Future<void> showImageSourcePicker(
      BuildContext context, CompleteProfileViewModel viewModel) async {
    final ImageSource? source = await showModalBottomSheet<ImageSource>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SizedBox(
        height: 200,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text("Select Image",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text("Take Photo"),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text("Choose from Gallery"),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source != null) {
      await viewModel.pickKycFileFromImageSource(source);
    }
  }Future<void> showConnectionImageSourcePicker(
      BuildContext context, CompleteProfileViewModel viewModel) async {
    final ImageSource? source = await showModalBottomSheet<ImageSource>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SizedBox(
        height: 200,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text("Select Image",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text("Take Photo"),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text("Choose from Gallery"),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source != null) {
      await viewModel.pickConnectionImageFromImageSource(source);
    }
  }

  @override
  Widget buildBody() {
    final ageOptions = List.generate(50, (i) => "${i + 18}");
    final genderOptions = ['Male', 'Female', 'Other'];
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
                onChanged: (val) => setState(() {
                  selectedGender = val;
                  viewModel.updateGender(val ?? ''); // ✅ This was missing!
                }),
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
                  if (_initialPromtName != null && selectedPreference == null) {
                    // You could show a SnackBar or dialog to inform the user
                  }

                  return AppDropdownField(
                    label: 'Here For',
                    hint: 'Select Preference',
                    items: promptNames,
                    value: validatedPreference, // Use validated preference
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
                label: 'Connection Image',
                hint: viewModel.selectedConnectionImageName.isNotEmpty
                    ? viewModel.selectedConnectionImageName
                    : 'Upload Connection Image',
                controller:
                TextEditingController(text: viewModel.selectedConnectionImageName),
                suffix: GestureDetector(
                  onTap: () => showConnectionImageSourcePicker(context, viewModel),
                  child: SvgPicture.asset("assets/svgIcon/file-upload.svg"),
                ),
              ),
              AppInputField(
                label: 'KYC Verify',
                hint: viewModel.selectedKycFileName.isNotEmpty
                    ? viewModel.selectedKycFileName
                    : 'Upload verification document',
                controller:
                    TextEditingController(text: viewModel.selectedKycFileName),
                suffix: GestureDetector(
                  onTap: () => showImageSourcePicker(context, viewModel),
                  child: SvgPicture.asset("assets/svgIcon/file-upload.svg"),
                ),
              ),
              AppButton(
                height: 56,
                width: 370,
                text: 'Submit',
                onPressed: () {
                  if (viewModel.gender.isEmpty) {
                    return;
                  }
                  viewModel.callAddUserProfileApi();
                },
              ),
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
    return Future.value(true);
  }

  @override
  void navigateToScreen() {
    if (widget.isEditMode) {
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
    selectedGender = response.gender; // set gender from API response

    // Store the initial prompt name, don't set selectedPreference directly
    _initialPromtName = response.promtName;
  }
}
