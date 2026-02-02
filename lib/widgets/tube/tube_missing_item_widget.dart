import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/screens/edit_missing_tube_screen.dart';
import 'package:gradko_app/utils/extensions.dart';
import 'package:gradko_app/utils/formatter.dart';
import 'package:provider/provider.dart';
import '../../db/model/tube_model.dart';
import '../../network/viewmodel/sync_viewmodel.dart';
import '../../network/viewmodel/tube_viewmodel.dart';
import '../../utils/custom_colors.dart';
import '../../utils/dimens.dart';
import '../../utils/image_assets.dart';
import '../../utils/strings.dart';
import '../heading_text_widget.dart';
import '../loader_widget.dart';
import '../text_widget.dart';

class TubeMissingItemWidget extends StatefulWidget {
  const TubeMissingItemWidget({super.key, required this.tube, required this.project});
//  const TimeOffItemWidget({super.key, this.project, this.tube});
  @override
  State<TubeMissingItemWidget> createState() => _TubeMissingItemWidgetState();
  final Project project;
  final TubeModel tube;
}

class _TubeMissingItemWidgetState extends State<TubeMissingItemWidget> {
  Future<void> _deleteTube(BuildContext context) async {
    final tube = widget.tube;
    tube.isDeleted = true;
    tube.isEdited = false;
    tube.updatedAt = currentDateTimeWithoutMillis();
    printLog("Tube Time On : ${tube.toMap()}");
    await context.read<TubeViewmodel>().deleteTube(tube,context);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SyncViewmodel>(builder: (context, syncViewmodel, child) {
      return Container(
        child: syncViewmodel.isSyncing
            ? const LoaderWidget()
            : GestureDetector(
                onTap: () {
                  // NavigationHelper.navigateTo(
                  //     context,
                  //     ChangeNotifierProvider(
                  //       create: (_) => TubeViewmodel(),
                  //       child: TubeOffScreen(code: widget.tube.tubeNumber ?? '', tube: widget.tube),
                  //     ));

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChangeNotifierProvider(
                        create: (_) => TubeViewmodel(),
                        child: EditMissingTubeScreen(
                          project: widget.project,
                          tube: widget.tube,
                        ),
                      ),
                    ),
                  );
                },
                child: Container(
                  decoration: roundedCornersDecorationError(),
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
                            Row(
                              children: [
                                // InkWell(
                                //   onTap: () => AlertDelete.showActionDialog(
                                //       context: context,
                                //       description: AppStrings.deleteTubeAlert,
                                //       onPositiveClick: () async {
                                //         await _deleteTube(context).whenComplete(() {
                                //           syncViewmodel.navigateToDashboard();
                                //         });
                                //       },
                                //       onNegativeClick: () {
                                //         if (context.mounted) {
                                //           Navigator.of(context).pop();
                                //         }
                                //       }),
                                //   child: TextWidget(
                                //     text: StringConsts.delete,
                                //     textSize: dimen16,
                                //     fontColor: trashIconColor,
                                //     fontWeight: FontWeight.w600,
                                //   ),
                                // ),
                                Container()
                              ],
                            )
                          ],
                        ),
                        Row(
                          children: [
                            TextWidget(
                              text: widget.tube.tubeNumber ?? '',
                              textSize: dimen16,
                              fontWeight: FontWeight.w400,
                            ),
                            spacing(width: 12.sp),
                            Expanded(
                              child: TextWidget(
                                text: widget.tube.tubeType ?? 'Nitrogen Dioxide',
                                textSize: dimen16,
                                fontColor: primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Image.asset(
                              ImageAssets.warningIcon,
                              width: 24.sp,
                              height: 24.sp,
                            )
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
                      ],
                    ),
                  ),
                ),
              ),
      );
    });
  }
}
