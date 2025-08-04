import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/data/models/userProfile/user_profile_response.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:flutter/material.dart';

class ProfileBottomSheet extends StatelessWidget {
  final VoidCallback onTap;
  final UserProfileResponse? response;
  const ProfileBottomSheet({super.key, required this.onTap,required this.response});

  @override
  Widget build(BuildContext context) {
    print("profileDaat $response");
    if (response == null) return SizedBox.shrink();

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
                  Text(
                    "MY PROFILE",
                    style: AppTextStyles.text7_16.copyWith(color: AppColors.black),
                  ),
                  const SizedBox(width: 24), // Space to balance close icon
                ],
              ),
              const SizedBox(height: 20),

              // Profile fields
              _buildField("First Name*", response?.firstName ?? ''),
              _buildField("Last Name*", response?.lastName ?? ''),
              _buildField("Age*", response?.age.toString() ?? ''),
              _buildField("Gender*", response?.gender ?? ""),
              _buildField("Here For*", response?.promtName ?? ""),
              _buildField("Short Bio", response?.shortBio ?? ""),
              _buildField("KYC Verify", response?.kycFile ?? "", isLink: true),

              SizedBox(
                height: MediaQuery.of(context).size.height * 0.07, // roughly 70 on 800px screen
              ),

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
                  child: Text(
                    "EDIT DETAILS",
                    style: AppTextStyles.text7_16,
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
        Text(
          label,
          style: AppTextStyles.text5_14,
        ),
        const SizedBox(height: 2),
        isLink
            ? GestureDetector(
                onTap: () {
                  // open document link
                },
                child: Text(
                   value,
                  style: AppTextStyles.text4_14U,
                ),
              )
            : Text(
                value,
                style: AppTextStyles.text7_14.copyWith(color: AppColors.black33)
              ),
        const Divider(height: 20),
      ],
    );
  }
}
