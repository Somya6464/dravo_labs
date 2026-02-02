import 'package:flutter/material.dart';
import 'package:gradko_app/utils/font_family.dart';

import '../utils/custom_colors.dart';

class MainListItem extends StatelessWidget {
  const MainListItem({super.key, required this.title, this.synced = false, this.canShowSyncIcon = true});

  final String title;
  final bool synced;
  final bool canShowSyncIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(12))),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(fontFamily: FontFamily.openSans, color: textColor, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            if (canShowSyncIcon) synced ? SizedBox() : Icon(Icons.sync_disabled, color: trashIconColor),
            Image.asset("assets/images/arrow_right.png")
          ],
        ),
      ),
    );
  }
}
