import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/payment/payment.dart';
import 'package:base_flutter/ui/payment/widget/benefits.dart';
import 'package:base_flutter/ui/payment/widget/subscription_card.dart';
import 'package:base_flutter/ui/subscription/navigator/subscription_navigator.dart';
import 'package:base_flutter/ui/subscription/vm/subscription_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Subscription extends StatefulWidget {
  const Subscription({super.key});

  @override
  State<Subscription> createState() => _SubscriptionState();
}

class _SubscriptionState extends BaseState<Subscription, SubscriptionViewModel>
    implements SubscriptionNavigator {
  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  bool isOpted = false;
  bool isUpgradable = true;
  int selectedPlanIndex = 0;
  bool isSuccess = true;
  @override
  Widget buildBody() {

    if (viewModel.queryProductError != null) {
      return Scaffold(
        appBar: AppBar(title: Text('IAP Example')),
        body: Center(child: Text('Error: ${viewModel.queryProductError}')),
      );
    }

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
          "SUBSCRIPTION PLAN ",
          style: AppTextStyles.text5_16.copyWith(color: AppColors.black),
        ),
      ),
      // body: viewModel.products.isEmpty
      //     ? Center(child: Text("No List Available"))
      //     : ListView.builder(
      //   itemCount: viewModel.products.length,
      //   itemBuilder: (context, index) {
      //     final product = viewModel.products[index];
      //     return ListTile(
      //       title: Text(product.title),
      //       subtitle: Text(product.description),
      //       trailing: viewModel.purchasePending
      //           ? CircularProgressIndicator()
      //           : TextButton(
      //         onPressed: () => viewModel.buyProduct(product),
      //         child: Text(product.price),
      //       ),
      //     );
      //   },
      // ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 10,
              ),
              isOpted
                  ? Container(
                      height: 165,
                      width: 370,
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset("assets/images/yellow_crown.png"),
                            SizedBox(
                              width: 10,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "1 Month Plan",
                                  style: AppTextStyles.text5_16Semi,
                                ),
                                Text(
                                  "\$35.49",
                                  style: AppTextStyles.text4_14
                                      .copyWith(color: AppColors.white),
                                ),
                                SizedBox(
                                  height: 30,
                                ),
                                Text(
                                  "Next Billing",
                                  style: AppTextStyles.text4_14.copyWith(
                                      color: AppColors.white.withOpacity(0.75)),
                                ),
                                TextView(
                                  text:
                                      "Your next pay will automatically\nget credit on 24 Aug 2025",
                                  size: 14,
                                  color: Colors.white,
                                  weight: FontWeight.w400,
                                  typeFace: TypeFace.normal,
                                ),
                              ],
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width *
                                  0.075, // 7.5% of screen width
                            ),
                            Container(
                              height: 20,
                              width: 53.52,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Center(
                                child: TextView(
                                  text: "Active",
                                  color: AppColors.subsText,
                                  size: 12,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    )
                  : Container(
                      height: 107,
                      width: 370,
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "No Plan Subscribed",
                              style: AppTextStyles.text5_16Semi,
                            ),
                            Text(
                              "Currently you don’t have any plan, please\nsubscribe to below plan to take more benefits",
                              style: AppTextStyles.text4_14
                                  .copyWith(color: AppColors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
              SizedBox(
                height: 20,
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: 163,
                    width: 370,
                    child: Image.asset("assets/images/subscription_image.png"),
                  ),
                  Text(
                    "Get the best benefits and\nconnect in a flash",
                    style: AppTextStyles.text7_26,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PlanOptionCard(
                    title: 'New',
                    duration: '1 week',
                    price: '\$12.49',
                    highlighted: selectedPlanIndex == 0,
                    onTap: () => setState(() => selectedPlanIndex = 0),
                  ),
                  PlanOptionCard(
                    title: 'Save 50%',
                    duration: '1 month',
                    price: '\$35.49',
                    highlighted: selectedPlanIndex == 1,
                    onTap: () => setState(() => selectedPlanIndex = 1),
                  ),
                  PlanOptionCard(
                    title: 'Save 70%',
                    duration: '1 year',
                    price: '\$50.49',
                    highlighted: selectedPlanIndex == 2,
                    onTap: () => setState(() => selectedPlanIndex = 2),
                  ),
                ],
              ),
              SizedBox(
                height: 30,
              ),
              Text(
                "Benefits",
                style: AppTextStyles.text7_14.copyWith(color: AppColors.black),
              ),
              SizedBox(
                height: 20,
              ),
              Benefits(
                  image: SvgPicture.asset("assets/svgIcon/unlimited.svg"),
                  title: "Unlimited visits",
                  subtitle:
                      "Get access of all the profiles who are at\nthe venue. "),
              SizedBox(
                height: 10,
              ),
              Benefits(
                  // iconData: Icons.lock_outline,
                  image: SvgPicture.asset("assets/svgIcon/unlock.svg"),
                  title: "Exclusive Venues",
                  subtitle: "Explore vvip venues only for premium users"),
              SizedBox(
                height: 10,
              ),
              Benefits(
                  image: SvgPicture.asset("assets/svgIcon/chat.svg"),
                  title: "Chat More",
                  subtitle:
                      "Get access of all the profiles who are\nat the venue. "),
              SizedBox(
                height: 15,
              ),
              (isOpted || isUpgradable)
                  ? Text(
                      "You will be charged, your subscription will auto-renew for the\nsame price and package length until you cancel via App store\nsettings, and you agree to our Terms.",
                      style: AppTextStyles.text5_12
                          .copyWith(color: AppColors.gray80),
                      textAlign: TextAlign.center,
                    )
                  : SizedBox(),
              SizedBox(
                height: 10,
              ),
              (isOpted || isUpgradable)
                  ? AppButton(
                      text: isUpgradable
                          ? "Upgrade Plan for \$50.49"
                          : "GET 1 MONTH FOR \$35.49",
                      height: 56,
                      width: 370,
                      onPressed: () {
                        push(
                          widget: PaymentScreen(
                            isSuccess: isSuccess,
                          ),
                        );
                      },
                    )
                  : SizedBox(),
              SizedBox(
                height: 40,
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
  PageIdentifier getPageIdentifier() => PageIdentifier.subscription;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    return Future.value(true);
  }
}
