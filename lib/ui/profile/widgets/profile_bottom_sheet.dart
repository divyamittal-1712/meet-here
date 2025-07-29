import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:flutter/material.dart';

class ProfileBottomSheet extends StatelessWidget {
  final VoidCallback onTap;
  const ProfileBottomSheet({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return SizedBox(
      height: screenHeight * 0.9,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle indicator
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
                margin: const EdgeInsets.only(bottom: 16),
              ),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.close,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                  TextView(
                    text: "MY PROFILE",
                    weight: FontWeight.w700,
                    size: 16,
                    typeFace: TypeFace.bold,
                  ),
                  const SizedBox(width: 24), // Space to balance close icon
                ],
              ),
              const SizedBox(height: 20),

              // Profile fields
              _buildField("First Name*", "Michelle"),
              _buildField("Last Name*", "Marsh"),
              _buildField("Age*", "26"),
              _buildField("Gender*", "Male"),
              _buildField("Here For*", "Dating"),
              _buildField("Short Bio",
                  "Labore quaerat molestiae suscipit numquam enim quas quia maiores alias."),
              _buildField("KYC Verify", "Passport_michelle.pdf", isLink: true),

              const SizedBox(height: 30),

              // Edit Details Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    onTap();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: TextView(
                    text: "EDIT DETAILS",
                    size: 16,
                    color: AppColors.white,
                    weight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(String label, String value, {bool isLink = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        TextView(
          text: label,
          size: 14,
          color: AppColors.black33,
          typeFace: TypeFace.medium,
        ),
        const SizedBox(height: 4),
        isLink
            ? GestureDetector(
                onTap: () {
                  // open document link
                },
                child: TextView(
                  text: value,
                  size: 14,
                  weight: FontWeight.w700,
                  typeFace: TypeFace.bold,
                  color: AppColors.primaryColor,
                  style: TextDecoration.underline,
                ),
              )
            : Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
        const Divider(height: 20),
      ],
    );
  }
}
