import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/people%20at%20venue/chat_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PeopleAtVenue extends StatefulWidget {
  const PeopleAtVenue({super.key});

  @override
  State<PeopleAtVenue> createState() => _PeopleAtVenueState();
}

class _PeopleAtVenueState extends State<PeopleAtVenue> {
  bool isFreeValid = false;
  List<bool> _selections = [false, true, false];

  // Initialize as empty or a default value
  void showFilterBottomSheet(BuildContext context) {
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
                      SizedBox(width: 10,),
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



                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Age range",
                        style: AppTextStyles.text5_16,
                      ),
                      Text(
                        "${_currentRange.start.toInt()} - ${_currentRange.end.toInt()}",
                        style: AppTextStyles.text7_20B
                            .copyWith(color: AppColors.primaryColor),
                      ),
                    ],
                  ),
                  RangeSlider(
                    values: _currentRange,
                    min: 18,
                    max: 60,
                    divisions: 42,
                    activeColor: AppColors.primaryColor,
                    inactiveColor: AppColors.lineColor,
                    onChanged: (RangeValues values) {
                      setModalState(() {
                        _currentRange = values;
                      });
                    },
                  ),
                  SizedBox(
                    height: 35,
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
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        _buildHereForTile(
                          title: "Business",
                          defaultColor: AppColors.blueColor,
                          selectedColor: AppColors.darkBlueColor,
                          selectedSvgPath: "assets/svgIcon/business_bold.svg",
                          unselectedSvgPath:
                              "assets/svgIcon/business_light.svg",
                          selectedTextColor: Colors.white,
                          selectedHereFor: _selectedHereFor,
                          onTap: (title) => setModalState(() {
                            _selectedHereFor = title;
                          }),
                        ),
                        _buildHereForTile(
                          title: "Dating",
                          defaultColor: AppColors.pinkF6,
                          selectedSvgPath: "assets/svgIcon/heart-bold.svg",
                          unselectedSvgPath: "assets/svgIcon/heart-light.svg",
                          selectedColor: AppColors.pink7A,
                          selectedTextColor: Colors.white,
                          selectedHereFor: _selectedHereFor,
                          onTap: (title) => setModalState(() {
                            _selectedHereFor = title;
                          }),
                        ),
                        _buildHereForTile(
                          title: "Networking",
                          defaultColor: AppColors.pinkF6,
                          selectedSvgPath: "assets/svgIcon/global-bold.svg",
                          unselectedSvgPath: "assets/svgIcon/global-light.svg",
                          selectedColor: AppColors.pink8A,
                          selectedTextColor: Colors.white,
                          selectedHereFor: _selectedHereFor,
                          onTap: (title) => setModalState(() {
                            _selectedHereFor = title;
                          }),
                        ),
                        _buildHereForTile(
                          title: "Friendship",
                          defaultColor: AppColors.yellowBD,
                          selectedColor: AppColors.mustardColor,
                          selectedSvgPath: "assets/svgIcon/user-bold.svg",
                          unselectedSvgPath: "assets/svgIcon/user-light.svg",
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
              height: 48,
              width: 48,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: SvgPicture.asset("assets/svgIcon/arrow_left_icon.svg"),
            )),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset("assets/svgIcon/location_fill.svg"),
            Text(
              " The Urban Loft",
              style:
                  AppTextStyles.text5_14Semi.copyWith(color: AppColors.black),
            ),
          ],
        ),
        actions: [
          ChatNotificationIcon(
            height: 32,
            width: 32,
            color: AppColors.whiteF2,
            bubbleHeight: 10,
            bubbleWidth: 10,
            onTap: () {
              // showFilterBottomSheet(context);
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              height: 32,
              width: 32,
              decoration: BoxDecoration(
                color: AppColors.whiteF2,
                shape: BoxShape.circle,
              ),
              child: Center(
                  child: GestureDetector(
                onTap: () => showFilterBottomSheet(context),
                child: SvgPicture.asset("assets/svgIcon/filter.svg"),
              )),
            ),
          )
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Image.asset("assets/images/door.png")),
          SizedBox(
            height: 15,
          ),
          Text(
            isFreeValid ? "No More People!" : "Free Profile Visits Over!",
            style: AppTextStyles.text5_32,
          ),
          Text(
            isFreeValid
                ? "Wait for more people to come at venue, till\nthen buy a beer and enjoy!"
                : "You can wait for 30 minutes to refresh or subscribe\nto get all profile visits.",
            textAlign: TextAlign.center,
            style: AppTextStyles.text4_14.copyWith(color: AppColors.black33),
          ),
          SizedBox(
            height: 30,
          ),
          AppButton(
              text: isFreeValid
                  ? "CHECK MORE VENUES NEARBY"
                  : "CHECK SUBSCRIPTION PLANS",
              height: 56,
              onPressed: () {
                // Add your verification logic here
              }),
        ],
      ),
    );
  }
}
