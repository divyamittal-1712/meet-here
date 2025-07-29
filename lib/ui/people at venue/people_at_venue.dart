import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/people%20at%20venue/chat_icon.dart';
import 'package:flutter/material.dart';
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
              height: MediaQuery.of(context).size.height * 0.8,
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
                      TextView(
                        text: "FILTERS",
                        weight: FontWeight.w500,
                        size: 20,
                        typeFace: TypeFace.medium,
                      ),
                      TextButton(
                        onPressed: () {},
                        child: TextView(
                          text: "Clear all",
                          weight: FontWeight.w500,
                          size: 16,
                          typeFace: TypeFace.medium,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  TextView(
                    text: "I'm interested in",
                    size: 16,
                    weight: FontWeight.w500,
                    typeFace: TypeFace.medium,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Center(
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
                      color: Colors.black,
                      constraints:
                          const BoxConstraints(minHeight: 40, minWidth: 100),
                      children: const [
                        Text("Men"),
                        Text("Women"),
                        Text("Other"),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextView(
                        text: "Age range",
                        size: 16,
                        weight: FontWeight.w500,
                        typeFace: TypeFace.medium,
                      ),
                      TextView(
                        text:
                            "${_currentRange.start.toInt()} - ${_currentRange.end.toInt()}",
                        color: AppColors.primaryColor,
                        size: 20,
                        weight: FontWeight.w700,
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
                    height: 40,
                  ),
                  TextView(
                    text: "Here for",
                    size: 16,
                    weight: FontWeight.w500,
                    typeFace: TypeFace.medium,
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
                          icon: Icons.mark_email_read,
                          defaultColor: AppColors.blueColor,
                          iconColor: AppColors.primaryColor,
                          selectedColor: AppColors.darkBlueColor,
                          selectedIconColor: Colors.white,
                          selectedTextColor: Colors.white,
                          selectedHereFor: _selectedHereFor,
                          onTap: (title) => setModalState(() {
                            _selectedHereFor = title;
                          }),
                        ),
                        _buildHereForTile(
                          title: "Dating",
                          icon: Icons.favorite,
                          defaultColor: AppColors.pinkF6,
                          iconColor: AppColors.white,
                          selectedColor: AppColors.pink7A,
                          selectedIconColor: Colors.white,
                          selectedTextColor: Colors.white,
                          selectedHereFor: _selectedHereFor,
                          onTap: (title) => setModalState(() {
                            _selectedHereFor = title;
                          }),
                        ),
                        _buildHereForTile(
                          title: "Networking",
                          icon: Icons.language,
                          defaultColor: AppColors.pinkF6,
                          iconColor: AppColors.primaryColor,
                          selectedColor: AppColors.pink8A,
                          selectedIconColor: Colors.white,
                          selectedTextColor: Colors.white,
                          selectedHereFor: _selectedHereFor,
                          onTap: (title) => setModalState(() {
                            _selectedHereFor = title;
                          }),
                        ),
                        _buildHereForTile(
                          title: "Friendship",
                          icon: Icons.person_outline,
                          defaultColor: AppColors.yellowBD,
                          iconColor: AppColors.primaryColor,
                          selectedColor: AppColors.mustardColor,
                          selectedIconColor: Colors.white,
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
    required IconData icon,
    required Color defaultColor,
    required Color iconColor,
    required Color selectedColor,
    required Color selectedIconColor,
    required Color selectedTextColor,
    required String selectedHereFor,
    required void Function(String title) onTap,
  }) {
    bool isSelected = selectedHereFor == title;

    return GestureDetector(
      onTap: () => onTap(title),
      child: Container(
        height: 84,
        width: 150,
        decoration: BoxDecoration(
          color: isSelected ? selectedColor : defaultColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? selectedIconColor : iconColor,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: isSelected ? selectedTextColor : iconColor,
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
          child: Container(
            height: 32,
            width: 32,
            decoration: BoxDecoration(
              color: AppColors.whiteF2,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_back_ios,
                    size: 16,
                  )),
            ),
          ),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.location_on),
            TextView(
              text: " The Urban Loft",
              size: 14,
              weight: FontWeight.w500,
              typeFace: TypeFace.semiBold,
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
                child: IconButton(
                  icon: Icon(
                    FontAwesomeIcons.filter,
                    size: 16,
                  ),
                  onPressed: () => showFilterBottomSheet(context),
                ),
              ),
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
          TextView(
            text: isFreeValid ? "No More People!" : "Free Profile Visits Over!",
            size: 32,
          ),
          TextView(
            text: isFreeValid
                ? "Wait for more people to come at venue, till\nthen buy a beer and enjoy!"
                : "You can wait for 30 minutes to refresh or subscribe\nto get all profile visits.",
            size: 14,
            weight: FontWeight.w400,
            textAlign: TextAlign.center,
            color: AppColors.black33,
          ),
          SizedBox(
            height: 30,
          ),
          AppButton(
              text: isFreeValid
                  ? "CHECK MORE VENUES NEARBY"
                  : "CHECK SUBSCRIPTION PLANS",
              height: 56,
              width: 282,
              onPressed: () {
                // Add your verification logic here
              }),
        ],
      ),
    );
  }
}


