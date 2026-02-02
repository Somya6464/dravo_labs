import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gradko_app/utils/permissions/permission_strings.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionPopUp {
  static const TextStyle _titleTextStyle = TextStyle(fontSize: 18);

  static Future<Object> showCameraPermissionPopUp(BuildContext context) async {
    bool isCameraPermission = false;
    var status = await Permission.camera.status;
    if (status == PermissionStatus.denied || status == PermissionStatus.permanentlyDenied) {
      if (context.mounted) {
        return showDialog(
          context: context,
          builder: (ctx) => CupertinoAlertDialog(
            title: const Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: Text(
                  PermissionStrings.cameraTitleText,
                  style: _titleTextStyle,
                )),
            content: const Text(PermissionStrings.cameraDesText),
            actions: <Widget>[
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.of(ctx).pop(false);
                  },
                  child: const Text("Don't Allow", style: TextStyle(fontSize: 18)),
                ),
              ),
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.of(ctx).pop(true);
                  },
                  child: const Text("OK", style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ).then((value) {
          isCameraPermission = value;
          return isCameraPermission;
        });
      }
    }
    return isCameraPermission;
  }
}
