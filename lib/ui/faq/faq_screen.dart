import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/data/network/status.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/loader_helper.dart';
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

class _FaqScreenState extends BaseState<FaqScreen, FaqViewModel>
    implements FAQNavigator {
  int selectedIndex = 0;
  final List<String> filters = ['All', 'Account', 'Payment', 'Subscription'];
  Set<int> _expandedIndexes = {};

  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  @override
  void initState() {
    viewModel.setNavigator(this);
    viewModel.callGetFaq();
    super.initState();
  }

  // Custom loading indicator
  Widget _buildLoadingListItem() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.whiteE9,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 16,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.whiteE9,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                SizedBox(height: 8),
                Container(
                  height: 12,
                  width: 200,
                  decoration: BoxDecoration(
                    color: AppColors.whiteE9,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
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
            child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg"),
          ),
        ),
        title: Text("FAQs",
            style: AppTextStyles.text5_16.copyWith(color: AppColors.black)),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SvgPicture.asset("assets/svgIcon/help_purple.svg"),
                    const SizedBox(width: 15),
                    Text("Frequently Asked Questions",
                        style: AppTextStyles.text5_16Semi
                            .copyWith(color: AppColors.black33)),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  "Find answers to common questions about features,\nusage and policies",
                  style: AppTextStyles.text4_12,
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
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
                          _expandedIndexes.clear();
                        });
                      },
                    ),
                  );
                }),
              ),
            ),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: AnimatedBuilder(
              animation: viewModel,
              builder: (context, _) {
                final state = viewModel.faqResponse;
                print("State is: $state");
                if (state.status == Status.LOADING) {
                  // Custom loading indicator with multiple skeleton items
                  return ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: 6, // Show 6 skeleton items during loading
                    separatorBuilder: (_, __) => const SizedBox(height: 20),
                    itemBuilder: (context, index) {
                      return _buildLoadingListItem();
                    },
                  );
                } else if (state.status == Status.COMPLETED) {
                  final faqList = viewModel.faqData;
                  print("Faq list is: $faqList");
                  final filtered = selectedIndex == 0
                      ? faqList
                      : faqList
                      .where((item) =>
                  item.category ==
                      filters[selectedIndex].toLowerCase())
                      .toList();
                  print("Filtered Faq list is: $faqList");
                  return ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 20),
                    itemBuilder: (context, index) {
                      final faq = filtered[index];
                      final isExpanded = _expandedIndexes.contains(index);
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomTile(
                            title: faq.question ?? '',
                            trailing: GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (isExpanded) {
                                    _expandedIndexes.remove(index);
                                  } else {
                                    _expandedIndexes.add(index);
                                  }
                                });
                              },
                              child: Icon(
                                isExpanded
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                              ),
                            ),
                            child: isExpanded
                                ? Text(
                              faq.answer ?? '',
                              style: AppTextStyles.text4_12
                                  .copyWith(color: AppColors.black33),
                            )
                                : null,
                          ),
                        ],
                      );
                    },
                  );
                } else if (state.status == Status.ERROR) {
                  return Center(child: Text("Failed to load FAQ"));
                }
                return const SizedBox();
              },
            ),
          ),
        ],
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