import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradko_app/screens/edit_missing_tube_screen.dart';
import 'package:gradko_app/utils/formatter.dart';
import 'package:provider/provider.dart';

import '../../db/model/project.dart';
import '../../db/model/tube_model.dart';
import '../../network/viewmodel/tube_viewmodel.dart';
import '../../screens/edit_tube_screen.dart';
import '../../utils/custom_colors.dart';
import '../../utils/dimens.dart';
import '../../utils/extensions.dart';
import '../../utils/image_assets.dart';
import '../../utils/strings.dart';
import '../heading_text_widget.dart';
import '../text_widget.dart';

class TimeOffItemWidget extends StatefulWidget {
  const TimeOffItemWidget({super.key, this.project, this.tube});

  @override
  State<TimeOffItemWidget> createState() => _TimeOffItemWidgetState();

  final Project? project;
  final TubeModel? tube;
}

class _TimeOffItemWidgetState extends State<TimeOffItemWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if ((widget.tube?.missingNotes ?? "").isNotEmpty) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChangeNotifierProvider(
                create: (_) => TubeViewmodel(),
                child: EditMissingTubeScreen(
                  project: widget.project!,
                  tube: widget.tube!,
                ),
              ),
            ),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChangeNotifierProvider(
                create: (_) => TubeViewmodel(),
                child: EditTubeScreen(
                  project: widget.project!,
                  tube: widget.tube!,
                ),
              ),
            ),
          );
        }
      },
      child: Container(
        decoration: roundedCornersDecorationSecondary(),
        width: double.maxFinite,
        child: Padding(
          padding: const EdgeInsets.only(left: dimen15, right: dimen16, top: dimen7),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: HeadingTextWidget(
                      text: widget.tube?.locationName ?? 'Wales Street',
                      textSize: dimen24,
                    ),
                  ),
                  widget.tube?.isSynced == true
                      ? SizedBox()
                      : Icon(
                          Icons.sync_disabled,
                          color: trashIconColor,
                        ),
                ],
              ),
              Row(
                children: [
                  TextWidget(
                    text: widget.tube?.tubeNumber ?? '123456',
                    textSize: dimen16,
                    fontWeight: FontWeight.w400,
                  ),
                  spacing(width: 12.sp),
                  TextWidget(
                    text: widget.tube?.tubeType ?? 'Nitrogen Dioxide',
                    textSize: dimen16,
                    fontWeight: FontWeight.w600,
                    fontColor: primaryColor,
                  )
                ],
              ),
              spacing(height: dimen12),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: dimen17, left: 1.7),
                    child: TextWidget(
                      text: "${StringConsts.on} ",
                      fontWeight: FontWeight.bold,
                      textSize: dimen16,
                    ),
                  ),
                  Image.asset(ImageAssets.calenderIcon),
                  spacing(width: dimen5),
                  Expanded(
                      child: TextWidget(
                    text: Formatter.formatToUiDate(widget.tube?.dateOn),
                    textSize: dimen15,
                  )),
                  Image.asset(ImageAssets.clockIcon),
                  spacing(width: dimen5),
                  Expanded(
                      child: TextWidget(
                    text: Formatter.formatToUiTime(widget.tube?.timeOn),
                    textSize: dimen15,
                  )),
                ],
              ),
              spacing(height: dimen7),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: dimen17),
                    child: TextWidget(
                      text: StringConsts.off,
                      fontWeight: FontWeight.bold,
                      textSize: dimen16,
                    ),
                  ),
                  Image.asset(ImageAssets.calenderIcon),
                  spacing(width: dimen5),
                  Expanded(
                      child: TextWidget(
                    text: Formatter.formatToUiDate(widget.tube?.dateOff),
                    textSize: dimen15,
                  )),
                  Image.asset(ImageAssets.clockIcon),
                  spacing(width: dimen5),
                  Expanded(
                      child: TextWidget(
                    text: Formatter.formatToUiTime(widget.tube?.timeOff),
                    textSize: dimen15,
                  )),
                ],
              ),
              spacing(height: dimen17),
            ],
          ),
        ),
      ),
    );
  }
}
