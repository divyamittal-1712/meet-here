import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/data/network/status.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/code_verification/code_verification_screen.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/progress_bar.dart';
import 'package:base_flutter/ui/login/navigator/login_navigator.dart';
import 'package:base_flutter/ui/login/vm/login_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../common/app_btn.dart';
import '../common/app_input_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends BaseState<LoginScreen, LoginViewModel>
    implements LoginNavigator {
  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  @override
  Widget buildBody() {
    return Consumer<LoginViewModel>(
        builder: (context, viewModel, _) {
          return Scaffold(
            backgroundColor: Colors.white,
            resizeToAvoidBottomInset: true,
            body: SafeArea(
              child: Stack(
                children: [
                  LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        padding: const EdgeInsets.all(24),
                        physics: const BouncingScrollPhysics(),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.maxHeight,
                          ),
                          child: IntrinsicHeight(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const SizedBox(height: 40),
                                Center(
                                  child: Image.asset(
                                      'assets/images/meet_here_image.png',
                                      height: 37,
                                      width: 127),
                                ),
                                const SizedBox(height: 26),
                                Center(
                                  child: Text(
                                    'Log In / Sign Up',
                                    style: AppTextStyles.text7_24
                                        .copyWith(color: AppColors.black33),
                                  ),
                                ),
                                const SizedBox(height: 43),
                                AppInputField(
                                  label: 'Phone Number',
                                  hint: 'Enter Your phone number',
                                  controller: viewModel.phoneController,
                                  prefixText: '+44 |',
                                  isRequired: true,
                                  keyboardType: TextInputType.number,
                                ),
                                const SizedBox(height: 16),
                                LoaderWidget(
                                  viewModel.loginResponse.status == Status.LOADING,
                                  child: AppButton(
                                    text: 'VERIFY',
                                    backColor: viewModel.isPhoneValid
                                        ? AppColors.primaryColor
                                        : AppColors.primaryColor.withOpacity(0.3),
                                    onPressed: () {
                                      viewModel.isPhoneValid
                                          ? viewModel.callLoginApi()
                                          : null;
                                      // viewModel.callLoginApi();
                                      // pushPage(
                                      //   context: context,
                                      //   page: DashboardScreen(),
                                      // );
                                    },
                                    iconPath: 'assets/svgIcon/tick_circle.svg',
                                    textStyle: AppTextStyles.text6_14,
                                    height: 46,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 25.0),
                                  child: Image.asset(
                                      'assets/images/horizontal_line.png'),
                                ),
                                AppButton(
                                  text: "Continue with Google",
                                  onPressed: () {},
                                  iconPath: 'assets/svgIcon/ic_google_icon.svg',
                                  backColor: AppColors.white,
                                  textStyle: AppTextStyles.text6_14.copyWith(
                                      color: AppColors.black33, fontSize: 16),
                                  height: 46,
                                ),
                                const SizedBox(height: 12),
                                AppButton(
                                  text: "Continue with Apple",
                                  onPressed: () {},
                                  iconPath: 'assets/svgIcon/ic_apple_icon.svg',
                                  backColor: AppColors.black33,
                                  textStyle:
                                  AppTextStyles.text6_14.copyWith(fontSize: 16),
                                  height: 46,
                                ),

                                // This takes up remaining space
                                const Spacer(),

                                // Give space for footer
                                const SizedBox(height: 100),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  //  Fixed footer at bottom
                  Positioned(
                    bottom: 16,
                    left: 24,
                    right: 24,
                    child: Text.rich(
                        TextSpan(
                          text: 'By verifying you will be agreeing to our\n',
                          children: [
                            TextSpan(
                              text: 'Terms of Service',
                              style: TextStyle(
                                  color: AppColors.primaryColor,
                                  decoration: TextDecoration.underline),
                            ),
                            TextSpan(text: ' / '),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: TextStyle(
                                  color: AppColors.primaryColor,
                                  decoration: TextDecoration.underline),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                        style: AppTextStyles.text4_13),
                  ),
                ],
              ),
            ),
          )
          ;
        });
  }

  @override
  getNavigator() {
    return this;
  }

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.login;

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
      type: "login",
      phoneNumber: viewModel.phoneController.text.trim(),
      isEdit: false,
    ));
  }
}
