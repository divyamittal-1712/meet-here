import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:base_flutter/ui/settings/custom_tile.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  bool isNotificationSwitched=false;
  bool isLocationSwitched=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const CircleAvatar(
              backgroundColor: Color(0xFFF1F1F8),
              radius: 16,
              child: Icon(Icons.arrow_back_ios, size: 16, color: Colors.black),
            ),
          ),
        ),
        title: TextView(text: "SETTINGS",size: 16,weight: FontWeight.w500,)
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30,),
            CustomTile(leadingIcon: Icons.notifications_outlined, title: "Notification", trailing: Switch(
              value: isNotificationSwitched,
              onChanged: (value) {
                setState(() {
                  isNotificationSwitched = value;
                });
              },
              activeColor: Colors.white, // Thumb color when ON
              activeTrackColor: AppColors.primaryColor, // Track color when ON
              inactiveThumbColor: Colors.white, // Thumb color when OFF
              inactiveTrackColor: Colors.grey, // Track color when OFF
            ),

            ),
            SizedBox(height: 20,),
            CustomTile(leadingIcon: FontAwesomeIcons.locationDot, title: "Location Permission", trailing: Switch(
              value: isNotificationSwitched,
              onChanged: (value) {
                setState(() {
                  isNotificationSwitched = value;
                });
              },
              activeColor: Colors.white, // Thumb color when ON
              activeTrackColor: AppColors.primaryColor, // Track color when ON
              inactiveThumbColor: Colors.white, // Thumb color when OFF
              inactiveTrackColor: Colors.grey, // Track color when OFF
            ),),
            SizedBox(height: 20,),
            CustomTile(leadingIcon: Icons.person, title: "Deactivate Account",
              trailing: Icon(Icons.arrow_forward_ios,color: AppColors.black33,size: 14,),
              subtitle: "It will get temporary inactive"
            ),SizedBox(height: 20,),
            CustomTile(leadingIcon: Icons.delete_outline, title: "Delete Account",
              trailing: Icon(Icons.arrow_forward_ios,color: AppColors.black33,size: 14,),
              subtitle: "All your data will be lost"
            ),
          ],
        ),
      ),
    );
  }
}
