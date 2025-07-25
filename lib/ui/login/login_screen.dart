import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/login/navigator/login_navigator.dart';
import 'package:base_flutter/ui/login/vm/login_view_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../common/app_btn.dart';
import '../common/app_input_field.dart';
import '../common/input_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends BaseState<LoginScreen,LoginViewModel> implements LoginNavigator {

  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  @override
  Widget buildBody() {
    final TextEditingController phoneController = TextEditingController();
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              Center(child: SvgPicture.asset('assets/svgIcon/meet_here_icon.svg')),
              const SizedBox(height: 12),
              Center(child: Text('Log In / Sign Up', style: AppTextStyles.text7_24)),
              const SizedBox(height: 32),
              AppInputField(
                label: 'Phone Number',
                hint: '+44 Enter Your Phone Number',
                controller: phoneController,
                keyboardType: TextInputType.phone,
                isRequired: true,
              ),
              AppButton(text: 'VERIFY', onPressed: () {}),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () {},
                icon: Image.asset('assets/google_icon.png', height: 20),
                label: const Text('Continue with Google'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.apple, color: Colors.black),
                label: const Text('Continue with Apple'),
                style: OutlinedButton.styleFrom(foregroundColor: Colors.black),
              ),
              const Spacer(),
              const Text.rich(
                TextSpan(
                  text: 'By verifying you will be agreeing to our\n',
                  children: [
                    TextSpan(
                      text: 'Terms of Service',
                      style: TextStyle(decoration: TextDecoration.underline),
                    ),
                    TextSpan(text: ' / '),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: TextStyle(decoration: TextDecoration.underline),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 16),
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
  PageIdentifier getPageIdentifier() => PageIdentifier.login;

  @override
  void loadPageData({value}) {
  }

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    throw UnimplementedError();
  }

}
