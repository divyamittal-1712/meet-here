import 'package:base_flutter/base/base_state.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/helpers/page_identifier.dart';
import 'package:base_flutter/ui/common/app_bar_widget.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/dashboard/navigator/home_navigator.dart';
import 'package:base_flutter/ui/dashboard/vm/home_view_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends BaseState<HomeScreen,HomeViewModel> implements HomeNavigator{

  @override
  AppBarWidget? buildAppBar() {
    return null;
  }

  @override
  Widget buildBody() {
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
                    SvgPicture.asset('assets/svgIcon/location.svg'),
                    const SizedBox(width: 4),
                    Text("Locate Me", style: AppTextStyles.text7_16.copyWith(color: AppColors.black37)),
                    Padding(
                      padding: const EdgeInsets.only(left: 5.0,top: 3),
                      child: SvgPicture.asset('assets/svgIcon/drop_down_icon.svg'),
                    ),
                    const Spacer(),
                    const Icon(Icons.notifications_none),
                    const SizedBox(width: 12),
                    CircleAvatar(
                      radius: 16,
                      backgroundImage: AssetImage('assets/images/profile.png'),
                    ),
                  ],
                ),
                // const SizedBox(height: 2),
                Text("Select location/enter manually", style: AppTextStyles.text5_12),

                const SizedBox(height: 16),

                // Search box
                Container(
                  height: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    // color: AppColors.whiteE9,
                    border: Border.all( //  border style
                      color: AppColors.whiteE9, // change to AppColors.borderGray if needed
                      width: 1,
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children:  [
                      SvgPicture.asset('assets/svgIcon/search_icon.svg'),
                      SizedBox(width: 8),
                      // Text("Search venues & events", style: TextStyle(color: Colors.grey)),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Search venues & events",
                            hintStyle: AppTextStyles.text4_16,
                            border: InputBorder.none, // remove default underline
                            isDense: true,
                          ),
                          style: TextStyle(fontSize: 14),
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
                    Text("Radius", style: AppTextStyles.text4_16.copyWith(fontSize: 14)),
                    // const SizedBox(width: 4),
                    Expanded(
                      child: Slider(
                        value: 10,
                        min: 0,
                        max: 100,
                        activeColor: Color(0xFF514EA1),
                        onChanged: (val) {},
                      ),
                    ),
                    Text("10 Mil", style: AppTextStyles.text6_14.copyWith(color: AppColors.grayAF)),
                  ],
                ),

                Text("Nothing Found", style: AppTextStyles.text5_12),
              ],
            ),
          ),

          // Enable location section
          Expanded(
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
                    padding: WidgetStateProperty.all(EdgeInsets.symmetric(horizontal: 32, vertical: 12))),
                    // style: ElevatedButton.styleFrom(
                    //   backgroundColor: const Color(0xFF514EA1),
                    //   shape: RoundedRectangleBorder(
                    //     borderRadius: BorderRadius.circular(24),
                    //   ),
                    //   // padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                    // ),
                    onPressed: () {},
                    child: Text("ENABLE LOCATION",style: AppTextStyles.text7_16,),
                  ),
                ],
              ),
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
  PageIdentifier getPageIdentifier() => PageIdentifier.home;

  @override
  void loadPageData({value}) {

  }

  @override
  Future<bool> provideOnWillPopScopeCallBack() {
    throw UnimplementedError();
  }
}
