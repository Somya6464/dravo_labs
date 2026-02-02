import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradko_app/db/model/location_model.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/network/viewmodel/location_viewmodel.dart';
import 'package:gradko_app/network/viewmodel/projects_viewmodel.dart';
import 'package:gradko_app/network/viewmodel/sync_viewmodel.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:gradko_app/utils/dimens.dart';
import 'package:gradko_app/utils/extensions.dart';
import 'package:gradko_app/utils/strings.dart';
import 'package:gradko_app/utils/validators.dart';
import 'package:gradko_app/widgets/bottomsheets/add_new_location_bottom_sheet.dart';
import 'package:gradko_app/widgets/button_secondary.dart';
import 'package:gradko_app/widgets/custom_appbar.dart';
import 'package:gradko_app/widgets/custom_text_field.dart';
import 'package:gradko_app/widgets/heading_text_widget.dart';
import 'package:gradko_app/widgets/input_heading_widget.dart';
import 'package:gradko_app/widgets/loader_widget.dart';
import 'package:provider/provider.dart';

import '../network/viewmodel/tube_viewmodel.dart';
import '../utils/image_assets.dart';
import '../utils/permissions/alert_delete.dart';
import '../utils/permissions/app_strings.dart';
import '../widgets/bottomsheets/update_location_bottom_sheet.dart';
import '../widgets/button_primary.dart';

class EditProjectScreen extends StatefulWidget {
  const EditProjectScreen({super.key, required this.project});

  final Project project;

  @override
  State<EditProjectScreen> createState() => _EditProjectScreenState();
}

class _EditProjectScreenState extends State<EditProjectScreen> {
  int? locationSelectedIndex;
  final _formKey = GlobalKey<FormState>();

  TextEditingController contactNameController = TextEditingController();
  TextEditingController emailForReportsController = TextEditingController();
  TextEditingController emailForQueriesController = TextEditingController();
  TextEditingController projectNameController = TextEditingController();

  Future<void> _updateProject(ProjectsViewmodel projectViewModel) async {
    final project = Project(
      userId: widget.project.userId,
      projectName: projectNameController.text,
      projectAccessId: widget.project.projectAccessId,
      contactName: contactNameController.text,
      emailForQueries: emailForQueriesController.text,
      emailForReports: emailForReportsController.text,
      projectId: widget.project.projectId,
      createdAt: widget.project.createdAt,
      isEdited: int.tryParse(widget.project.projectId!) != null ? true : false,
      isDeleted: false,
      updatedAt: currentDateTimeWithoutMillis(),
    );

    await projectViewModel.editProject(project, context).whenComplete(() {
      if (context.mounted) {
        showSnackBar(context, StringConsts.projectDetailsUpdatedSuccessfully);
      }
    });
  }

  Future<void> _deleteProject(ProjectsViewmodel projectViewModel) async {
    final project = Project(
      userId: widget.project.userId,
      projectName: widget.project.projectName,
      projectAccessId: widget.project.projectAccessId,
      contactName: widget.project.contactName,
      emailForQueries: widget.project.emailForQueries,
      emailForReports: widget.project.emailForReports,
      projectId: widget.project.projectId,
      createdAt: widget.project.createdAt,
      isEdited: false,
      isDeleted: true,
      updatedAt: currentDateTimeWithoutMillis(),
    );

    await projectViewModel.deleteProject(project, context);
  }

  @override
  void initState() {
    super.initState();
    contactNameController.text = widget.project.contactName!;
    emailForReportsController.text = widget.project.emailForReports!;
    emailForQueriesController.text = widget.project.emailForQueries!;
    projectNameController.text = widget.project.projectName!;
    Future.microtask(() => Provider.of<LocationViewmodel>(context, listen: false).getLocations(widget.project.projectId!, context));
  }

  @override
  void dispose() {
    contactNameController.dispose();
    emailForReportsController.dispose();
    emailForQueriesController.dispose();
    projectNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locationViewmodel = Provider.of<LocationViewmodel>(context);
    final projectViewModel = Provider.of<ProjectsViewmodel>(context);
    return Scaffold(
      appBar: CustomAppBar(
        appbarColor: primaryColor,
        appBarTitle: StringConsts.settings,
      ),
      backgroundColor: primaryColor,
      body: Consumer<SyncViewmodel>(
        builder: (context, syncViewmodel, child) {
          return syncViewmodel.isSyncing
              ? const LoaderWidget()
              : Container(
                  width: double.maxFinite,
                  decoration: bottomSheetDecoration(),
                  child: Padding(
                    padding: const EdgeInsets.only(top: dimen22, left: dimen20, right: dimen20),
                    child: SingleChildScrollView(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            HeadingTextWidget(text: widget.project.projectName!),
                            spacing(height: dimen12),
                            HeadingTextWidget(text: StringConsts.projectSettings, textSize: dimen20, fontWeight: FontWeight.w600),
                            spacing(height: dimen16),
                            InputHeadingWidget(
                              text: StringConsts.projectName,
                            ),
                            spacing(height: dimen3),
                            CustomTextField(
                              hint: StringConsts.projectName,
                              textEditingController: projectNameController,
                              validator: (value) => Validators.emptyFieldValidator(value, StringConsts.projectName),
                              onSaved: (value) => {projectNameController.text = value!},
                            ),
                            spacing(height: dimen16),
                            InputHeadingWidget(text: StringConsts.contactName),
                            spacing(height: dimen3),
                            CustomTextField(
                              hint: StringConsts.contactName,
                              textEditingController: contactNameController,
                              validator: (value) => Validators.emptyFieldValidator(value, StringConsts.contactName),
                              onSaved: (value) => {contactNameController.text = value!},
                            ),
                            spacing(height: dimen14),
                            InputHeadingWidget(text: StringConsts.emailForReports),
                            spacing(height: dimen3),
                            CustomTextField(
                              hint: StringConsts.email,
                              textEditingController: emailForReportsController,
                              validator: (value) => Validators.emailValidator(value),
                              onSaved: (value) => {emailForReportsController.text = value!},
                            ),
                            spacing(height: dimen14),
                            InputHeadingWidget(text: StringConsts.emailForQueries),
                            spacing(height: dimen3),
                            CustomTextField(
                              hint: StringConsts.email,
                              textEditingController: emailForQueriesController,
                              validator: (value) => Validators.emailValidator(value),
                              onSaved: (value) => {emailForQueriesController.text = value!},
                            ),
                            spacing(height: dimen16),
                            HeadingTextWidget(text: StringConsts.savedLocations),
                            spacing(height: dimen8),
                            InkWell(
                              onTap: () {
                                showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    builder: (bottomSheetContext) {
                                      return AddNewLocationBottomSheet(
                                        project: widget.project,
                                        parentContext: context,
                                        isBack: true,
                                      );
                                    });
                              },
                              child: ButtonSecondary(
                                buttonTitle: StringConsts.addNewLocation,
                              ),
                            ),
                            spacing(height: dimen18),
                            Container(
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(10),
                                ),
                              ),
                              child: StreamBuilder<List<Location>>(
                                  stream: locationViewmodel.locationStream,
                                  builder: (context, snapshot) {
                                    if (snapshot.connectionState == ConnectionState.waiting) {
                                      return const Center(child: CircularProgressIndicator());
                                    } else if (snapshot.hasError) {
                                      return const Center(child: HeadingTextWidget(text: "Facing error while getting Locations"));
                                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                                      return const Center(child: InputHeadingWidget(text: "No Locations in this project yet! Please add one"));
                                    } else {
                                      final locations = snapshot.data!;
                                      final visibleLocations = locations.where((location) => location.isDeleted == null || location.isDeleted == false).toList();
                                      return ListView.separated(
                                        itemCount: visibleLocations.length,
                                        padding: EdgeInsets.zero,
                                        shrinkWrap: true,
                                        physics: const NeverScrollableScrollPhysics(),
                                        itemBuilder: (context, index) {
                                          return ListTile(
                                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                                            visualDensity: const VisualDensity(horizontal: 0, vertical: -2),
                                            minVerticalPadding: 0,
                                            title: Text(
                                              visibleLocations[index].locationName,
                                              style: const TextStyle(fontSize: dimen16, fontWeight: FontWeight.w500),
                                            ),
                                            trailing: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                visibleLocations[index].isSynced == true
                                                    ? SizedBox()
                                                    : Icon(
                                                        Icons.sync_disabled,
                                                        color: trashIconColor,
                                                      ),
                                                spacing(width: 5.sp),
                                                InkWell(
                                                  onTap: () {
                                                    showModalBottomSheet(
                                                      context: context,
                                                      isScrollControlled: true,
                                                      builder: (context) {
                                                        return ChangeNotifierProvider(
                                                          create: (_) => TubeViewmodel(),
                                                          child: UpdateLocationBottomSheet(
                                                            project: widget.project,
                                                            location: visibleLocations[index],
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  },
                                                  child: Image.asset(
                                                    ImageAssets.editIcon,
                                                    color: primaryColor,
                                                    width: 24.sp,
                                                    height: 24.sp,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            onTap: () {
                                              setState(() {
                                                locationSelectedIndex = index;
                                              });
                                            },
                                          );
                                        },
                                        separatorBuilder: (BuildContext context, int index) {
                                          return Divider(
                                            color: backgroundColor,
                                            thickness: 1,
                                          );
                                        },
                                      );
                                    }
                                  }),
                            ),
                            spacing(height: 19.h),
                            InkWell(
                              onTap: () {
                                if (_formKey.currentState!.validate()) {
                                  _formKey.currentState!.save();
                                  _updateProject(projectViewModel).whenComplete(() {
                                    syncViewmodel.navigateToDashboard();
                                  });
                                }
                              },
                              child: ButtonPrimary(
                                buttonTitle: StringConsts.update,
                              ),
                            ),
                            spacing(height: 12.h),
                            InkWell(
                              onTap: () => AlertDelete.showActionDialog(
                                  context: context,
                                  description: AppStrings.deleteProjectAlert,
                                  onPositiveClick: () {
                                    _deleteProject(projectViewModel).whenComplete(() {
                                      syncViewmodel.navigateToDashboard();
                                    });
                                  },
                                  onNegativeClick: () {
                                    if (context.mounted) {
                                      Navigator.of(context).pop();
                                    }
                                  }),
                              child: ButtonPrimary(
                                buttonTitle: StringConsts.delete,
                                buttonColor: deleteButtonColor,
                                buttonTextColor: deleteTextColor,
                              ),
                            ),
                            spacing(height: dimen23 * 2.2)
                          ],
                        ),
                      ),
                    ),
                  ),
                );
        },
      ),
    );
  }
}
