import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/data/network/status.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/prompt%20screen/navigator/prompt_screen_navigator.dart';
import 'package:base_flutter/ui/prompt%20screen/vm/prompt_screen_view_model.dart';
import 'package:base_flutter/ui/prompt%20screen/widget/suggestion_chips.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PromptScreen extends StatefulWidget {
  const PromptScreen({super.key});

  @override
  State<PromptScreen> createState() => _PromptScreenState();
}

class _PromptScreenState extends BaseState<PromptScreen, PromptScreenViewModel>
    implements PromptScreenNavigator {
  int? selectedIndex;

  @override
  void initState() {
    super.initState();
    viewModel.setNavigator(this);
    viewModel.callGetPrompts();
  }

  @override
  AppBarWidget? buildAppBar() => null;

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
            child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg"),
          ),
        ),
        title: Text("SEND A PROMPT", style: AppTextStyles.text5_20),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            /// User info preview
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipOval(
                      child: Image.asset(
                        "assets/images/one.jpg",
                        height: 72,
                        width: 72,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      right: 5,
                      bottom: 7,
                      child: Container(
                        height: 14,
                        width: 14,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.greenColor,
                          border: Border.all(color: AppColors.white),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Sophie, 24", style: AppTextStyles.text7_18B),
                      Text(
                        "Ut vero cum explicabo cumque earum\nrerum. Rerum eum dignissimos...",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        style: AppTextStyles.text4_14.copyWith(
                          color: AppColors.gray80,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            /// Section title
            Text(
              "Select Prompt",
              style: AppTextStyles.text7_14.copyWith(color: AppColors.black),
            ),
            const SizedBox(height: 20),

            /// Prompt chip builder
            Builder(
              builder: (context) {
                final status = viewModel.promptResponse.status;

                switch (status) {
                  case Status.LOADING:
                    return const Center(child: CircularProgressIndicator());
                  case Status.ERROR:
                    return Text(
                      "Failed to load prompts.",
                      style: AppTextStyles.text4_14.copyWith(color: Colors.red),
                    );
                  case Status.COMPLETED:
                    if (viewModel.promptData.isEmpty) {
                      return const Text("No prompts available.");
                    }

                    return Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: List.generate(viewModel.promptData.length, (index) {
                        final prompt = viewModel.promptData[index];
                        return SuggestionChip(
                          text: prompt.categoryName ?? "",
                          isSelected: selectedIndex == index,
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                        );
                      }),
                    );

                  default:
                    return const SizedBox(); // Initial state
                }
              },
            ),

            const Spacer(),

            /// Send prompt button
            if (selectedIndex != null)
              Center(
                child: AppButton(
                  text: "SEND A PROMPT MESSAGE",
                  onPressed: () {
                    final selectedPrompt = viewModel.promptData[selectedIndex!];
                    print("Sending prompt: ${selectedPrompt.categoryName}");
                    // TODO: Implement actual sending logic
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

  @override
  getNavigator() => this;

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.prompt;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() async => true;
}
