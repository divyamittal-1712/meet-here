import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/data/models/connect_request/connect_request.dart';
import 'package:base_flutter/data/network/status.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/helpers/snack_bar_helper.dart';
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
  bool _isLocalLoading = true;  // Local loading state
  List<dynamic> _localPrompts = []; // Local prompts data

  @override
  void initState() {
    super.initState();
    viewModel.setNavigator(this);
    _loadPrompts();
  }

  Future<void> _loadPrompts() async {
    print("=== LOADING PROMPTS ===");
    setState(() {
      _isLocalLoading = true;
    });

    try {
      await viewModel.callGetInteractionPrompt();

      // Manually copy the data after successful load
      setState(() {
        _localPrompts = List.from(viewModel.interactionPromptData);
        _isLocalLoading = false;
      });

      print("Local state updated:");
      print("- _isLocalLoading: $_isLocalLoading");
      print("- _localPrompts length: ${_localPrompts.length}");

    } catch (e) {
      setState(() {
        _isLocalLoading = false;
      });
      onError(e.toString());
    }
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
      body: _buildBodyContent(),
    );
  }

  Widget _buildBodyContent() {
    print("=== UI BUILD ===");
    print("_isLocalLoading: $_isLocalLoading");
    print("_localPrompts length: ${_localPrompts.length}");
    print("================");

    // Show loading
    if (_isLocalLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text("Loading prompts..."),
          ],
        ),
      );
    }

    // Show empty state
    if (_localPrompts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.refresh,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              "No prompts found. Tap to retry.",
              style: AppTextStyles.text5_16Satoshi?.copyWith(
                color: Colors.grey[600],
              ) ?? TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 16),
            AppButton(
              text: "RETRY",
              onPressed: _loadPrompts,
              height: 48,
              width: 120,
            ),
          ],
        ),
      );
    }

    // Show content
    return Padding(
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
                      style: AppTextStyles.text4_14?.copyWith(
                        color: AppColors.gray80,
                      ) ?? TextStyle(color: AppColors.gray80),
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
            style: AppTextStyles.text7_14.copyWith(color: AppColors.black) ??
                TextStyle(color: AppColors.black),
          ),
          const SizedBox(height: 20),

          /// Prompt chips
          Expanded(
            child: SingleChildScrollView(
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(_localPrompts.length, (index) {
                  final prompt = _localPrompts[index];
                  final text = prompt.messageText ?? "Prompt ${index + 1}";

                  return SuggestionChip(
                    text: text,
                    isSelected: selectedIndex == index,
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                      print("Selected prompt $index: $text");
                    },
                  );
                }),
              ),
            ),
          ),

          /// Send prompt button
          if (selectedIndex != null) ...[
            const SizedBox(height: 20),
            Center(
              child: AppButton(
                text: "SEND A PROMPT MESSAGE",
                onPressed: () async{
                  final selectedPrompt = _localPrompts[selectedIndex!];
                  print("Sending prompt: ${selectedPrompt.messageText}");
                  try{
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => const Center(
                        child: Card(
                          child: Padding(
                            padding: EdgeInsets.all(20.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CircularProgressIndicator(),
                                SizedBox(height: 16),
                                Text("Sending prompt..."),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                    final connectRequest=ConnectRequest(venueId: 23, toUserId: 30, swipe: 1, interactionPromptId: selectedPrompt.id??1);
                    final response=await viewModel.sendConnectRequest(connectRequest);
                    print("Send Response is: $response");
                    pop();

                  }catch(e){
                    print("Error is: $e");
                        pop();
                        SnackBarHelper.showNewErrorMessageDialog(context, "Error: $e");
                  }
                  // Show success message
                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   SnackBar(
                  //     content: Text("Prompt sent successfully!"),
                  //     backgroundColor: AppColors.greenColor,
                  //   ),
                  // );
                },
                height: 56,
                width: double.infinity,
              ),
            ),
          ],

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // Error handling method from Navigator interface
  @override
  void onError(String error) {
    if (mounted) {
      SnackBarHelper.showNewErrorMessageDialog(context, "Error: $error");
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(
      //     content: Text("Error: $error"),
      //     backgroundColor: Colors.red,
      //   ),
      // );
    }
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