import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/venue_details/navigator/venue_detail_navigator.dart';
import 'package:base_flutter/ui/venue_details/vm/venue_detail_view_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../constants/app_text_style.dart';
import '../../constants/colors.dart';

class VenueDetailScreen extends StatefulWidget {
  const VenueDetailScreen({super.key});

  @override
  State<VenueDetailScreen> createState() => _VenueDetailScreenState();
}

class _VenueDetailScreenState
    extends BaseState<VenueDetailScreen, VenueDetailViewModel>
    implements VenueDetailNavigator {
  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  @override
  Widget buildBody() {
    final venue = viewModel.venueDetail;
    if (venue == null) return const Center(child: CircularProgressIndicator());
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
            onPressed: () {},
          )
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(venue.name,
                  style: AppTextStyles.text6_16.copyWith(fontSize: 38)),
              const SizedBox(height: 8),
              Row(
                children: [
                  // _buildBadge('', venue.address, redF6),
                  // Container(
                  //   padding: const EdgeInsets.all(10),
                  //   decoration: BoxDecoration(
                  //     shape: BoxShape.circle,
                  //     gradient: LinearGradient(
                  //       colors: [
                  //         Color(0xFFEA5C9F), // start color (e.g., pink)
                  //         Color(0xFF8E35EF), // end color (e.g., purple)
                  //       ],
                  //       begin: Alignment.topLeft,
                  //       end: Alignment.bottomRight,
                  //     ),
                  //   ),
                  //   child: Row(
                  //     children: [
                  //       SvgPicture.asset(
                  //         'assets/svgIcon/peoples_icon.svg',
                  //         width: 24,
                  //         height: 24,
                  //       ),
                  //       Text("123 Main St, Midtown",
                  //           style: AppTextStyles.textDm_5_12.copyWith(color: AppColors.white)),
                  //     ],
                  //   ),
                  // ),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
                      borderRadius: BorderRadius.circular(30), // rounded background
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
                        Text(
                          venue.address,
                          style: AppTextStyles.textDm_5_12.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  ),


                  const SizedBox(width: 8),
                  _buildBadge('assets/svgIcon/location_pink.svg', venue.distance,
                      AppColors.redF5, AppColors.pink7A),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 150,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: venue.images.length,
                  itemBuilder: (context, index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(venue.images[index],
                          width: 150, height: 150, fit: BoxFit.cover),
                    );
                  },
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                ),
              ),
              const SizedBox(height: 16),
              Text(venue.description, style: AppTextStyles.textSatisfy_4_24),
              const SizedBox(height: 6),
              Text(
                "Et officiis doloribus dolorem earum debitis qui...",
                style: AppTextStyles.textDm_4_14,
              ),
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
                          padding: const EdgeInsets.all(10), // space around the icon
                          decoration: BoxDecoration(
                            color: AppColors.whiteEB, // or any background color
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.whiteEB, // Border color
                              width: 2,           // Border width
                            ),
                          ),
                          child: SvgPicture.asset(
                            'assets/svgIcon/peoples_icon.svg',
                            width: 24,
                            height: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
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
                        const Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text("${venue.checkInCount}",
                                style: AppTextStyles.text9_26),
                            Text("+${venue.recentCheckIns} in last hour",
                                style: AppTextStyles.textDm_4_14
                                    .copyWith(fontWeight: FontWeight.w500)),
                          ],
                        ),
        
                      ],
                    ),
        
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 17.0),
                      child: SvgPicture.asset('assets/svgIcon/horizontal_line.svg'),
                    ),

                    buildAvatarRow(venue.userAvatars)
                  ],
                ),
              ),
              const SizedBox(height: 16),

            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          bottom: MediaQuery.of(context).viewPadding.bottom + 16, // Safe space
        ),
        child: SizedBox(
          height: 56,
          child: AppButton(
            text: 'START CONNECTING',
            iconPath: 'assets/svgIcon/start_connecting_icon.svg',
            textStyle: AppTextStyles.text7_14.copyWith(color: AppColors.white),
          ),
        ),
      ),
    );
  }

  Widget buildAvatarRow(List<String> userAvatars) {
    const int maxVisible = 2;
    final int extraCount = userAvatars.length > maxVisible ? userAvatars.length - maxVisible : 0;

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
                  backgroundImage: AssetImage(userAvatars[i]),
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
                  child: Text(
                    '+$extraCount',
                    style: AppTextStyles.textDm_5_14
                  ),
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
  void loadPageData({value}) {
    viewModel.loadVenueDetails();
  }

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    throw UnimplementedError();
  }
}
