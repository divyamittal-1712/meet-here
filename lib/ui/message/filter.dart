// import 'package:base_flutter/constants/app_text_style.dart';
// import 'package:flutter/material.dart';
// import 'package:base_flutter/constants/colors.dart'; // Make sure AppColors is imported
//
// class SegmentedFilter extends StatefulWidget {
//   const SegmentedFilter({super.key});
//
//   @override
//   _SegmentedFilterState createState() => _SegmentedFilterState();
// }
//
// class _SegmentedFilterState extends State<SegmentedFilter> {
//   int selectedIndex = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 48,
//       width: 370,
//       decoration: BoxDecoration(
//         color: Color(0xFFE6E6F5), // Light purple background
//         borderRadius: BorderRadius.circular(32),
//       ),
//       child: Row(
//         children: [
//           buildTab("SEND", 0),
//           buildTab("RECEIVED", 1),
//         ],
//       ),
//     );
//   }
//
//   Widget buildTab(String title, int index) {
//     bool isSelected = selectedIndex == index;
//
//     return Expanded(
//       child: GestureDetector(
//         onTap: () {
//           setState(() {
//             selectedIndex = index;
//           });
//         },
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: AnimatedContainer(
//             duration: Duration(milliseconds: 200),
//             height: 32,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(32),
//               color: isSelected ? AppColors.primaryColor : Colors.transparent,
//             ),
//             alignment: Alignment.center,
//             child: Text(
//               title,
//               style: AppTextStyles.text7_14.copyWith(color: isSelected?AppColors.white:AppColors.gray80),
//               // style: TextStyle(
//               //   fontWeight: FontWeight.w700,
//               //   color: isSelected ? Colors.white : Colors.grey,
//               // ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
