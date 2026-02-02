import 'dart:io';

import 'package:permission_handler/permission_handler.dart';

class PermissionHelper {
  static Future<void> requestGalleryPermission(Function(bool) callback) async {
    if (Platform.isAndroid) {
      final int version = _androidVersion();

      if (version >= 29 && version < 33) {
        PermissionStatus storagePermission = await Permission.storage.request();
        callback(storagePermission.isGranted);
      } else if (version >= 33) {
        // PermissionStatus imagePermission = await Permission.photos.request();
        callback(true);
      } else {
        PermissionStatus storagePermission = await Permission.storage.request();
        callback(storagePermission.isGranted);
      }
    }
  }

  static int _androidVersion() {
    return int.parse(
        Platform.operatingSystemVersion.split(' ')[1].split('.')[0]);
  }
}
