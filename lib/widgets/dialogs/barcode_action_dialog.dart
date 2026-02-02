import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/image_assets.dart';
import '../../utils/strings.dart';
import '../../widgets/button_primary.dart';

class BarcodeActionDialog {
  static Future<void> show({
    required BuildContext context,
    required GestureTapCallback onPositiveClick,
  }) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () => Future.value(false),
          child: Platform.isIOS
              ? CupertinoAlertDialog(
                  title: Stack(
                    children: [
                      // Title content
                      Padding(
                        padding: EdgeInsets.only(top: 24.h),
                        child: Text(
                          StringConsts.barcodeActionDescription,
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                            fontSize: 22.sp,
                          ),
                        ),
                      ),
                      // Close button positioned absolute top right
                      Positioned(
                        right: 0,
                        top: 0,
                        child: GestureDetector(
                          onTap: onPositiveClick,
                          child: CircleAvatar(
                            radius: 12,
                            backgroundColor: Colors.grey.shade300,
                            child: const Icon(
                              Icons.close,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    CupertinoDialogAction(
                      onPressed: onPositiveClick,
                      child: SizedBox(
                        width: 240.w,
                        height: 48.h,
                        child: const ButtonPrimary(
                          buttonTitle: StringConsts.continueButton,
                        ),
                      ),
                    ),
                  ],
                )
              : AlertDialog(
                  icon: Stack(
                    children: [
                      Center(
                        child: Image.asset(
                          ImageAssets.alertIcon,
                          width: 68.w,
                          height: 68.h,
                        ),
                      ),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: MaterialButton(
                          minWidth: 0,
                          height: 0,
                          padding: EdgeInsets.zero,
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          onPressed: () {
                            onPositiveClick();
                          },
                          child: CircleAvatar(
                            radius: 12,
                            backgroundColor: Colors.grey.shade300,
                            child: Icon(
                              Icons.close,
                              size: 16.sp,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  surfaceTintColor: Colors.white,
                  title: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Title content
                      Padding(
                        padding: EdgeInsets.only(top: 8.h),
                        child: Text(
                          StringConsts.barcodeActionDescription,
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 20.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    SizedBox(
                      width: 240.w,
                      height: 48.h,
                      child: InkWell(
                        onTap: onPositiveClick,
                        child: const ButtonPrimary(
                          buttonTitle: StringConsts.continueButton,
                        ),
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
