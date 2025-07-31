import 'package:base_flutter/constants/app_text_style.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../constants/colors.dart';
import '../../common/app_btn.dart';
import '../../common/text_view.dart';

void showFilterBottomSheet(BuildContext context) {
  List<bool> _selections = [false, true, false];
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      RangeValues _currentRange = const RangeValues(32, 34);
      String _selectedHereFor = "";
      return StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            height: MediaQuery.of(context).size.height * 0.9,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40)),
              color: AppColors.white,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    height: 5,
                    width: 66,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: AppColors.listTileColor),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: 33.33,
                        width: 33.33,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(
                            Icons.close,
                            color: AppColors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 2,),
                    Text(
                      "FILTERS",
                      style: AppTextStyles.text5_20,
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Clear all",
                        style: AppTextStyles.text5_16.copyWith(color: AppColors.primaryColor),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 30,
                ),
                Text(
                  "I'm interested in",
                  style: AppTextStyles.text5_16,
                ),
                SizedBox(
                  height: 20,
                ),
                Center(
                  child: Container(
                    width: 362,
                    child: ToggleButtons(
                      borderRadius: BorderRadius.circular(12),
                      isSelected: _selections,
                      onPressed: (index) {
                        setModalState(() {
                          for (int i = 0; i < _selections.length; i++) {
                            _selections[i] = i == index;
                          }
                        });
                      },
                      selectedColor: Colors.white,
                      fillColor: AppColors.primaryColor,
                      color: AppColors.primaryColor,
                      constraints: const BoxConstraints(minHeight: 40, minWidth: 0),
                      children: const [
                        SizedBox(
                          width: 118, // Reduced from 120
                          child: Center(child: Text("Men")),
                        ),
                        SizedBox(
                          width: 118,
                          child: Center(child: Text("Women")),
                        ),
                        SizedBox(
                          width: 118,
                          child: Center(child: Text("Other")),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Age range",
                      style: AppTextStyles.text5_16,
                    ),
                    Text(

                      "${_currentRange.start.toInt()} - ${_currentRange.end.toInt()}",
                      style: AppTextStyles.text7_20B.copyWith(color: AppColors.primaryColor),
                    ),
                  ],
                ),
                SizedBox(height: 30,),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 2, // 👈 Decrease this for thinner line
                    activeTrackColor: AppColors.primaryColor,
                    inactiveTrackColor: AppColors.lineColor,

                    overlayShape: SliderComponentShape.noOverlay,
                    tickMarkShape: SliderTickMarkShape.noTickMark, // 👈 Hides dots if you had divisions
                  ),
                  child: RangeSlider(
                    values: _currentRange,
                    min: 18,
                    max: 60,
                    onChanged: (RangeValues values) {
                      setModalState(() {
                        _currentRange = values;
                      });
                    },
                  ),
                ),

                SizedBox(
                  height: 30,
                ),
                Text(
                  "Here for",
                  style: AppTextStyles.text5_16,
                ),
                SizedBox(
                  height: 20,
                ),
                Center(
                  child: Wrap(
                    spacing: 14,
                    runSpacing: 14,
                    children: [
                      _buildHereForTile(
                        title: "Business",
                        selectedSvgPath: "assets/svgIcon/business_bold.svg",
                        unselectedSvgPath: "assets/svgIcon/business_light.svg",
                        defaultColor: AppColors.blueColor,
                        selectedColor: AppColors.darkBlueColor,
                        selectedTextColor: Colors.white,
                        selectedHereFor: _selectedHereFor,
                        onTap: (title) => setModalState(() {
                          _selectedHereFor = title;
                        }),
                      ),
                      _buildHereForTile(
                        title: "Dating",
                        selectedSvgPath: "assets/svgIcon/heart-bold.svg",
                        unselectedSvgPath: "assets/svgIcon/heart-light.svg",
                        defaultColor: AppColors.lightPink,
                        selectedColor: AppColors.pink7A,
                        selectedTextColor: Colors.white,
                        selectedHereFor: _selectedHereFor,
                        onTap: (title) => setModalState(() {
                          _selectedHereFor = title;
                        }),
                      ),
                      _buildHereForTile(
                        title: "Networking",
                        selectedSvgPath: "assets/svgIcon/global-bold.svg",
                        unselectedSvgPath: "assets/svgIcon/global-light.svg",
                        defaultColor: AppColors.lightPink,
                        selectedColor: AppColors.pink7A,
                        selectedTextColor: Colors.white,
                        selectedHereFor: _selectedHereFor,
                        onTap: (title) => setModalState(() {
                          _selectedHereFor = title;
                        }),
                      ),_buildHereForTile(
                        title: "Friendship",
                        selectedSvgPath: "assets/svgIcon/user-bold.svg",
                        unselectedSvgPath: "assets/svgIcon/user-light.svg",
                        defaultColor: AppColors.yellowBD,
                        selectedColor: AppColors.mustardColor,
                        selectedTextColor: Colors.white,
                        selectedHereFor: _selectedHereFor,
                        onTap: (title) => setModalState(() {
                          _selectedHereFor = title;
                        }),
                      ),

                    ],
                  ),
                ),
                SizedBox(
                  height: 40,
                ),
                Center(
                    child: AppButton(
                      text: "APPLY CHANGES (2)",
                      onPressed: () {},
                      height: 56,
                      width: 370,
                    ))
              ],
            ),
          ),
        ),
      );
    },
  );

}


Widget _buildHereForTile({
  required String title,
  required String selectedSvgPath,
  required String unselectedSvgPath,
  required Color defaultColor,
  required Color selectedColor,
  required Color selectedTextColor,
  required String selectedHereFor,
  required void Function(String title) onTap,
}) {
  bool isSelected = selectedHereFor == title;

  return GestureDetector(
    onTap: () => onTap(title),
    child: Container(
      height: 131,
      width: 171,
      decoration: BoxDecoration(
        color: isSelected ? selectedColor : defaultColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            isSelected ? selectedSvgPath : unselectedSvgPath,
            height: 43,
            width: 43,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: AppTextStyles.text7_16.copyWith(
              color: isSelected ? selectedTextColor : AppColors.primaryColor,
            ),
          ),
        ],
      ),
    ),
  );
}
