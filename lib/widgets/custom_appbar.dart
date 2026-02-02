import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:gradko_app/utils/dimens.dart';
import 'package:gradko_app/utils/font_family.dart';
import 'package:gradko_app/widgets/internet_icon.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.appbarColor,
    this.appBarTitle,
    this.backIconColor,
    this.isImageTitle = false,
  });

  final double height = appBarHeight;
  final Color? appbarColor;
  final String? appBarTitle;
  final Color? backIconColor;
  final bool isImageTitle;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      title: isImageTitle
          ? Image.asset(
              "assets/images/gradko_logo_white.png",
              height: 35,
            )
          : Text(
              appBarTitle ?? "",
              style: const TextStyle(fontFamily: FontFamily.openSans, color: Colors.white, fontSize: dimen18, fontWeight: FontWeight.bold),
            ),
      backgroundColor: appbarColor ?? backgroundColor,
      leading: IconButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        icon: const Icon(Icons.arrow_back),
        color: backIconColor ?? Colors.white,
      ),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: 20.w),
          child: const InternetIcon(),
        )
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
