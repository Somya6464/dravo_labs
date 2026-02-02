import 'package:flutter/material.dart';
import 'package:gradko_app/db/model/batch_model.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/db/model/tube_model.dart';
import 'package:gradko_app/network/viewmodel/sync_viewmodel.dart';
import 'package:gradko_app/network/viewmodel/tube_viewmodel.dart';
import 'package:gradko_app/screens/scanner_screen.dart';
import 'package:gradko_app/utils/image_assets.dart';
import 'package:gradko_app/widgets/bottomsheets/generate_submission_report_bottom_sheet.dart';
import 'package:gradko_app/widgets/bottomsheets/share_with_another_user_bottom_sheet.dart';
import 'package:gradko_app/widgets/button_secondary.dart';
import 'package:gradko_app/widgets/heading_text_widget.dart';
import 'package:gradko_app/widgets/loader_widget.dart';
import 'package:gradko_app/widgets/text_widget.dart';
import 'package:gradko_app/widgets/tube/time_off_item_widget.dart';
import 'package:gradko_app/widgets/tube/time_on_item_widget.dart';
import 'package:gradko_app/widgets/tube/tube_missing_item_widget.dart';
import 'package:provider/provider.dart';

import '../network/viewmodel/batch_viewmodel.dart';
import '../providers/database_provider.dart';
import '../utils/custom_colors.dart';
import '../utils/dimens.dart';
import '../utils/extensions.dart';
import '../utils/font_family.dart';
import '../utils/strings.dart';
import '../widgets/bottomsheets/update_batch_bottom_sheet.dart';
import '../widgets/custom_appbar.dart';

class TubesScreen extends StatefulWidget {
  const TubesScreen({super.key, required this.project, required this.batch});

  @override
  State<TubesScreen> createState() => _TubesScreenState();

  final Project project;
  final Batch batch;
}

class _TubesScreenState extends State<TubesScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<TubeViewmodel>(context, listen: false).getTubes(widget.project, context);
      context.read<BatchViewmodel>().changeBatchEdited(false);
    });
  }

  List<TubeModel> tubes = [];

  @override
  Widget build(BuildContext context) {
    final tubeViewModel = Provider.of<TubeViewmodel>(context);
    return Scaffold(
        backgroundColor: primaryColor,
        appBar: CustomAppBar(
          appbarColor: primaryColor,
          appBarTitle: StringConsts.tubes,
        ),
        body: context.watch<BatchViewmodel>().isBatchEdited
            ? const SizedBox()
            : Consumer<SyncViewmodel>(
                builder: (context, syncViewmodel, child) {
                  return syncViewmodel.isSyncing
                      ? const LoaderWidget()
                      : Container(
                          width: double.maxFinite,
                          height: double.maxFinite,
                          decoration: bottomSheetDecoration(),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: dimen20, vertical: dimen22),
                            child: Column(
                              children: [
                                Consumer<BatchViewmodel>(builder: (context, batchViewModel, child) {
                                  return batchViewModel.addBatchLoading
                                      ? const LoaderWidget()
                                      : Expanded(
                                          child: Container(
                                           margin: const EdgeInsets.only(bottom: 10),
                                           // color: Colors.green,
                                            child: SingleChildScrollView(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    widget.project.projectName!,
                                                    style: TextStyle(
                                                      fontFamily: FontFamily.openSans,
                                                      color: textColor,
                                                      fontSize: 22,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                  spacing(height: dimen13),
                                                  Text(
                                                    StringConsts.batches,
                                                    style: TextStyle(
                                                      fontFamily: FontFamily.openSans,
                                                      color: textColor,
                                                      fontSize: dimen13,
                                                      fontWeight: FontWeight.w500,
                                                    ),
                                                  ),
                                                  spacing(height: 11),
                                                  Container(
                                                    width: double.maxFinite,
                                                    padding: const EdgeInsets.symmetric(horizontal: dimen16),
                                                    decoration: roundedCornersDecoration(),
                                                    child: StreamBuilder<List<Batch>>(
                                                      stream: DatabaseProvider().watchBatches(widget.project.projectId),
                                                      builder: (context, snapshot) {
                                                        if (!snapshot.hasData || snapshot.data!.isEmpty) {
                                                          return Center(
                                                            child: Padding(
                                                              padding: const EdgeInsets.symmetric(vertical: dimen10),
                                                              child: Text(
                                                                StringConsts.noBatchesAvailablePleaseCreateOne,
                                                                style: const TextStyle(
                                                                  fontSize: dimen16,
                                                                  fontFamily: FontFamily.openSans,
                                                                  fontWeight: FontWeight.w500,
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        } else if (snapshot.hasData) {
                                                          final batches = snapshot.data!.where((data) =>
                                                              data.isDeleted == null || data.isDeleted == false);
                                                          return batchViewModel.isBatchEdited
                                                              ? const SizedBox()
                                                              : batchViewModel.getSelectedBatch == null ||
                                                                      !batches.contains(batchViewModel.getSelectedBatch)
                                                                  ? const SizedBox()
                                                                  : DropdownButtonHideUnderline(
                                                                      child: DropdownButton<Batch>(
                                                                        isExpanded: true,
                                                                        icon: Image.asset("assets/images/arrow_down.png"),
                                                                        value: batchViewModel.getSelectedBatch,
                                                                        items: batches.map((Batch batch) {
                                                                          return DropdownMenuItem<Batch>(
                                                                            value: batch,
                                                                            child: Text(
                                                                              batch.batchName,
                                                                              style: TextStyle(
                                                                                fontSize: dimen16,
                                                                                fontWeight: FontWeight.bold,
                                                                                color: textColor,
                                                                                fontFamily: FontFamily.openSans,
                                                                              ),
                                                                            ),
                                                                          );
                                                                        }).toList(),
                                                                        onChanged: (Batch? value) {
                                                                          batchViewModel.addSelectedBatch(value!);
                                                                        },
                                                                      ),
                                                                    );
                                                        }
                                                        return const SizedBox();
                                                      },
                                                    ),
                                                  ),
                                                  spacing(height: dimen12),
                                                  HeadingTextWidget(text: StringConsts.tubes),
                                                  spacing(height: dimen4),
                                                  InkWell(
                                                    onTap: () {
                                                      Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                          builder: (context) => ChangeNotifierProvider(
                                                            create: (_) => TubeViewmodel(),
                                                            child: ScannerScreen(project: widget.project),
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                    child: ButtonSecondary(buttonTitle: StringConsts.addNewTube),
                                                  ),
                                                  spacing(height: dimen15),
                                                  tubeViewModel.loading
                                                      ? const Center(child: CircularProgressIndicator())
                                                      : StreamBuilder<List<TubeModel>>(
                                                          stream: DatabaseProvider().watchTubeByBatch(
                                                              batchViewModel.getSelectedBatch?.batchName ?? '',
                                                              widget.project.projectId ?? '0'),
                                                          builder: (context, snapshot) {
                                                            if (snapshot.hasError) {
                                                              return _buildEmptyState(
                                                                  StringConsts.facingErrorWhileFetchingTubes);
                                                            } else if (snapshot.data == null || snapshot.data!.isEmpty) {
                                                              return _buildEmptyState(
                                                                  StringConsts.noTubeAvailableForThisBatchMsg);
                                                            } else {
                                                              final tubes = snapshot.data!;
                                                              return ListView.separated(
                                                                shrinkWrap:
                                                                    true, // Make ListView take only required space
                                                                physics:
                                                                    const NeverScrollableScrollPhysics(), // Disable internal scrolling
                                                                itemBuilder: (context, index) {
                                                                  return tubes[index].isDeleted != null &&
                                                                          tubes[index].isDeleted == true
                                                                      ? tubes.length == 1
                                                                          ? _buildEmptyState(
                                                                              StringConsts.noTubeAvailableForThisBatchMsg)
                                                                          : const SizedBox()
                                                                      : _buildTubeView(
                                                                          widget.project, tubes[index], context);
                                                                },
                                                                separatorBuilder: (context, index) {
                                                                  return tubes[index].isDeleted != null &&
                                                                          tubes[index].isDeleted == true
                                                                      ? const SizedBox()
                                                                      : spacing(height: dimen12);
                                                                },
                                                                itemCount: tubes.length,
                                                              );
                                                            }
                                                          },
                                                        ),
                                                  spacing(height: dimen12),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                }),
                                // Bottom buttons that stay fixed at the bottom of the screen
                                Consumer<BatchViewmodel>(builder: (context, batchViewModel, child) {
                                  return SingleChildScrollView(
                                    child: Column(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            showModalBottomSheet(
                                              context: context,
                                              isScrollControlled: true,
                                              builder: (context) {
                                                return ChangeNotifierProvider(
                                                  create: (_) => TubeViewmodel(),
                                                  child: UpdateBatchBottomSheet(
                                                    project: widget.project,
                                                    batch: widget.batch,
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                          child: ButtonSecondary(
                                            buttonTitle: StringConsts.editDeleteBatch,
                                            buttonColor: editDeleteBatchSheetColor,
                                            buttonIcon: ImageAssets.editIcon,
                                            textColor: Colors.white,
                                          ),
                                        ),
                                        spacing(height: dimen13),
                                        InkWell(
                                          onTap: () {
                                            showModalBottomSheet(
                                              context: context,
                                              isScrollControlled: true,
                                              builder: (context) {
                                                return ChangeNotifierProvider(
                                                  create: (_) => TubeViewmodel(),
                                                  child: ShareWithAnotherUserBottomSheet(
                                                    project: widget.project,
                                                    batch: batchViewModel.getSelectedBatch ?? widget.batch,
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                          child: ButtonSecondary(
                                            buttonTitle: StringConsts.shareWithAnotherUser,
                                            buttonColor: greenColor,
                                            buttonIcon: ImageAssets.shareIcon,
                                            textColor: Colors.white,
                                          ),
                                        ),
                                        spacing(height: dimen13),
                                        InkWell(
                                          onTap: () {
                                            showModalBottomSheet(
                                              context: context,
                                              isScrollControlled: true,
                                              builder: (context) {
                                                return ChangeNotifierProvider(
                                                  create: (_) => TubeViewmodel(),
                                                  child: GenerateSubmissionReportBottomSheet(
                                                    project: widget.project,
                                                    batch: batchViewModel.getSelectedBatch ?? widget.batch,
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                          child: ButtonSecondary(
                                            buttonTitle: StringConsts.generateSubmissionSheet,
                                            buttonColor: primaryColor,
                                            buttonIcon: ImageAssets.emailWhiteIcon,
                                            textColor: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),
                        );
                },
              ));
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: TextWidget(text: message),
    );
  }

  Widget _buildTubeView(Project project, TubeModel tube, BuildContext context) {
    switch (tube.tubeStatus) {
      case TubeStatus.timeOff:
        return TimeOffItemWidget(project: project, tube: tube);
      case TubeStatus.missing:
        return TubeMissingItemWidget(
          tube: tube,project: project
        );
      default:
        return TimeOnItemWidget(project: project, tube: tube);
    }
  }
}
