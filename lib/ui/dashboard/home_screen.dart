import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/dashboard/navigator/home_navigator.dart';
import 'package:base_flutter/ui/dashboard/vm/home_view_model.dart';
import 'package:base_flutter/ui/venue_list/venue_list_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../../helpers/mixin/auth_mixin.dart';
import '../common/loader_helper.dart';
import '../notification/notification.dart';
import 'dialog/venue_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends BaseState<HomeScreen, HomeViewModel>
    implements HomeNavigator {
  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  @override
  void initState() {
    super.initState();
    // viewModel.checkPermissionAndFetchLocation();
    viewModel.init();
    viewModel.profileImageSet();
    print("ppp");
  }

  late GoogleMapController mapController;

  @override
  Widget buildBody() {
    return Consumer<HomeViewModel>(builder: (context, viewModel, _) {

      return SafeArea(
        child: Column(
          children: [
            // Top location/search section
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top row with location and profile icon
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            SvgPicture.asset('assets/svgIcon/location.svg'),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                viewModel.currentAddress.isEmpty
                                    ? "Locate Me"
                                    : viewModel.currentAddress,
                                style: AppTextStyles.text7_16
                                    .copyWith(color: AppColors.black37),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 5.0, top: 3, right: 10),
                              child: SvgPicture.asset(
                                  'assets/svgIcon/drop_down_icon.svg'),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          InkWell(
                              onTap: () {
                                push(widget: NotificationScreen());
                              },
                              child: SvgPicture.asset(
                                  'assets/svgIcon/notification_icon.svg')),
                          const SizedBox(width: 12),
                          CircleAvatar(
                            radius: 16,
                            backgroundColor: Colors.grey[200],
                            child: ClipOval(
                              child: CachedNetworkImage(
                                imageUrl: viewModel.profileImage ?? "",
                                fit: BoxFit.cover,
                                width: 32,
                                height: 32,
                                placeholder: (context, url) => const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                ),
                                errorWidget: (context, url, error) =>
                                const Icon(Icons.person, size: 16),
                              ),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                  // const SizedBox(height: 2),
                  Text("Select location/enter manually",
                      style: AppTextStyles.text5_12),

                  const SizedBox(height: 16),

                  // Search box
                  Container(
                    height: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      // color: AppColors.whiteE9,
                      border: Border.all(
                        //  border style
                        color: AppColors.whiteE9,
                        // change to AppColors.borderGray if needed
                        width: 1,
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        SvgPicture.asset('assets/svgIcon/search_icon.svg'),
                        SizedBox(width: 8),
                        // Text("Search venues & events", style: TextStyle(color: Colors.grey)),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "Search venues & events",
                              hintStyle: AppTextStyles.text4_16,
                              border: InputBorder.none,
                              // remove default underline
                              isDense: true,
                            ),
                            style: AppTextStyles.text5_16,
                            onChanged: viewModel.updateSearchQuery,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Radius Slider
                  Row(
                    children: [
                      SvgPicture.asset('assets/svgIcon/radius_icon.svg'),
                      const SizedBox(width: 4),
                      Text("Radius",
                          style: AppTextStyles.text4_16.copyWith(fontSize: 14)),
                      // Expanded(
                      //   child: Slider(
                      //     value: viewModel.radius,
                      //     min: 1,
                      //     max: 100,
                      //     activeColor: Color(0xFF514EA1),
                      //     onChanged: (val) {
                      //       viewModel.updateRadius(val);
                      //     },
                      //   ),
                      // ),
                      Expanded(
                        child: Slider(
                          value: viewModel.radiusMiles,
                          min: 0, max: 100, divisions: 50,
                          activeColor: Color(0xFF514EA1),
                          label: '${viewModel.radiusMiles.toStringAsFixed(0)} mi',
                          onChanged: viewModel.setRadiusMiles,                // live: circle+markers
                          onChangeEnd: (_) => viewModel.reRegisterGeofencesAndTick(), // heavy: fences
                        ),
                      ),
                      Text("${viewModel.radiusMiles.toStringAsFixed(2)} Mil",
                          style: AppTextStyles.text6_14
                              .copyWith(color: AppColors.grayAF)),
                    ],
                  ),

                  viewModel.visibleVenues.isEmpty
                      ? Text("Nothing Found", style: AppTextStyles.text5_12)
                      : Text("${viewModel.visibleVenues.length} Venues Found",
                          style: AppTextStyles.text5_12),
                ],
              ),
            ),

            viewModel.isCheckingLocation
                ? Center(child: LoadingHelper.buildLoadingWidget())
                : viewModel.permissionGranted
                    ? _buildMap(viewModel.currentLocation ?? const LatLng(0, 0))
                    : _buildPermissionPrompt(context),
          ],
        ),
      );
    });
  }

  Widget _buildPermissionPrompt(BuildContext context) {
    return Expanded(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Can’t Fetch Venues",
                style: AppTextStyles.text7_24.copyWith(color: AppColors.black)),
            const SizedBox(height: 6),
            Text(
              "Enable location to view venues near\nyou and start exploring",
              style: AppTextStyles.text4_16.copyWith(fontSize: 14),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: AppTextStyles.btnStyle.copyWith(
                  padding: WidgetStateProperty.all(
                      EdgeInsets.symmetric(horizontal: 32, vertical: 12))),
              onPressed: () {
                viewModel.checkPermissionAndFetchLocation();
              },
              child: Text(
                "ENABLE LOCATION",
                style: AppTextStyles.text7_16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMap(LatLng? location) {
    return Expanded(
      child: Stack(
        children: [
          location == null
              ? const Center(child: CircularProgressIndicator())
              : GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: viewModel.currentLocation ?? const LatLng(0, 0),
                    zoom: 12,
                  ),
                  markers: viewModel.markers,
                  circles: viewModel.circles,
                  // Your custom markers
                  onMapCreated: (GoogleMapController controller) {
                    if (mounted) {
                      setState(() {
                        mapController = controller;
                        controller.animateCamera(CameraUpdate.newLatLngZoom(location, 15));
                      });
                    }
                  },
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                  zoomControlsEnabled: false,
                ),
// Center loader when loading
          if (viewModel.isLoading)
            Container(
              color: Colors.black.withOpacity(0.3), // optional: dim background
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),

          /// Bottom carousel over map
          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Container(
              // color: AppColors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  viewModel.venueList.isNotEmpty
                      ? Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Nearby Venues",
                                  style: AppTextStyles.text7_14),
                              InkWell(
                                onTap: () {
                                  push(
                                      widget: VenueListScreen(
                                    venueList: viewModel.venueList,
                                  ));
                                },
                                child: Text("See All",
                                    style: AppTextStyles.text7_14.copyWith(
                                        color: AppColors.primaryColor)),
                              ),
                            ],
                          ),
                        )
                      : SizedBox.shrink(),
                  const SizedBox(height: 11),
                  viewModel.visibleVenues.isNotEmpty
                      ? SizedBox(
                          height: 100,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: viewModel.visibleVenues.length,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemBuilder: (context, index) => _venueCard(index),
                          ),
                        )
                      : SizedBox.shrink(),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _venueCard(int index) {
    var venue = viewModel.visibleVenues[index];
    return InkWell(
      onTap: () {
        showVenueDialog(context, viewModel.visibleVenues[index], viewModel);
      },
      child: Container(
        width: 180,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(blurRadius: 4, color: Colors.black12)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SvgPicture.asset('assets/svgIcon/venue_location_icon.svg'),
                SizedBox(
                  width: 6,
                ),
                Text(
                  venue.venueName ?? '',
                  style:
                      AppTextStyles.text6_14.copyWith(color: AppColors.black37),
                ),
              ],
            ),
            SizedBox(
              height: 13,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 5.0),
                  child:
                      SvgPicture.asset('assets/svgIcon/venue_person_icon.svg'),
                ),
                SizedBox(
                  width: 6,
                ),
                Flexible(
                    child: Text(
                        "${venue.totalCheckedInUsers} checked-in · ${venue.distanceInMiles?.toStringAsFixed(2)}mi")),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  getNavigator() {
    return this;
  }

  @override
  PageIdentifier getPageIdentifier() => PageIdentifier.home;

  @override
  void loadPageData({value}) {}

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    return Future.value(true);
  }
}
