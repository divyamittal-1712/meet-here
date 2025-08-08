import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/data/network/status.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/progress_bar.dart';
import 'package:base_flutter/ui/message/message.dart';
import 'package:base_flutter/ui/venue_details/navigator/venue_detail_navigator.dart';
import 'package:base_flutter/ui/venue_details/vm/venue_detail_view_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../constants/app_text_style.dart';
import '../../constants/colors.dart';
import '../../data/models/venue_details/venue_detail_response.dart';
import '../common/loader_helper.dart';
import '../user_profiles/user_profiles_screen.dart';

class VenueDetailScreen extends StatefulWidget {
  final String? venueId;
  final bool? checkIn;

  const VenueDetailScreen({super.key, this.venueId,this.checkIn});

  @override
  State<VenueDetailScreen> createState() => _VenueDetailScreenState();
}

class _VenueDetailScreenState
    extends BaseState<VenueDetailScreen, VenueDetailViewModel>
    implements VenueDetailNavigator {
  @override
  void initState() {
    super.initState();
    viewModel.venueId = widget.venueId;
    if(widget.checkIn == true){
      viewModel.callUserCheckInOut(widget.venueId,1);
    }
    viewModel.callVenueDetailApi();
  }

  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  @override
  Widget buildBody() {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: SvgPicture.asset('assets/svgIcon/arrow_left_icon.svg'),
            onPressed: () => Navigator.pop(context),
          ),
          actions: [
            IconButton(
              icon: SvgPicture.asset('assets/svgIcon/message_icon.svg'),
              onPressed: () {
                push(widget: Message());
              },
            )
          ],
        ),
        body: Consumer<VenueDetailViewModel>(builder: (context, viewModel, _) {
          final isLoading = viewModel.detailResponse.status == Status.LOADING;
          final venue = viewModel.venueDetail;

          //  Show loading below app bar
          if (isLoading) {
            return Center(child: LoadingHelper.buildLoadingWidget());
          }

          // Show error / no data message
          if (venue == null) {
            return const Center(child: Text("Venue not found"));
          }
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(venue.venueName ?? '',
                      style: AppTextStyles.text6_16.copyWith(fontSize: 38)),
                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.gradient81,
                                AppColors.gradient7E,
                                AppColors.gradient75,
                                AppColors.gradient6F,
                                AppColors.gradient64,
                                AppColors.gradient55,
                                AppColors.gradient47,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius:
                                BorderRadius.circular(30), // rounded background
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                'assets/svgIcon/radius_icon.svg',
                                width: 18,
                                height: 18,
                                color: Colors.white, // optional
                              ),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  venue.address ?? '',
                                  style: AppTextStyles.textDm_5_12
                                      .copyWith(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      _buildBadge(
                          'assets/svgIcon/location_pink.svg',
                          "${venue.radius} miles away" ?? "0",
                          AppColors.redF5,
                          AppColors.pink7A),
                    ],
                  ),
                  const SizedBox(height: 16),
                  venue.images?.isNotEmpty == true
                      ? SizedBox(
                          height: 150,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: venue.images?.length ?? 0,
                            itemBuilder: (context, index) {
                              return Container(
                                height: 150,
                                width: 150,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: AppColors.whiteEB,
                                    // 🔹 Your desired border color
                                    width: 1, // 🔹 Border thickness
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.network(venue.images![index],
                                      width: 150, height: 150, fit: BoxFit.cover),
                                ),
                              );
                            },
                            separatorBuilder: (_, __) => const SizedBox(width: 8),
                          ),
                        )
                      : SizedBox.shrink(),
                  const SizedBox(height: 16),
                  // Text(venue.description, style: AppTextStyles.textSatisfy_4_24),
                  // const SizedBox(height: 6),
                  // Text(
                  //   "Et officiis doloribus dolorem earum debitis qui...",
                  //   style: AppTextStyles.textDm_4_14,
                  // ),
                  const SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.blueF3,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              // space around the icon
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                // or any background color
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.whiteEB,
                                  // Border color
                                  width: 2, // Border width
                                ),
                              ),
                              child: SvgPicture.asset(
                                'assets/svgIcon/peoples_icon.svg',
                                width: 24,
                                height: 24,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("People Checked In",
                                      style: AppTextStyles.textDm7_18),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Text("Currently at venue",
                                      style: AppTextStyles.textDm_4_14),
                                ],
                              ),
                            ),
                            // const Spacer(),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text("${venue.totalCheckedInUsers}",
                                    style: AppTextStyles.text9_26),
                                Text(
                                    "+${venue.totalCheckedInUsersLastHour} in last hour",
                                    style: AppTextStyles.textDm_4_14
                                        .copyWith(fontWeight: FontWeight.w500,),textAlign: TextAlign.right,),
                              ],
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 17.0),
                          child: SvgPicture.asset(
                              'assets/svgIcon/horizontal_line.svg'),
                        ),
                        venue.checkedInUsers?.isNotEmpty == true
                            ? buildAvatarRow(venue.checkedInUsers ?? [])
                            : SizedBox.shrink()
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          );
        }) ,

        bottomNavigationBar: Consumer<VenueDetailViewModel>(builder: (context, viewModel, _) {
          return viewModel.isLoading || viewModel.venueDetail == null || viewModel.userCheckedIn == false
              ? const SizedBox.shrink()
              : Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              bottom: MediaQuery.of(context).viewPadding.bottom + 16,
            ),
            child: SizedBox(
              height: 56,
              child: AppButton(
                text: 'START CONNECTING',
                iconPath: 'assets/svgIcon/start_connecting_icon.svg',
                textStyle:
                AppTextStyles.text7_14.copyWith(color: AppColors.white),
                onPressed: () {
                  pushReplace(widget: UserProfilesScreen(venueId: viewModel.venueDetail?.id));
                },
              ),
            ),
          );
        }),
      );

  }

  Widget buildAvatarRow(List<CheckedInUsers> userAvatars) {
    const int maxVisible = 2;
    final int extraCount =
        userAvatars.length > maxVisible ? userAvatars.length - maxVisible : 0;

    return SizedBox(
      height: 32,
      child: Stack(
        children: [
          for (int i = 0; i < userAvatars.length && i < maxVisible; i++)
            Positioned(
              left: i * 22, // overlap amount
              child: CircleAvatar(
                radius: 16,
                backgroundColor: Colors.white, // Optional border spacing
                child: CircleAvatar(
                  radius: 14,
                  backgroundImage:
                      NetworkImage(userAvatars[i].profileImage ?? ''),
                ),
              ),
            ),
          if (extraCount > 0)
            Positioned(
              left: maxVisible * 22,
              child: CircleAvatar(
                radius: 16,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: Color(0xFFF3F0FA),
                  child: Text('+$extraCount', style: AppTextStyles.textDm_5_14),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBadge(String icon, String text, Color color, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(icon),
          const SizedBox(width: 4),
          Text(text,
              style: AppTextStyles.textDm_5_12.copyWith(color: textColor)),
        ],
      ),
    );
  }

  @override
  getNavigator() {
    return this;
  }

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.venueDetail;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    return Future.value(true);
  }


}
