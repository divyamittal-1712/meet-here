import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/dashboard/home_screen.dart';
import 'package:base_flutter/ui/venue_scanner/venue_scanner_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../profile/profile_screen.dart';
import '../venue_details/venue_detail_screen.dart';

class DashboardScreen extends StatefulWidget {
  final String? venueId;
  const DashboardScreen({super.key,this.venueId});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with WidgetsBindingObserver {
  int currentIndex = 0;
  final List<Widget> _pages = [
    const HomeScreen(),
    const ProfileScreen(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  bool _keyboardVisible = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    print("venueID ${widget.venueId}");
    if (widget.venueId?.isNotEmpty == true) {
      debugPrint("Deep linking available: ${widget.venueId}");
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => VenueDetailScreen(
              venueId: widget.venueId,
            ),
          ),
        );
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    final bottomInset = WidgetsBinding.instance.window.viewInsets.bottom;
    setState(() {
      _keyboardVisible = bottomInset > 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      // Prevents layout jump
      extendBody: true,
      body: _pages[currentIndex],

      floatingActionButton: AnimatedPadding(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.only(bottom: _keyboardVisible ? 100 : 0),
        child: GestureDetector(
          onTap: (){
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const VenueScannerScreen()), // replace with your actual scanner screen class
            );
          },
          child: SvgPicture.asset(
            'assets/svgIcon/scanner_icon.svg', // Replace with your icon
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            _buildNavItem(
                selectedIcon: 'assets/svgIcon/home_icon.svg',
                unselectedIcon: 'assets/svgIcon/home_gray_icon.svg',
                label: 'Home',
                index: 0),
            _buildNavItem(
                selectedIcon: 'assets/svgIcon/profile_icon.svg',
                unselectedIcon: 'assets/svgIcon/profile_gray_icon.svg',
                label: 'Profile',
                index: 1),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
      {required String selectedIcon,
      required String unselectedIcon,
      required String label,
      required int index}) {
    final isSelected = currentIndex == index;
    return GestureDetector(
      onTap: () => _onTabTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 10),
          // Icon(icon, color: isSelected ? Colors.black : Colors.grey),
          // SvgPicture.asset(icon,color: isSelected ? Colors.black : Colors.grey,),
          SvgPicture.asset(
            isSelected ? selectedIcon : unselectedIcon,
          ),
          Text(
            label,
            style: AppTextStyles.textDm_5_12.copyWith(
              color: isSelected ? AppColors.black16 : AppColors.gray9B,
            ),
          ),
        ],
      ),
    );
  }
}
