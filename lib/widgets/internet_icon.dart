import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradko_app/network/viewmodel/internet_status_provider.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:provider/provider.dart';

class InternetIcon extends StatelessWidget {
  const InternetIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final quality = context.watch<InternetStatusProvider>().quality;

    return quality == InternetQuality.slow
        ? Icon(
            Icons.wifi_2_bar,
            color: errorColor,
            size: 25.h,
          )
        : quality == InternetQuality.disconnected
            ? Icon(
                Icons.wifi_off_outlined,
                color: trashIconColor,
                size: 25.h,
              )
            : Icon(
                Icons.wifi,
                color: greenColor,
                size: 25.h,
              );
  }
}
