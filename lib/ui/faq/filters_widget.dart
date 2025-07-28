import 'package:base_flutter/ui/common/text_view.dart';
import 'package:flutter/material.dart';

class FilterChipButton extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const FilterChipButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isSelected ? Colors.deepPurple : const Color(0xFFF1F1F8);
    final textColor = isSelected ? Colors.white : Colors.black;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(30),
        ),
        child: TextView(
          text: text,
          size: 16,
          weight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }
}
