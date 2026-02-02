import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/button_primary.dart';
import '../../widgets/button_primary_outline.dart';
import '../image_assets.dart';
import '../strings.dart';

class AlertDelete {
  static Future<void> showActionDialog({
    BuildContext? context,
    String? description,
    required GestureTapCallback onPositiveClick,
    GestureTapCallback? onNegativeClick,
  }) async {
    await showDialog<void>(
      context: context!,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () {
            return Future.value(false);
          },
          child: Platform.isIOS
              ? SizedBox(
                  width: 325.w,
                  height: 273.h,
                  child: CupertinoAlertDialog(
                    title: Text(
                      StringConsts.alert,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                        fontSize: 22.sp,
                      ),
                    ),
                    content: Text(
                      description!,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    actions: [
                      CupertinoDialogAction(
                        onPressed: () => Navigator.pop(context),
                        child: SizedBox(
                          width: 120.w,
                          height: 48.h,
                          child: ButtonPrimaryOutline(
                            buttonTitle: StringConsts.cancel,
                          ),
                        ),
                      ),
                      CupertinoDialogAction(
                        onPressed: onPositiveClick,
                        child: SizedBox(
                          width: 120.w,
                          height: 48.h,
                          child: ButtonPrimary(
                            buttonTitle: StringConsts.delete,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : SizedBox(
                  width: 325.w,
                  height: 273.h,
                  child: AlertDialog(
                    icon: Image.asset(
                      ImageAssets.alertIcon,
                      width: 58.w,
                      height: 58.h,
                    ),
                    surfaceTintColor: Colors.white,
                    title: Text(
                      StringConsts.alert,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                        fontSize: 22.sp,
                      ),
                    ),
                    content: SizedBox(
                      width: 320.w,
                      height: 25.h,
                      child: Center(
                        child: Text(
                          description!,
                          maxLines: 2,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ),
                    actions: [
                      SizedBox(
                        width: 110.w,
                        height: 48.h,
                        child: InkWell(
                          onTap: () => Navigator.pop(context),
                          child: ButtonPrimaryOutline(
                            buttonTitle: StringConsts.cancel,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 110.w,
                        height: 48.h,
                        child: InkWell(
                          onTap: () {
                            onPositiveClick();
                          },
                          child: ButtonPrimary(
                            buttonTitle: StringConsts.delete,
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
}
