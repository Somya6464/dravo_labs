import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/db/model/tube_model.dart';
import 'package:gradko_app/network/viewmodel/tube_viewmodel.dart';
import 'package:gradko_app/screens/edit_tube_screen.dart';
import 'package:gradko_app/screens/tube_off_screen.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:gradko_app/utils/extensions.dart';
import 'package:gradko_app/utils/formatter.dart';
import 'package:gradko_app/utils/image_assets.dart';
import 'package:gradko_app/utils/navigation_helper.dart';
import 'package:gradko_app/utils/strings.dart';
import 'package:gradko_app/widgets/bottomsheets/tube_missing_notes_bottom_sheet.dart';
import 'package:gradko_app/widgets/heading_text_widget.dart';
import 'package:gradko_app/widgets/text_widget.dart';
import 'package:provider/provider.dart';

import '../../utils/dimens.dart';

class TimeOnItemWidget extends StatefulWidget {
  const TimeOnItemWidget({super.key, required this.project, required this.tube, this.wasTubeMissing = false});

  @override
  State<TimeOnItemWidget> createState() => _TimeOnItemWidgetState();

  final Project project;
  final TubeModel tube;
  final bool wasTubeMissing;
}

class _TimeOnItemWidgetState extends State<TimeOnItemWidget> {
  // Future<void> _reportMissing(TubeModel tube) async {
  //   tube.tubeStatus = TubeStatus.missing;
  //   await DatabaseProvider().updateTube(tube);
  // }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: roundedCornersDecoration(),
      width: double.maxFinite,
      child: Padding(
        padding: const EdgeInsets.only(left: dimen15, right: dimen16, top: dimen7),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                if (widget.wasTubeMissing == true) Navigator.of(context).pop();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ChangeNotifierProvider(
                      create: (_) => TubeViewmodel(),
                      child: EditTubeScreen(
                        project: widget.project,
                        tube: widget.tube,
                      ),
                    ),
                  ),
                );
              },
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: HeadingTextWidget(
                          text: widget.tube.locationName ?? '',
                          textSize: dimen24,
                        ),
                      ),
                      widget.tube.isSynced == true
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
                        text: widget.tube.tubeNumber ?? '',
                        textSize: dimen16,
                      ),
                      spacing(width: 12.sp),
                      TextWidget(
                        text: widget.tube.tubeType ?? '',
                        textSize: dimen16,
                        fontColor: primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  spacing(height: dimen12),
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: dimen17),
                        child: TextWidget(
                          text: StringConsts.on,
                          fontWeight: FontWeight.bold,
                          textSize: dimen16,
                        ),
                      ),
                      Image.asset(ImageAssets.calenderIcon),
                      spacing(width: dimen5),
                      Expanded(
                          child: TextWidget(
                        text: Formatter.formatToUiDate(widget.tube.dateOn),
                        textSize: dimen15,
                      )),
                      Image.asset(ImageAssets.clockIcon),
                      spacing(width: dimen5),
                      Expanded(
                          child: TextWidget(
                        text: Formatter.formatToUiTime(widget.tube.timeOn),
                        textSize: dimen15,
                      )),
                    ],
                  ),
                  spacing(height: dimen17),
                  Divider(
                    color: backgroundColor,
                    thickness: dividerThickness,
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: dimen10, bottom: dimen12),
                    child: InkWell(
                      onTap: () {
                        if (widget.wasTubeMissing == true) Navigator.of(context).pop();
                        showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            builder: (context) {
                              return ChangeNotifierProvider(
                                create: (_) => TubeViewmodel(),
                                child: TubeMissingNotesBottomSheet(tube: widget.tube),
                              );
                            });
                      },
                      child: TextWidget(
                        textAlign: TextAlign.center,
                        text: StringConsts.reportMissing,
                        fontWeight: FontWeight.bold,
                        textSize: dimen16,
                        fontColor: errorColor,
                      ),
                    ),
                  ),
                ),
                VerticalDivider(
                  thickness: dividerThickness,
                  color: backgroundColor,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: dimen10, bottom: dimen12),
                    child: InkWell(
                      onTap: () {
                        if (widget.wasTubeMissing == true) Navigator.of(context).pop();
                        NavigationHelper.navigateTo(
                            context,
                            ChangeNotifierProvider(
                              create: (_) => TubeViewmodel(),
                              child: TubeOffScreen(
                                code: widget.tube.tubeNumber ?? '',
                                tube: widget.tube,
                                showBarcodeAlert: widget.wasTubeMissing == true ? true : false,
                              ),
                            ));
                      },
                      child: TextWidget(
                        textAlign: TextAlign.center,
                        text: StringConsts.timeOff,
                        fontWeight: FontWeight.bold,
                        textSize: dimen16,
                        fontColor: primaryColor,
                      ),
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
