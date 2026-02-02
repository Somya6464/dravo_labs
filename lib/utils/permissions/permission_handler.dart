import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:permission_handler/permission_handler.dart';

import 'app_strings.dart';

enum PermissionRequiredFor { camera, gallery, microPhone, location }

class CheckPermission {
  static CheckPermission? _instance;
  factory CheckPermission() => _instance ??= CheckPermission._();
  CheckPermission._();

  //permission handling
  static Future<bool> getPermission(
      {required BuildContext context,
      required Permission permissionType,
      required PermissionRequiredFor requiredFor}) async {
    await permissionType.request();
    final permission = await permissionType.status;
    if (permission == PermissionStatus.granted ||
        permission == PermissionStatus.limited) {
      return true;
    } else {
      await permissionType.request().then((value) async {
        if (value == PermissionStatus.denied ||
            value == PermissionStatus.permanentlyDenied) {
          await showActionDialog(
            context: context,
            description: requiredFor == PermissionRequiredFor.microPhone
                ? AppStrings.txtMicroPhonePermission
                : requiredFor == PermissionRequiredFor.camera
                    ? AppStrings.txtCameraPermission
                    : requiredFor == PermissionRequiredFor.gallery
                        ? AppStrings.txtGalleryPermission
                        : requiredFor == PermissionRequiredFor.location
                            ? AppStrings.txtLocationPermission
                            : '',
            title: requiredFor == PermissionRequiredFor.microPhone
                ? AppStrings.txtThisAppNeedsMicroPhoneAccess
                : requiredFor == PermissionRequiredFor.camera
                    ? AppStrings.txtThisAppNeedsCameraAccess
                    : requiredFor == PermissionRequiredFor.gallery
                        ? Platform.isIOS
                            ? AppStrings.txtThisAppNeedsGalleryAccess
                            : AppStrings.txtThisAppNeedsStorageAccess
                        : requiredFor == PermissionRequiredFor.location
                            ? AppStrings.txtThisAppNeedsLocationAccess
                            : '',
          );
        }
      });
    }

    if (permission != PermissionStatus.granted ||
        permission == PermissionStatus.denied) {
      return false;
    } else {
      return true;
    }
  }

  /*------------- permission dialog while permission denied manual permission handling -------------*/
  static Future<void> showActionDialog({
    BuildContext? context,
    String? description,
    bool shouldShowNegative = true,
    String? positiveText,
    String? negativeText,
    Permission? permissionType,
    GestureTapCallback? onPositiveClick,
    GestureTapCallback? onNegativeClick,
    String title = '',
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
              ? CupertinoAlertDialog(
                  title: Text(
                    title,
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge!
                        .copyWith(color: Colors.black),
                  ),
                  content: Text(
                    description!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  actions: [
                    if (shouldShowNegative)
                      CupertinoDialogAction(
                        onPressed: onNegativeClick ??
                            () {
                              Navigator.pop(context);
                            },
                        child: Text(negativeText ?? AppStrings.cancel),
                      ),
                    CupertinoDialogAction(
                      onPressed: onPositiveClick ??
                          () {
                            Navigator.pop(context);
                            openAppSettings();
                          },
                      child: Text(positiveText ?? AppStrings.txtSettings),
                    ),
                  ],
                )
              : AlertDialog(
                  surfaceTintColor: Colors.white,
                  title: Text(
                    title,
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge!
                        .copyWith(color: Colors.black),
                  ),
                  content: Text(
                    description!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  actions: [
                    if (shouldShowNegative)
                      TextButton(
                        style: TextButton.styleFrom(
                          foregroundColor: primaryColor,
                          minimumSize: Size(85.w, 36.h),
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                        ),
                        onPressed: onNegativeClick ??
                            () {
                              Navigator.of(context).pop();
                            },
                        child: Text(
                          negativeText ?? AppStrings.cancel,
                          style: const TextStyle(color: Colors.black),
                        ),
                      ),
                    TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: primaryColor,
                        minimumSize: Size(85.w, 36.h),
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                      ),
                      onPressed: onPositiveClick ??
                          () {
                            Navigator.of(context).pop();
                            openAppSettings();
                          },
                      child: Text(
                        positiveText ?? AppStrings.txtOpenSettings,
                        style: const TextStyle(color: Colors.black),
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }

  /*static Future<Object> checkCameraPermission(BuildContext context) async {
    bool isCameraPermission = false;
    await Permission.camera.request().then((value) async {
      PrintLog.printLog('value: $value');
      if(value == PermissionStatus.denied || value == PermissionStatus.permanentlyDenied){
        await PermissionPopUp.showCameraPermissionPopUp(context).then((value) {
          if(value == true){
            openAppSettings();
          }
        } );
      }
    });

    final status = await Permission.camera.status;
    PrintLog.printLog('camera permission status: $status');
    if (status == PermissionStatus.granted) {
      PrintLog.printLog('Camera Permission granted');
    }else if (status == PermissionStatus.denied || status == PermissionStatus.permanentlyDenied) {
      await Permission.camera.request().then((value) async {
        PrintLog.printLog('value: $value');

        if(value == PermissionStatus.denied || value == PermissionStatus.permanentlyDenied){
          await PermissionPopUp.showCameraPermissionPopUp(context).then((value) {
            if(value == true){
              openAppSettings();
            }
          } );
        }
      });
    }

    PermissionStatus whenInUse = await Permission.camera.status;
    if (whenInUse == PermissionStatus.granted) isCameraPermission = true;

    return isCameraPermission;
  }*/
}
