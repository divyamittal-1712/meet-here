// import 'package:base_flutter/base/base_state.dart';
// import 'package:base_flutter/constants/app_text_style.dart';
// import 'package:base_flutter/constants/colors.dart';
// import 'package:base_flutter/helpers/page_identifier.dart';
// import 'package:base_flutter/ui/common/app_bar_widget.dart';
// import 'package:base_flutter/ui/common/text_view.dart';
// import 'package:base_flutter/ui/profile/navigator/profile_navigator.dart';
// import 'package:base_flutter/ui/profile/vm/profile_view_model.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// class EditProfileScreen extends StatefulWidget {
//   const EditProfileScreen({super.key});
//
//   @override
//   State<EditProfileScreen> createState() => _EditProfileScreenState();
// }
//
// class _EditProfileScreenState extends BaseState<EditProfileScreen,EditProfileViewModel> implements EditProfileNavigator {
//   @override
//   AppBarWidget? buildAppBar() {
//     return null;
//   }
//   @override
//   Widget buildBody() {
//     final screenHeight = MediaQuery.of(context).size.height;
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         centerTitle: true,
//         backgroundColor: Colors.transparent,
//         leading: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg"),
//         title: Text(
//           "EDIT",
//           style: AppTextStyles.text5_16,
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {},
//             child: Text(
//               "RESET",
//               style: AppTextStyles.text5_16,
//             ),
//           )
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(
//               height: screenHeight / 40,
//             ),
//             TextView(
//               text: "First Name*",
//               size: 14,
//               weight: FontWeight.w500,
//               color: AppColors.black33,
//             )
//           ],
//         ),
//       ),
//     );
//   }
//   @override
//   getNavigator() {
//     return this;
//   }
//
//   @override
//   PageIdentifier getPageIdentifier() => PageIdentifier.editProfile;
//
//   @override
//   void loadPageData({value}) {}
//
//   @override
//   Future<bool> provideOnWillPopScopeCallBack() {
//     throw UnimplementedError();
//   }
//
// }
