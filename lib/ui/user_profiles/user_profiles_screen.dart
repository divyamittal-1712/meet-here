import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/user_profiles/navigator/user_profile_navigator.dart';
import 'package:base_flutter/ui/user_profiles/vm/user_profile_view_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

import '../../constants/app_text_style.dart';
import '../message/message.dart';
import '../prompt screen/prompt_screen.dart';
import 'dialog/filter_bottom_sheet.dart';

class UserProfilesScreen extends StatefulWidget {
  final int? venueId;
  const UserProfilesScreen({super.key,this.venueId});

  @override
  State<UserProfilesScreen> createState() => _UserProfilesScreenState();
}

class _UserProfilesScreenState
    extends BaseState<UserProfilesScreen, UserProfileViewModel>
    implements UserProfileNavigator {
  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  @override
  void initState() {
    super.initState();
    viewModel.venueId = widget.venueId;
    viewModel.callStartConnection();
  }

  @override
  Widget buildBody() {
    // Assign a new key each time the list changes to force rebuild
    final ValueNotifier<Key> swiperKeyNotifier = ValueNotifier(Key("initial"));
    return Consumer<UserProfileViewModel>(
        builder: (context, viewModel, _) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              centerTitle: true,
              title: Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      'assets/svgIcon/location.svg',
                      color: AppColors.black,
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Flexible(
                      child: Text("The Urban Loft",
                          style: AppTextStyles.text6_14
                              .copyWith(color: AppColors.black)),
                    ),
                  ],
                ),
              ),
              leading: IconButton(
                icon: SvgPicture.asset('assets/svgIcon/arrow_left_icon.svg'),
                onPressed: () => Navigator.pop(context),
              ),
              actions: [
                IconButton(
                  icon: SvgPicture.asset('assets/svgIcon/message_icon.svg'),
                  onPressed: () {
                    print("Venue id is: ${viewModel.venueId}");
                    push(widget: Message(venueId: viewModel.venueId!,));
                  },
                ),
                IconButton(
                  icon: SvgPicture.asset('assets/svgIcon/filter_icon.svg'),
                  onPressed: () {
                    showFilterBottomSheet(context);
                  },
                ),
                SizedBox(
                  width: 5,
                ),
              ],
            ),
            body:
            ValueListenableBuilder<Key>(
              valueListenable: swiperKeyNotifier,
              builder: (_, swiperKey, __) {
                return viewModel.checkInUser.isEmpty
                    ? const Center(child: Text("No more cards"))
                    : CardSwiper(
                  key: swiperKey,
                  cardsCount: viewModel.checkInUser.length,
                  numberOfCardsDisplayed: viewModel.checkInUser.isEmpty
                      ? 1
                      : (viewModel.checkInUser.length < 3 ? viewModel
                      .checkInUser.length : 3),
                  isLoop: false,
                  allowedSwipeDirection: AllowedSwipeDirection.only(
                    left: true,
                    right: true,
                  ),
                  onSwipe: (previousIndex, currentIndex, direction) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (viewModel.checkInUser.isEmpty ||
                          previousIndex >= viewModel.checkInUser.length) return;

                      final card = viewModel.checkInUser[previousIndex];

                      // viewModel.removeCard(previousIndex);

                      if (direction == CardSwiperDirection.right) {
                        Future.delayed(Duration(milliseconds: 100), () {
                          // viewModel.addCardToEnd(card);
                          // Trigger rebuild after delay
                          // swiperKeyNotifier.value = ValueKey(viewModel.cards.map((e) => e['name']).join(','));
                        });
                      } else {
                        print("Left Click");
                        push(widget: PromptScreen(userId: viewModel.checkInUser[currentIndex!].id, venueId: viewModel.venueId,));
                      }

                      // Force CardSwiper to rebuild
                      // swiperKeyNotifier.value = ValueKey(viewModel.cards.map((e) => e['name']).join(','));

                      print("Direction: $direction");
                      // print("Cards: ${viewModel.checkInUser.map((c) => c['id']).join(', ')}");
                    });
                    return true;
                  },
                  cardBuilder: (context, index, percentThresholdX, _) {
                    final user = viewModel.checkInUser[index];

                    Color? swipeOverlayColor;
                    String? swipeText;

                    if (percentThresholdX > 0.1) {
                      swipeOverlayColor = red03.withOpacity(0.3);
                      swipeText = "Skipped";
                    } else if (percentThresholdX < -0.1) {
                      swipeOverlayColor = green03.withOpacity(0.3);
                      swipeText = "Accepted";
                    }

                    return ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Stack(
                        children: [
                          Image.network(
                            user.profileImage!,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                          if (swipeOverlayColor != null)
                            Container(color: swipeOverlayColor),
                          if (swipeText != null)
                            Center(
                              child: Text(
                                  swipeText,
                                  style: AppTextStyles.text7_24.copyWith(
                                    color: Colors.white.withOpacity(.75),
                                    shadows: [
                                      Shadow(color: Colors.black, blurRadius: 4)
                                    ],
                                  )
                              ),
                            ),
                          Positioned(
                            left: 16,
                            bottom: 36,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${user.firstName} ${user.lastName}",
                                  style: AppTextStyles.text7_16.copyWith(
                                      fontSize: 32),
                                ),
                                // SizedBox(height: 8,),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 6.0, bottom: 12),
                                  child: Text(
                                      "finding chill friends here...",
                                      style: AppTextStyles.text6_14.copyWith(
                                          color: AppColors.white.withOpacity(
                                              .75))
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SvgPicture.asset(
                                        'assets/svgIcon/peoples_icon.svg',
                                        color: AppColors.black,),
                                      SizedBox(width: 5,),
                                      Flexible(
                                        child: Text(
                                          "For Dating",
                                          style: AppTextStyles.text5_14
                                              .copyWith(color: AppColors.black),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          );
        }
    );
  }

  @override
  getNavigator() {
    return this;
  }

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.userProfiles;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    throw UnimplementedError();
  }
}
