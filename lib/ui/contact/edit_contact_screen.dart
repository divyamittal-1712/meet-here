import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/code_verification/code_verification_screen.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/progress_bar.dart';
import 'package:base_flutter/ui/contact/navigator/contact_navigator.dart';
import 'package:base_flutter/ui/contact/vm/contact_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../data/network/status.dart';
import '../common/app_input_field.dart';
import '../common/app_btn.dart'; // <-- Make sure this is the updated version (below)

class EditContactScreen extends StatefulWidget {
  const EditContactScreen({super.key});

  @override
  State<EditContactScreen> createState() => _EditContactScreenState();
}

class _EditContactScreenState
    extends BaseState<EditContactScreen, EditContactViewModel>
    implements EditContactNavigator {
  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  // final phoneController = TextEditingController();
  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    viewModel.phoneController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    setState(() {
      isButtonEnabled = viewModel.phoneController.text.trim().isNotEmpty;
    });
  }

  @override
  void dispose() {
    viewModel.phoneController.dispose();
    super.dispose();
  }

  @override
  Widget buildBody() {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg"),
          ),
        ),
        title: Text(
          "EDIT",
          style: AppTextStyles.text5_16.copyWith(color: AppColors.black),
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
                  const SizedBox(height: 14),
                  AppInputField(
                    label: 'Phone Number',
                    hint: 'Enter new phone number',
                    controller: viewModel.phoneController,
                    prefixText: '+44 |',
                    isRequired: true,
                    keyboardType: TextInputType.number,
                  ),
                ],
              ),
            ),
          ),

             SafeArea(
              minimum: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: LoaderWidget(
                viewModel.updateNumberResponse.status == Status.LOADING,
                child: AppButton(
                  text: "VERIFY",
                  height: 56,
                  width: double.infinity,
                  onPressed: isButtonEnabled
                      ? () {
                          print("Phone number: ${viewModel.phoneController.text}");
                          print("isValid: ${viewModel.isPhoneValid}");
                          if (viewModel.isPhoneValid) {
                            viewModel.callUpdateNumberApi();
                          } else {
                            print("Phone number is not valid");
                          }
                        }
                      : null,
                ),
              ),
            ),

        ],
      ),
    );
  }

  @override
  getNavigator() {
    return this;
  }

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.editContact;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    return Future.value(true);
  }

  @override
  void navigateToOtpVerify() {
    push(
        widget: CodeVerificationScreen(
          type: "edit",
      phoneNumber: viewModel.phoneController.text.trim(),
          isEdit: true,
    ));
  }
}
