import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/constants/strings.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/faq/filters_widget.dart';
import 'package:base_flutter/ui/settings/custom_tile.dart';
import 'package:flutter/material.dart';

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  int selectedIndex=0;
  final List<String> filters = ['All', 'Account', 'Payment','Subscription'];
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
          title: TextView(text: "FAQs",size: 16,weight: FontWeight.w500,)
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
                  Icon(Icons.help_outline,color: AppColors.primaryColor,),
                  SizedBox(
                    width: 10,
                  ),
                  TextView(text: "Frequently Asked Questions",size: 16,weight: FontWeight.w600,color: AppColors.black33,)
                ],),
                TextView(text: "Find answers to common questions about features,\nusage and policies",size: 12,weight: FontWeight.w400,color: AppColors.black33,)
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
}
