import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/complete_profile/navigator/complete_profile_navigator.dart';
import 'package:base_flutter/ui/complete_profile/vm/complete_profile_view_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../common/app_btn.dart';
import '../common/app_droup_down_field.dart';
import '../common/app_input_field.dart';

class CompleteProfile extends StatefulWidget {
  const CompleteProfile({super.key});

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
      appBar: AppBar(
        leading: BackButton(),
        title: const Text("Complete Profile"),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            GestureDetector(
              onTap: () {}, // Add image picker
              child: CircleAvatar(
                radius: 45,
                backgroundColor: Colors.purple[100],
                child: Icon(Icons.camera_alt, size: 30),
              ),
            ),
            const SizedBox(height: 24),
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
              onChanged: (val) => setState(() => selectedAge = val),
            ),
            AppDropdownField(
              label: 'Gender',
              hint: 'Select Gender',
              items: genderOptions,
              value: selectedGender,
              onChanged: (val) => setState(() => selectedGender = val),
            ),
            AppDropdownField(
              label: 'Here For',
              hint: 'Select Preference',
              items: preferenceOptions,
              value: selectedPreference,
              onChanged: (val) => setState(() => selectedPreference = val),
            ),
            AppInputField(
              label: 'Short Bio',
              hint: 'Enter short bio about yourself',
              controller: shortBioController,
            ),
            AppButton(text: 'Submit', onPressed: () {}),
          ],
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
