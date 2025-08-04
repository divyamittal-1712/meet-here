

import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/ui/common/text_view.dart';
import 'package:flutter/material.dart';

class AppBarWidget extends StatefulWidget implements PreferredSizeWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  final isDashboard;
  final String title;
  final Widget? location;
  final Function()? onTap;

  const AppBarWidget(this.scaffoldKey,
      {this.title = "", this.isDashboard = false, this.location, Key? key, this.onTap, })
      : super(key: key);

  @override
  State<AppBarWidget> createState() => _AppBarWidgetState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _AppBarWidgetState extends State<AppBarWidget> {
  @override
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        height: kToolbarHeight,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Left icon (menu or back)
            // Align(
            //   alignment: Alignment.centerLeft,
            //   child: IconButton(
            //     onPressed: () {
            //       widget.isDashboard
            //           ? widget.scaffoldKey.currentState!.openDrawer()
            //           : Navigator.pop(context);
            //     },
            //     icon: Icon(
            //       widget.isDashboard ? Icons.menu : Icons.arrow_back_rounded,
            //       color: Colors.black,
            //     ),
            //   ),
            // ),

            // Center title or location
            Align(
              alignment: Alignment.center,
              child: widget.location ??
                  TextView(
                    text: widget.title,
                    weight: FontWeight.w400,
                    textAlign: TextAlign.center,
                  ),
            ),

            // Right icon (logout or notifications)
            Align(
              alignment: Alignment.centerRight,
              child: widget.isDashboard
                  ? IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none_outlined),
              )
                  : Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Container(
                  height: 32,
                  width: 32,
                  decoration: BoxDecoration(
                    color: AppColors.whiteE9,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      iconSize: 18,
                      onPressed: widget.onTap,
                      icon: Icon(
                        Icons.logout,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
