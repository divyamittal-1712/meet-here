import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/app_btn.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:flutter/material.dart';

class ScanQr extends StatefulWidget {
  const ScanQr({super.key});

  @override
  State<ScanQr> createState() => _ScanQrState();
}

class _ScanQrState extends State<ScanQr> {
  @override
  Widget build(BuildContext context) {
    void showQrDialog(BuildContext context, {required bool isSuccess}) {
      showDialog(
        context: context,
        barrierDismissible: true,
        builder: (_) {
          return Dialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            backgroundColor: Colors.white,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Icon Circle
                      Container(
                        height: 64,
                        width: 64,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSuccess
                              ? AppColors.greenColor
                              : AppColors.errorRed,
                        ),
                        child: Icon(
                          isSuccess ? Icons.check : Icons.info_outline,
                          color: Colors.white,
                          size: 40,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Title
                      TextView(
                        text: isSuccess
                            ? 'Checked In\nSuccessfully!'
                            : 'Invalid QR Code',
                        weight: FontWeight.w800,
                        size: 24,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),

                      // Subtitle
                      if (isSuccess)
                        Column(
                          children: [
                            TextView(
                              text:
                                  'Start exploring and start connecting\nto people at Urban Loft!',
                              color: AppColors.gray80,
                              textAlign: TextAlign.center,
                              size: 14,
                              weight: FontWeight.w500,
                              typeFace: TypeFace.medium,
                            ),
                            const SizedBox(height: 16),
                            if (isSuccess)
                              Container(
                                height: 1,
                                width: 262,
                                decoration: BoxDecoration(
                                    gradient: LinearGradient(colors: [
                                  Color.fromRGBO(255, 255, 255, 1),
                                  Color.fromRGBO(175, 31, 36, 1),
                                  Color.fromRGBO(255, 255, 255, 1)
                                ])),
                              ),
                            const SizedBox(height: 16),
                            // Avatar List
                            Center(
                              child: SizedBox(
                                height: 40,
                                width: 26 + (13 * 16),
                                child: Stack(
                                  children: List.generate(14, (index) {
                                    final imageNames = [
                                      "one.jpg",
                                      "two.jpg",
                                      "three.jpg"
                                    ];
                                    return Positioned(
                                      left: index * 16.0,
                                      // Adjusted for tighter overlap
                                      child: Container(
                                        width: 26,
                                        height: 26,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              color: Colors.white, width: 2),
                                        ),
                                        child: CircleAvatar(
                                          radius: 13, // half of 26
                                          backgroundImage: AssetImage(
                                              "assets/images/${imageNames[index % 3]}"),
                                          backgroundColor: Colors.grey.shade200,
                                        ),
                                      ),
                                    );
                                  }),
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),
                            TextView(
                              text:
                                  '57 people are already here—just one\n“hello” away from your next new\nfriend! Dive in and make a connection!',
                              textAlign: TextAlign.center,
                              size: 14,
                              color: AppColors.gray80,
                              weight: FontWeight.w500,
                              typeFace: TypeFace.medium,
                            ),
                            const SizedBox(height: 12),
                            TextView(
                              text: 'Be respectful and friendly',
                              textAlign: TextAlign.center,
                              size: 12,
                              color: AppColors.gray80,
                            ),
                          ],
                        )
                      else
                        TextView(
                          text:
                              'Please try again or ask someone\nfor better clarity',
                          color: AppColors.gray80,
                          textAlign: TextAlign.center,
                          size: 14,
                        ),

                      const SizedBox(height: 24),

                      // Action Button
                      AppButton(
                        text: isSuccess ? "START CONNECTING" : "TRY AGAIN",
                        width: 292,
                        height: 49,
                        onPressed: () => Navigator.pop(context),
                        iconPath:
                            isSuccess ? "assets/svgIcon/connect.svg" : null,
                      ),
                    ],
                  ),
                ),

                // Close (X) Button
                Positioned(
                  top: 12,
                  right: 12,
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      height: 24,
                      width: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.whiteE9,
                      ),
                      child:
                          Icon(Icons.close, size: 20, color: AppColors.white),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    }
    void showConnectionRequestDialog(BuildContext context) {
      showDialog(
        context: context,
        barrierDismissible: true,
        builder: (_) {
          return Dialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            backgroundColor: Colors.white,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // User avatar
                      const CircleAvatar(
                        radius: 28,
                        backgroundImage: AssetImage("assets/images/one.jpg"), // Replace with your image path
                      ),
                      const SizedBox(height: 12),

                      // Message
                      const Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: "Emily ",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            TextSpan(
                              text: "sent a connection\nrequest.",
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 16),

                      // Prompt
                      Text(
                        "“Let's Dance”",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          foreground: Paint()
                            ..shader =  LinearGradient(
                              colors: <Color>[
                                Color.fromRGBO(144, 61, 129, 1),
                                Color.fromRGBO(185, 60, 126, 1),
                                Color.fromRGBO(220, 42, 117, 1),
                                Color.fromRGBO(236, 37, 111, 1),
                                Color.fromRGBO(238, 41, 100, 1),
                                Color.fromRGBO(238, 58, 85, 1),
                                Color.fromRGBO(240, 79, 71, 1),
                              ],
                            ).createShader(Rect.fromLTWH(0.0, 0.0, 200.0, 30.0)),
                        ),
                      ),


                      const SizedBox(height: 24),

                      // Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // View Profile
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                              side:  BorderSide(color: AppColors.listTileColor),
                            ),
                            onPressed: () {},
                            child:  TextView(
                              text: "VIEW PROFILE",
                              color: AppColors.primaryColor,
                              weight: FontWeight.w500,
                              size: 14,
                              typeFace: TypeFace.medium,
                            ),
                          ),
                          const SizedBox(width: 12),

                          // Accept Button
                          Container(
                            height: 52,
                            width: 130,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: AppColors.greenColor,
                              borderRadius: BorderRadius.circular(43),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children:  [
                                Icon(Icons.thumb_up_outlined, color: Colors.white, size: 14),
                                SizedBox(width: 5),
                                TextView(
                                  text: "ACCEPT",
                                  color: AppColors.white,
                                  weight: FontWeight.w700,
                                  size: 14,
                                  typeFace: TypeFace.bold,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Close Button
                  Positioned(
                    top: -12,
                    right: -12,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: 32,
                        width: 32,
                        decoration:  BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.whiteE9,
                        ),
                        child:  Icon(Icons.close, size: 20, color: AppColors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    }

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: AppButton(
          text: "Show Dialog",
          onPressed: () => showConnectionRequestDialog(context)
        ),
      ),
    );
  }
}
