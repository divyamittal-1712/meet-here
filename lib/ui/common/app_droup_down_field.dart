import 'package:base_flutter/ui/common/input_error.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:base_flutter/constants/colors.dart';

import '../../constants/app_text_style.dart';

class AppDropdownField extends StatelessWidget {
  final String label;
  final String hint;
  final List<String> items;
  final String? value;
  final Function(String?) onChanged;
  final String? iconPath;
  final TextStyle? textStyle;

  const AppDropdownField({
    super.key,
    required this.label,
    required this.hint,
    required this.items,
    required this.value,
    required this.onChanged,
    this.iconPath,
    this.textStyle,
  });

  DropdownStyleData dropdownStyleData() {
    return DropdownStyleData(
      maxHeight: 200,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.whiteE9),
      ),
      elevation: 2,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$label*",
          style: textStyle ?? AppTextStyles.text5_14,
        ),
        const SizedBox(height: 4),
        DropdownButtonFormField2<String>(
          value: value,
          isExpanded: true,
          decoration: commonInputDecoration(
            hintText: hint,
            // contentPadding: EdgeInsets.only(
            //     bottom: 32, left: 16,right: 16),
          ),
          hint: Text(
            hint,
style: AppTextStyles.text4_14.copyWith(color: AppColors.gray80),
          ),
          items: items
              .map((item) => DropdownMenuItem<String>(
            value: item,
            child: Text(item, style: const TextStyle(fontSize: 14)),
          ))
              .toList(),
          onChanged: onChanged,
          dropdownStyleData: dropdownStyleData(),

          // Set button height and padding
          buttonStyleData: const ButtonStyleData(
            // height: 48,
            // padding: EdgeInsets.symmetric(horizontal: 12),
          ),

          // Use custom icon if provided
          iconStyleData: IconStyleData(
            icon: iconPath != null
                ? SvgPicture.asset(iconPath!, height: 6, width: 6)
                : const Icon(Icons.arrow_drop_down),
            iconSize: 20,
            iconEnabledColor: Colors.black,
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
