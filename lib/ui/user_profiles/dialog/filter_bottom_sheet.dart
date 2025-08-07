import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/data/models/prompt/prompt_response.dart';
import 'package:base_flutter/ui/user_profiles/vm/user_profile_view_model.dart';
import 'package:flutter/material.dart';

import '../../../constants/colors.dart';
import '../../common/app_btn.dart';

void showFilterBottomSheet(BuildContext context, UserProfileViewModel viewModel) {
  List<bool> selections = [false, true, false];
  RangeValues currentRange = const RangeValues(32, 34);
  String selectedHereFor = "";

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setModalState) {
          bool isLoading = viewModel.promptList.isEmpty;

          List<Color> promptColors = [
            Color.fromRGBO(255, 221, 237, 0.3),
            Color.fromRGBO(204, 248, 255, 0.3),
            Color.fromRGBO(255, 224, 246, 0.3),
            Color.fromRGBO(255, 233, 189, 0.3),
          ];

          if (isLoading) {
            viewModel.callGetPrompts().then((_) {
              setModalState(() {});
            });

            return Container(
              height: MediaQuery.of(context).size.height * 0.5,
              alignment: Alignment.center,
              child: const CircularProgressIndicator(),
            );
          }

          List<Prompts> hereForOptions = viewModel.promptList;

          // ✅ Filter count calculation
          int filterCount = 0;
          if (selections.contains(true)) filterCount++;
          if (currentRange != const RangeValues(32, 34)) filterCount++;
          if (selectedHereFor.isNotEmpty) filterCount++;

          return Padding(
            padding: MediaQuery.of(context).viewInsets,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.9,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              decoration:  BoxDecoration(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40), topRight: Radius.circular(40)),
                color: AppColors.white,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Top drag handle
                  Center(
                    child: Container(
                      height: 5,
                      width: 66,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: AppColors.listTileColor,
                      ),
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
                          decoration: const BoxDecoration(
                            color: Colors.black,
                            shape: BoxShape.circle,
                          ),
                          child:  Center(
                            child: Icon(Icons.close, color: AppColors.white, size: 18),
                          ),
                        ),
                      ),
                      const SizedBox(width: 2),
                       Text("FILTERS", style: AppTextStyles.text5_20),
                      TextButton(
                        onPressed: () {
                          setModalState(() {
                            selections = [false, true, false];
                            currentRange = const RangeValues(32, 34);
                            selectedHereFor = "";
                          });
                        },
                        child: Text(
                          "Clear all",
                          style: AppTextStyles.text5_16.copyWith(color: AppColors.primaryColor),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                   Text("I'm interested in", style: AppTextStyles.text5_16),
                  const SizedBox(height: 20),
                  Center(
                    child: SizedBox(
                      width: 362,
                      child: ToggleButtons(
                        borderRadius: BorderRadius.circular(12),
                        isSelected: selections,
                        onPressed: (index) {
                          setModalState(() {
                            for (int i = 0; i < selections.length; i++) {
                              selections[i] = i == index;
                            }
                          });
                        },
                        selectedColor: Colors.white,
                        fillColor: AppColors.primaryColor,
                        color: AppColors.primaryColor,
                        constraints: const BoxConstraints(minHeight: 40, minWidth: 0),
                        children: const [
                          SizedBox(width: 118, child: Center(child: Text("Men"))),
                          SizedBox(width: 118, child: Center(child: Text("Women"))),
                          SizedBox(width: 118, child: Center(child: Text("Other"))),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                       Text("Age range", style: AppTextStyles.text5_16),
                      Text(
                        "${currentRange.start.toInt()} - ${currentRange.end.toInt()}",
                        style: AppTextStyles.text7_20B.copyWith(color: AppColors.primaryColor),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 2,
                      activeTrackColor: AppColors.primaryColor,
                      inactiveTrackColor: AppColors.lineColor,
                      overlayShape: SliderComponentShape.noOverlay,
                      tickMarkShape: SliderTickMarkShape.noTickMark,
                    ),
                    child: RangeSlider(
                      values: currentRange,
                      min: 18,
                      max: 60,
                      onChanged: (RangeValues values) {
                        setModalState(() {
                          currentRange = values;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text("Here for", style: AppTextStyles.text5_16),
                  const SizedBox(height: 20),
                  Expanded(
                    child: ListView.builder(
                      itemCount: hereForOptions.length,
                      itemBuilder: (context, index) {
                        final option = hereForOptions[index];
                        return _buildHereForTileRadio(
                          title: option.categoryName ?? "",
                          backgroundColor: promptColors[index % promptColors.length],
                          selectedHereFor: selectedHereFor,
                          onTap: (title) => setModalState(() {
                            selectedHereFor = selectedHereFor == title ? "" : title;
                          }),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 40),
                  Center(
                    child: AppButton(
                      text: "APPLY CHANGES ($filterCount)",
                      onPressed: () {
                        final genders = ["Men", "Women", "Other"];
                        String selectedGender = "";
                        for (int i = 0; i < selections.length; i++) {
                          if (selections[i]) {
                            selectedGender = genders[i];
                            break;
                          }
                        }

                        int? selectedPromptId;
                        for (var prompt in viewModel.promptList) {
                          if (prompt.categoryName == selectedHereFor) {
                            selectedPromptId = prompt.id;
                            break;
                          }
                        }

                        viewModel.callStartConnection(
                          // gender: [selectedGender],
                          // ageRange: currentRange,
                          // venueId: viewModel.venueId,
                          // interactionPromptId: selectedPromptId,
                          gender: [selectedGender],
                          ageRange:  currentRange,
                          venueId:  viewModel.venueId!,
                          interactionPromptId:  selectedPromptId
                        );

                        Navigator.pop(context);
                      },
                      height: 56,
                      width: 370,
                    ),
                  ),

                ],
              ),
            ),
          );
        },
      );
    },
  );
}



Widget _buildHereForTileRadio({
  required String title,
  required Color backgroundColor,
  required String selectedHereFor,
  required void Function(String title) onTap,
}) {
  bool isSelected = selectedHereFor == title;

  return GestureDetector(
    onTap: () => onTap(title),
    child: Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: isSelected
            ? Border.all(color: AppColors.primaryColor?.withOpacity(0.5) ?? Colors.blue, width: 2)
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppTextStyles.text5_16.copyWith(
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected
                  ? AppColors.primaryColor
                  : Colors.transparent,
              border: Border.all(
                color: AppColors.primaryColor ?? Colors.blue,
                width: 2,
              ),
            ),
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: isSelected ? 8 : 0,
                height: isSelected ? 8 : 0,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
class FilterOption {
  final String title;
  final Color backgroundColor;

  FilterOption({
    required this.title,
    required this.backgroundColor,
  });
}

