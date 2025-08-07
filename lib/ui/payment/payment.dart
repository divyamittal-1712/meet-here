import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/payment/navigator/payment_navigator.dart';
import 'package:base_flutter/ui/payment/vm/payment_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaymentScreen extends StatefulWidget {
  final bool isSuccess;
  const PaymentScreen({super.key, required this.isSuccess});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends BaseState<PaymentScreen, PaymentViewModel>
    implements PaymentNavigator {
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
              child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg")),
        ),
        title: Text(
          "MEETHERE+",
          style: AppTextStyles.text5_16.copyWith(color: AppColors.black),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: SizedBox(
              height: 168,
              child: widget.isSuccess
                  ? Image.asset(
                      "assets/images/payment_successful.png",
                      fit: BoxFit.cover,
                    )
                  : Image.asset(
                      "assets/images/payment_unsuccessful.png",
                      fit: BoxFit.cover,
                    ),
            ),
          ),
          SizedBox(
            height: 15,
          ),
          Text(
            widget.isSuccess ? "Payment Successful!" : "Something went wrong!",
            style: AppTextStyles.text7_26.copyWith(
                color: widget.isSuccess
                    ? AppColors.greenColor
                    : AppColors.redColor),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            widget.isSuccess
                ? "Your premium subscription has been activated\nsuccessfully. Welcome to MeetHere+!"
                : "Your premium subscription has been not\ncompleted due to some issue.",
            style: AppTextStyles.text5_12.copyWith(
              color: AppColors.gray83,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(
            height: 20,
          ),
          Container(
            height: 190,
            width: 331,
            decoration: BoxDecoration(
              color: AppColors.listTileColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        "Order ID",
                        style: AppTextStyles.text7_14
                            .copyWith(color: AppColors.black),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        "#M32423F",
                        style: AppTextStyles.text4_14,
                      )
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Plan",
                        style: AppTextStyles.text4_14
                            .copyWith(color: AppColors.black),
                      ),
                      Text(
                        "1 month premium",
                        style: AppTextStyles.text4_14
                            .copyWith(color: AppColors.black),
                      )
                    ],
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Amount Paid",
                        style: AppTextStyles.text4_14
                            .copyWith(color: AppColors.black),
                      ),
                      Text(
                        widget.isSuccess ? "\$35.49" : "Pending",
                        style: AppTextStyles.text7_14,
                      )
                    ],
                  ),
                  SizedBox(height: 10),
                  Divider(
                    color: AppColors.whiteE9,
                  ),
                  SizedBox(height: 5),
                  widget.isSuccess
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Valid until",
                              style: AppTextStyles.text7_14
                                  .copyWith(color: AppColors.black),
                            ),
                            Text(
                              "Jan 12, 2025",
                              style: AppTextStyles.text7_14
                                  .copyWith(color: AppColors.black),
                            )
                          ],
                        )
                      : Text(
                          "If the amount is debited from your payment method it will be refunded in 24 hours.",
                          style: AppTextStyles.text5_12,
                        ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 170,
          ),
          AppButton(
              text: widget.isSuccess ? "CONTINUE CONNECTING" : "TRY AGAIN",
              height: 56,
              width: 370,
              onPressed: () {
                // Add your verification logic here
              }),
        ],
      ),
    );
  }

  @override
  getNavigator() {
    return this;
  }

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.payment;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    throw UnimplementedError();
  }
}
