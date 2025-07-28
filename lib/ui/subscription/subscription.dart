import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/payment/widget/benefits.dart';
import 'package:base_flutter/ui/payment/widget/subscription_card.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Subscription extends StatefulWidget {
  const Subscription({super.key});

  @override
  State<Subscription> createState() => _SubscriptionState();
}

class _SubscriptionState extends State<Subscription> {
  bool isOpted = true;
  bool isUpgradable=true;

  @override
  Widget build(BuildContext context) {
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
            child: const CircleAvatar(
              backgroundColor: Color(0xFFF1F1F8),
              radius: 16,
              child: Icon(Icons.arrow_back_ios, size: 16, color: Colors.black),
            ),
          ),
        ),
        title: TextView(
          text: "SUBSCRIPTION PLAN ",
          size: 16,
          weight: FontWeight.w500,
        ),
      ),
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
                                TextView(
                                  text: "1 Month Plan",
                                  size: 16,
                                  color: Colors.white,
                                ),
                                TextView(
                                  text: "\$35.49",
                                  size: 14,
                                  color: Colors.white,
                                  weight: FontWeight.w400,
                                  typeFace: TypeFace.normal,
                                ),
                                SizedBox(height: 30,),
                                TextView(
                                  text: "Nex Billing",
                                  size: 14,
                                  color: Colors.white,
                                  weight: FontWeight.w400,
                                  typeFace: TypeFace.normal,
                                ),TextView(
                                  text: "Your next pay will automatically\nget credit on 24 Aug 2025",
                                  size: 14,
                                  color: Colors.white,
                                  weight: FontWeight.w400,
                                  typeFace: TypeFace.normal,
                                ),
                              ],
                            ),
                            SizedBox(width: 40,),
                            Container(
                              height: 20,
                              width: 53.52,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Center(
                                child: TextView(text: "Active",color: AppColors.subsText,size: 12,),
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
                            TextView(
                              text: "No Plan Subscribed",
                              size: 16,
                              color: Colors.white,
                            ),
                            TextView(
                              text:
                                  "Currently you don’t have any plan, please\nsubscribe to below plan to take more benefits",
                              size: 14,
                              color: Colors.white,
                              weight: FontWeight.w400,
                              typeFace: TypeFace.normal,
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
                  TextView(
                    text: "Get the best benefits and\nconnect in a flash",
                    color: Colors.white,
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
                    highlighted: false,
                  ),
                  PlanOptionCard(
                    title: 'Save 50%',
                    duration: '1 month',
                    price: '\$35.49',
                    highlighted: true,
                  ),
                  PlanOptionCard(
                    title: 'Save 70%',
                    duration: '1 year',
                    price: '\$50.49',
                    isCurrent: false,
                    highlighted: false,
                  ),
                ],
              ),
              SizedBox(
                height: 30,
              ),
              TextView(
                text: "Benefits",
                weight: FontWeight.w700,
                size: 14,
              ),
              SizedBox(
                height: 20,
              ),
              Benefits(
                  iconData: FontAwesomeIcons.infinity,
                  title: "Unlimited visits",
                  subtitle:
                      "Get access of all the profiles who are at\nthe venue. "),
              SizedBox(
                height: 10,
              ),
              Benefits(
                  iconData: Icons.lock_outline,
                  title: "Exclusive Venues",
                  subtitle: "Explore vvip venues only for premium users"),
              SizedBox(
                height: 10,
              ),
              Benefits(
                  iconData: Icons.chat,
                  title: "Chat More",
                  subtitle:
                      "Get access of all the profiles who are\nat the venue. "),
              SizedBox(
                height: 15,
              ),
              (isOpted&&isUpgradable)? TextView(
                text:
                    "You will be charged, your subscription will auto-renew for the\nsame price and package length until you cancel via App store\nsettings, and you agree to our Terms.",
                size: 12,
                weight: FontWeight.w500,
                color: AppColors.gray80,
                textAlign: TextAlign.center,
              ):SizedBox(),
              SizedBox(
                height: 10,
              ),
              (isOpted&&isUpgradable)? AppButton(
                text: isUpgradable
                    ? "Upgrade Plan for \$50.49"
                    : "GET 1 MONTH FOR \$35.49",
                height: 56,
                width: 370,
                onPressed: () {},
              ):SizedBox(),
              SizedBox(
                height: 40,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
