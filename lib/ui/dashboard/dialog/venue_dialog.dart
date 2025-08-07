import 'package:base_flutter/ui/common/utils.dart';
import 'package:base_flutter/ui/dashboard/vm/home_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../constants/app_text_style.dart';
import '../../../constants/colors.dart';
import '../../../data/models/dashboard/dashboard_response.dart';
import '../../venue_details/venue_detail_screen.dart';

void showVenueDialog(
    BuildContext context, VenueList venue, HomeViewModel viewModel) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (_) => Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding:
            const EdgeInsets.only(bottom: 150, left: 16, right: 16, top: 16),
        child: Material(
          borderRadius: BorderRadius.circular(24),
          clipBehavior: Clip.antiAlias,
          child: SingleChildScrollView(
            child: InkWell(
              onTap: () {
                pushPage(
                    context: context,
                    page: VenueDetailScreen(
                      venueId: venue.id,
                    ));
                // viewModel.callUserCheckInOut(venue.id);
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// Top row with check-in count and close button
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE6E6FB),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset(
                                    'assets/svgIcon/peoples_icon.svg'),
                                SizedBox(
                                  width: 5,
                                ),
                                Flexible(
                                  child: Text(
                                    "${venue.totalCheckedInUsers} CHECKED IN",
                                    style: AppTextStyles.text7_12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            venue.venueName ?? "",
                            style: AppTextStyles.text6_16,
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: redF6,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset(
                                    'assets/svgIcon/location_pink.svg'),
                                const SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    "${venue.distanceInMiles} miles away",
                                    style: AppTextStyles.textDm_5_12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    const SizedBox(height: 16),
                    venue.images?.isNotEmpty == true
                        ? Stack(children: [
                            Container(
                              height: 120,
                              width: 140,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: AppColors
                                      .whiteEB, // 🔹 Your desired border color
                                  width: 1, // 🔹 Border thickness
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  venue.images!.first,
                                  height: 120,
                                  width: 140,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 6,
                              right: 6,
                              child: GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: SvgPicture.asset(
                                    'assets/svgIcon/close_circle_icon.svg'),
                              ),
                            )
                          ])
                        : SizedBox.shrink(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
