import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/venue_list/navigator/venue_list_navigator.dart';
import 'package:base_flutter/ui/venue_list/vm/venue_list_view_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../data/models/dashboard/dashboard_response.dart';
import '../common/loader_helper.dart';
import '../venue_details/venue_detail_screen.dart';

class VenueListScreen extends StatefulWidget {
  final List<VenueList>? venueList;

  const VenueListScreen({super.key, this.venueList});

  @override
  State<VenueListScreen> createState() => _VenueListScreenState();
}

class _VenueListScreenState
    extends BaseState<VenueListScreen, VenueListViewModel>
    implements VenueListNavigator {
  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  @override
  Widget buildBody() {
    var venues = widget.venueList ?? [];
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: Text("ALL VENUES", style: AppTextStyles.text7_20),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: SvgPicture.asset('assets/svgIcon/arrow_left_icon.svg'),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: venues.isEmpty
          ? Center(child: LoadingHelper.buildLoadingWidget())
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: venues.length,
              separatorBuilder: (_, __) => SizedBox(height: 8),
              itemBuilder: (context, index) {
                final venue = venues[index];
                return InkWell(
                  onTap: () {
                    push(
                        widget: VenueDetailScreen(
                      venueId: venue.id.toString(),
                    ));
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(color: Colors.black12, blurRadius: 4)
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors.blueF3,
                                    borderRadius: BorderRadius.circular(25),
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
                                const SizedBox(height: 8),
                                Text(
                                  venue.venueName ?? '',
                                  style: AppTextStyles.text6_16,
                                ),
                                const SizedBox(height: 15),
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
                        ),
                        venue.images?.isNotEmpty == true
                            ? Padding(
                                padding: const EdgeInsets.only(
                                    right: 9.0, top: 9, bottom: 9),
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: CachedNetworkImage(
                                      imageUrl: venue.images!.first,
                                      // bust cache
                                      useOldImageOnUrlChange: false,
                                      width: 129,
                                      height: 110,
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) {
                                        return Container(
                                          width: 129,
                                          height: 110,
                                          color: Colors.grey[200],
                                          alignment: Alignment.center,
                                          child: CircularProgressIndicator(
                                              color: Colors.blue),
                                        );
                                      },
                                      errorWidget: (context, url, error) =>
                                          Container(
                                        width: 129,
                                        height: 110,
                                        alignment: Alignment.center,
                                        color: Colors.grey[300],
                                        child: const Icon(Icons.broken_image,
                                            color: Colors.grey),
                                      ),
                                    )),
                              )
                            : SizedBox.shrink(),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  @override
  getNavigator() {
    return this;
  }

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.venueList;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    return Future.value(true);
  }
}
