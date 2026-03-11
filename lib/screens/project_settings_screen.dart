import 'package:flutter/material.dart';
import 'package:gradko_app/db/model/batch_model.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/network/viewmodel/batch_viewmodel.dart';
import 'package:gradko_app/network/viewmodel/location_viewmodel.dart';
import 'package:gradko_app/network/viewmodel/sync_viewmodel.dart';
import 'package:gradko_app/network/viewmodel/tube_viewmodel.dart';
import 'package:gradko_app/screens/scanner_screen.dart';
import 'package:gradko_app/screens/tubes_screen.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:gradko_app/utils/dimens.dart';
import 'package:gradko_app/utils/extensions.dart';
import 'package:gradko_app/utils/font_family.dart';
import 'package:gradko_app/utils/strings.dart';
import 'package:gradko_app/widgets/button_secondary.dart';
import 'package:gradko_app/widgets/custom_appbar.dart';
import 'package:gradko_app/widgets/loader_widget.dart';
import 'package:provider/provider.dart';

import '../utils/navigation_helper.dart';
import '../widgets/bottomsheets/add_batch_bottom_sheet.dart';
import '../widgets/heading_text_widget.dart';
import '../widgets/input_heading_widget.dart';
import '../widgets/main_list_item.dart';
import 'edit_project_screen.dart';

class ProjectSettingsScreen extends StatefulWidget {
  const ProjectSettingsScreen({super.key, required this.project});

  final Project project;

  @override
  State<ProjectSettingsScreen> createState() => _ProjectSettingsScreenState();
}

class _ProjectSettingsScreenState extends State<ProjectSettingsScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() => Provider.of<BatchViewmodel>(context, listen: false)
        .getBatches(widget.project.projectId ?? '0', context));
    Future.microtask(() =>
        Provider.of<LocationViewmodel>(context, listen: false)
            .getLocations(widget.project.projectId ?? '0', context));
  }

  TubeViewmodel tubeViewmodel = TubeViewmodel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: CustomAppBar(
        appbarColor: primaryColor,
        appBarTitle: StringConsts.settings,
      ),
      body: Consumer<SyncViewmodel>(
        builder: (context, syncViewmodel, child) {
          return syncViewmodel.isSyncing
              ? const LoaderWidget()
              : Container(
                  width: double.maxFinite,
                  height: double.maxFinite,
                  decoration: bottomSheetDecoration(),
                  child: Padding(
                    padding: const EdgeInsets.all(dimen16),
                    child: Consumer<BatchViewmodel>(
                      builder: (context, viewmodel, child) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                    child: Text(widget.project.projectName!,
                                        style: TextStyle(
                                            fontFamily: FontFamily.openSans,
                                            color: textColor,
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold))),
                                InkWell(
                                    child: Text(StringConsts.edit,
                                        style: TextStyle(
                                            color: primaryColor,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold)),
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              EditProjectScreen(
                                                  project: widget.project),
                                        ),
                                      );
                                    })
                              ],
                            ),
                            Text(
                              StringConsts.batches,
                              style: TextStyle(
                                  color: textColor,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold),
                            ),
                            spacing(height: 11),
                            InkWell(
                              child: ButtonSecondary(
                                  buttonTitle: StringConsts.addNewBatch),
                              onTap: () {
                                showModalBottomSheet(
                                    isScrollControlled: true,
                                    context: context,
                                    builder: (context) {
                                      return AddBatchBottomSheet(
                                          project: widget.project);
                                    });
                              },
                            ),
                            spacing(height: 21),
                            Expanded(
                              child: StreamBuilder<List<Batch>>(
                                stream: viewmodel.projectsStream,
                                builder: (context, snapshot) {
                                  if (snapshot.connectionState ==
                                      ConnectionState.waiting) {
                                    return const Center(
                                        child: CircularProgressIndicator());
                                  } else if (snapshot.hasError) {
                                    return const Center(
                                        child: HeadingTextWidget(
                                            text:
                                                "Facing error while getting batches"));
                                  } else if (!snapshot.hasData ||
                                      snapshot.data!.isEmpty) {
                                    return const Center(
                                        child: InputHeadingWidget(
                                            text:
                                                "No Batches yet! Please add one"));
                                  } else {
                                    final batches = snapshot.data!;
                                    batches.sort((a, b) =>
                                        DateTime.parse(b.createdAt!).compareTo(
                                            DateTime.parse(a.createdAt!)));
                                    return ListView.separated(
                                        padding: EdgeInsets.zero,
                                        itemCount: batches.length,
                                        separatorBuilder: (context, index) =>
                                            spacing(height: dimen12),
                                        itemBuilder: (context, index) {
                                          final batch = batches[index];
                                          return batch.isDeleted != null &&
                                                  batch.isDeleted == true
                                              ? const SizedBox()
                                              : InkWell(
                                                  child: MainListItem(
                                                      title: batch.batchName,
                                                      synced: batch.isSynced ??
                                                          false),
                                                  onTap: () {
                                                    viewmodel.addSelectedBatch(
                                                        batch);
                                                    NavigationHelper.navigateTo(
                                                        context,
                                                        ChangeNotifierProvider(
                                                            create: (_) =>
                                                                TubeViewmodel(),
                                                            child: TubesScreen(
                                                                project: widget
                                                                    .project,
                                                                batch: batch)));
                                                  },
                                                );
                                        });
                                  }
                                },
                              ),
                            ),
                            spacing(height: dimen14),
                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                      text: StringConsts.note,
                                      style: TextStyle(
                                          fontFamily: FontFamily.openSans,
                                          color: textColor,
                                          fontSize: dimen14,
                                          fontWeight: FontWeight.bold)),
                                  TextSpan(
                                    text: StringConsts.cameraNoteDescription,
                                    style: TextStyle(
                                        fontFamily: FontFamily.openSans,
                                        color: textColorSecondary,
                                        fontSize: dimen14,
                                        fontWeight: FontWeight.w500),
                                  )
                                ],
                              ),
                            ),
                            spacing(height: dimen8),
                            Align(
                              alignment: Alignment.center,
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              ChangeNotifierProvider(
                                                create: (_) => TubeViewmodel(),
                                                child: ScannerScreen(
                                                    project: widget.project),
                                              )));
                                  // NavigationHelper.navigateTo(context,
                                  //     ScannerScreen(project: widget.project));
                                },
                                child: ButtonSecondary(
                                  buttonTitle:
                                      StringConsts.addNewTubeCollectNewTube,
                                  buttonIcon:
                                      'assets/images/png_camera_icon.png',
                                ),
                              ),
                            ),
                            spacing(height: dimen14)
                          ],
                        );
                      },
                    ),
                  ),
                );
        },
      ),
    );
  }
}
