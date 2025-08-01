import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/constants/strings.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/faq/filters_widget.dart';
import 'package:base_flutter/ui/faq/navigator/faq_navigator.dart';
import 'package:base_flutter/ui/faq/vm/faq_view_model.dart';
import 'package:base_flutter/ui/settings/custom_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends BaseState<FaqScreen,FaqViewModel> implements FAQNavigator {
  int selectedIndex=0;
  final List<String> filters = ['All', 'Account', 'Payment','Subscription'];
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
              child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg")
            ),
          ),
          title: Text("FAQs",style: AppTextStyles.text5_16.copyWith(color: AppColors.black),)
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start
          ,
          children: [
            SizedBox(
              height: 20,
            ),
            Padding(padding: const EdgeInsets.only(left: 16),
              child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  SvgPicture.asset("assets/svgIcon/help_purple.svg"),
                  SizedBox(
                    width: 15,
                  ),
                  Text("Frequently Asked Questions",style: AppTextStyles.text5_16Semi.copyWith(color:AppColors.black33),)
                ],),
                SizedBox(height: 5,),
                Text("Find answers to common questions about features,\nusage and policies",style: AppTextStyles.text4_12,)
              ],
            ),
            ),
            SizedBox(height: 30,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(filters.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: FilterChipButton(
                        text: filters[index],
                        isSelected: selectedIndex == index,
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                      ),
                    );
                  }),
                ),
              ),
            ),
            SizedBox(
              height: 30,
            ),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16),child:
              CustomTile(title: "How do i cancel my subscription?", trailing:
              Icon(Icons.keyboard_arrow_down),size: 14,),),
            SizedBox(
              height: 30,
            ),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16),child:
              CustomTile(title: "How does the matching system work?", trailing:
              Icon(Icons.keyboard_arrow_down),size: 14,),),
            SizedBox(
              height: 30,
            ),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16),child:
              CustomTile(title: "Can I message someone without matching?", trailing:
              Icon(Icons.keyboard_arrow_down),size: 14,),),
            SizedBox(
              height: 30,
            ),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16),child:
              CustomTile(title: "How do you ensure my safety?", trailing:
              Icon(Icons.keyboard_arrow_down),size: 14,),),
            SizedBox(
              height: 30,
            ),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16),child:
              CustomTile(title: "Can I hide my profile from certain people?", trailing:
              Icon(Icons.keyboard_arrow_down),size: 14,),),SizedBox(
              height: 30,
            ),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16),child:
              CustomTile(title: "I found a bug. How do I report it?", trailing:
              Icon(Icons.keyboard_arrow_down),size: 14,),),SizedBox(
              height: 30,
            ),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16),child:
              CustomTile(title: "I deleted my account. Can I get it back?", trailing:
              Icon(Icons.keyboard_arrow_down),size: 14,),),SizedBox(
              height: 30,
            ),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16),child:
              CustomTile(title: "How often do I get new matches?", trailing:
              Icon(Icons.keyboard_arrow_down),size: 14,),),SizedBox(
              height: 30,
            ),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16),child:
              CustomTile(title: "What happens if I forget my password?", trailing:
              Icon(Icons.keyboard_arrow_down),size: 14,),),
            SizedBox(
              height: 30,
            ),
          ],
        ),
      ),
    );
  }
  @override
  getNavigator() {
    return this;
  }

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.faq;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    throw UnimplementedError();
  }
}
