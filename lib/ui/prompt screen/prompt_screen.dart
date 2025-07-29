import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/prompt%20screen/widget/suggestion_chips.dart';
import 'package:flutter/material.dart';

class PromptScreen extends StatefulWidget {
  const PromptScreen({super.key});

  @override
  State<PromptScreen> createState() => _PromptScreenState();
}

class _PromptScreenState extends State<PromptScreen> {
  List<String> suggestions = [
    "Meet me at dance floor!",
    "Buy me a drink!",
    "Let's Dance",
    "Want to have a dinner?",
    "Feeling Bored, let’s go out!",
  ];

  int? selectedIndex;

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
          text: "SEND A PROMPT",
          size: 16,
          weight: FontWeight.w500,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 72,
                  width: 72,
                  decoration: BoxDecoration(
                    color: AppColors.listTileColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  // ✅ Added to avoid overflow
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextView(
                        text: "Sophie, 24",
                        weight: FontWeight.w700,
                        size: 18,
                      ),
                      TextView(
                        text:
                            "Ut vero cum explicabo cumque earum\nrerum. Rerum eum dignissimos et. Dolorem quas et animi quo accusantium dolores. Incidunt doloremque eos occaecati ipsam modi. Et dolorum asperiores.",
                        weight: FontWeight.w400,
                        size: 14,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        color: AppColors.gray80,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 30,
            ),
            TextView(
              text: "Select Prompt",
              size: 14,
              weight: FontWeight.w700,
            ),
            SizedBox(
              height: 20,
            ),
            Wrap(
              children: List.generate(suggestions.length, (index) {
                return SuggestionChip(
                  text: suggestions[index],
                  isSelected: selectedIndex == index,
                  onTap: () {
                    setState(() {
                      setState(() {
                        selectedIndex = index;
                      });
                    });
                  },
                );
              }),
            ),
            Spacer(),
            if (selectedIndex != null)
              Center(
                child: AppButton(
                  text: "SEND A PROMPT MESSAGE",
                  onPressed: () {
                    // handle send
                  },
                  height: 56,
                  width: 370,
                ),
              ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
