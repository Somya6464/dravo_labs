import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/db/model/un_synced_project.dart';
import 'package:gradko_app/network/remote/api_constants.dart';
import 'package:gradko_app/network/viewmodel/projects_viewmodel.dart';
import 'package:gradko_app/network/viewmodel/sync_viewmodel.dart';
import 'package:gradko_app/providers/database_provider.dart';
import 'package:gradko_app/screens/project_settings_screen.dart';
import 'package:gradko_app/screens/settings_screen.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:gradko_app/utils/dimens.dart';
import 'package:gradko_app/utils/navigation_helper.dart';
import 'package:gradko_app/utils/shared_pref_helper.dart';
import 'package:gradko_app/utils/strings.dart';
import 'package:gradko_app/utils/validators.dart';
import 'package:gradko_app/widgets/button_primary.dart';
import 'package:gradko_app/widgets/button_secondary.dart';
import 'package:gradko_app/widgets/heading_text_widget.dart';
import 'package:gradko_app/widgets/internet_icon.dart';
import 'package:gradko_app/widgets/loader_widget.dart';
import 'package:gradko_app/widgets/main_list_item.dart';
import 'package:provider/provider.dart';

import '../utils/extensions.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/input_heading_widget.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key, this.isFromSyncing = false});

  final isFromSyncing;

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard>
    with SingleTickerProviderStateMixin {
  final List<UnSyncedProject> unSyncedEntries = [];

  late AnimationController animationController;
  bool isAnimating = false;

  final _formKey = GlobalKey<FormState>();

  String _projectName = '';
  String _contactName = '';
  String _emailForReports = '';
  String _emailForQueries = '';

  String? _displayName;

  Future<void> _loadUserDetails() async {
    final displayName = await SharedPrefHelper.getDisplayName();
    setState(() {
      _displayName = displayName;
    });
  }

  @override
  void initState() {
    super.initState();
    _loadUserDetails();
    animationController =
        AnimationController(duration: const Duration(seconds: 2), vsync: this);

    // Future.microtask(() =>
    //     Provider.of<ProjectsViewmodel>(context, listen: false)
    //         .getProjects(context));

    // Future.microtask(() =>
    //     Provider.of<ProjectsViewmodel>(context, listen: false)
    //         .getProjectsDetails(context));

    _loadProjects();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.isFromSyncing) {
        showSnackBar(context, "Data Synced");
      }
    });
  }

  void _loadProjects() {
    Future.microtask(() =>
        Provider.of<ProjectsViewmodel>(context, listen: false)
            .getProjectsDetails(context, false));
  }

  /*  void _toggleSyncAnimation() {
    setState(() {
      if (isAnimating) {
        animationController.stop();
      } else {
        animationController.repeat(min: 2, max: 2, reverse: false, period: const Duration(seconds: 5));
      }
      isAnimating = !isAnimating;
    });
  } */

  Future<void> _saveProjectToDb(
      ProjectsViewmodel projectViewModel, BuildContext context) async {
    final userId = await SharedPrefHelper.getUserId();
    final project = Project(
        userId: userId,
        projectName: _projectName,
        contactName: _contactName,
        emailForReports: _emailForReports,
        emailForQueries: _emailForQueries,
        createdAt: currentDateTimeWithoutMillis(),
        updatedAt: currentDateTimeWithoutMillis(),
        projectAccessId: randomProjectAccessId(),
        isSynced: false);
    if (context.mounted) {
      printLog("Project : ${project.toJson()}");
      projectViewModel.addProject(project, context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final projectViewModel = Provider.of<ProjectsViewmodel>(context);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: primaryColor,
      body: Consumer<SyncViewmodel>(
        builder: (context, syncViewmodel, child) {
          return Container(
            child: syncViewmodel.isSyncing
                ? const LoaderWidget()
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 18, top: 57),
                        child:
                            SizedBox(), //Image.asset("assets/images/gradko_logo_white.png"),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 18, right: 18, bottom: 18),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  spacing(height: 16),
                                  Text(StringConsts.welcome,
                                      style: const TextStyle(
                                          fontSize: 20,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w400)),
                                  Text(_displayName ?? "",
                                      style: const TextStyle(
                                          fontSize: 20,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(bottom: 10.h),
                              child: const InternetIcon(),
                            ),
                            spacing(width: 10.w),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 7),
                              child: GestureDetector(
                                child: RotationTransition(
                                    turns: animationController,
                                    child: SvgPicture.asset(
                                        "assets/svg/sync_icon.svg")),
                                onTap: () {
                                  syncViewmodel.syncData(
                                      context); // first we sync data and then fetch projects details
                                  projectViewModel.getProjectsDetails(
                                      context, true);
                                  // _toggleSyncAnimation();
                                },
                              ),
                            ),
                            spacing(width: 14),
                            InkWell(
                                onTap: () {
                                  NavigationHelper.navigateTo(
                                      context, const SettingsScreen());
                                },
                                child: Image.asset(
                                    "assets/images/settings_icon.png")),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Consumer<ProjectsViewmodel>(
                          builder: (context, projectViewModel, child) {
                            return Container(
                              width: double.maxFinite,
                              decoration: bottomSheetDecoration(),
                              child: Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    HeadingTextWidget(
                                        text: StringConsts.projects),
                                    spacing(height: 9),
                                    InkWell(
                                      child: ButtonSecondary(
                                          buttonTitle:
                                              StringConsts.addNewProject),
                                      onTap: () {
                                        showModalBottomSheet(
                                            context: context,
                                            isScrollControlled: true,
                                            builder: (context) {
                                              return Padding(
                                                  padding: EdgeInsets.only(
                                                      bottom:
                                                          MediaQuery.of(context)
                                                              .viewInsets
                                                              .bottom),
                                                  child: Consumer<
                                                      ProjectsViewmodel>(
                                                    builder: (context,
                                                        viewmodel, child) {
                                                      return SingleChildScrollView(
                                                        child: Container(
                                                          decoration:
                                                              bottomSheetDecoration(),
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    left: 25,
                                                                    right: 25,
                                                                    top: 11,
                                                                    bottom: 30),
                                                            child: Form(
                                                              key: _formKey,
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Align(
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    child: Image
                                                                        .asset(
                                                                            "assets/images/line_icon.png"),
                                                                  ),
                                                                  spacing(
                                                                      height:
                                                                          12),
                                                                  HeadingTextWidget(
                                                                      text: StringConsts
                                                                          .addNewProject),
                                                                  spacing(
                                                                      height:
                                                                          12),
                                                                  InputHeadingWidget(
                                                                      text: StringConsts
                                                                          .projectName),
                                                                  spacing(
                                                                      height:
                                                                          5),
                                                                  CustomTextField(
                                                                      hint: StringConsts
                                                                          .projectName,
                                                                      validator: (value) => Validators.emptyFieldValidator(
                                                                          value,
                                                                          StringConsts
                                                                              .projectName),
                                                                      onSaved:
                                                                          (value) {
                                                                        _projectName =
                                                                            value!;
                                                                      }),
                                                                  spacing(
                                                                      height:
                                                                          12),
                                                                  InputHeadingWidget(
                                                                      text: StringConsts
                                                                          .contactName),
                                                                  spacing(
                                                                      height:
                                                                          5),
                                                                  CustomTextField(
                                                                    hint: StringConsts
                                                                        .contactName,
                                                                    validator: (value) => Validators.emptyFieldValidator(
                                                                        value,
                                                                        StringConsts
                                                                            .contactName),
                                                                    onSaved:
                                                                        (value) {
                                                                      _contactName =
                                                                          value!;
                                                                    },
                                                                  ),
                                                                  spacing(
                                                                      height:
                                                                          12),
                                                                  InputHeadingWidget(
                                                                      text: StringConsts
                                                                          .emailForReports),
                                                                  spacing(
                                                                      height:
                                                                          5),
                                                                  CustomTextField(
                                                                    hint: StringConsts
                                                                        .email,
                                                                    inputType:
                                                                        TextInputType
                                                                            .emailAddress,
                                                                    validator:
                                                                        Validators
                                                                            .emailValidator,
                                                                    onSaved:
                                                                        (value) {
                                                                      _emailForReports =
                                                                          value!;
                                                                    },
                                                                  ),
                                                                  spacing(
                                                                      height:
                                                                          12),
                                                                  InputHeadingWidget(
                                                                      text: StringConsts
                                                                          .emailForQueries),
                                                                  spacing(
                                                                      height:
                                                                          5),
                                                                  CustomTextField(
                                                                    hint: StringConsts
                                                                        .email,
                                                                    inputType:
                                                                        TextInputType
                                                                            .emailAddress,
                                                                    validator:
                                                                        Validators
                                                                            .emailValidator,
                                                                    onSaved:
                                                                        (value) {
                                                                      _emailForQueries =
                                                                          value!;
                                                                    },
                                                                  ),
                                                                  spacing(
                                                                      height:
                                                                          30),
                                                                  viewmodel
                                                                          .addProjectLoading
                                                                      ? const Align(
                                                                          alignment: Alignment
                                                                              .center,
                                                                          child:
                                                                              CircularProgressIndicator())
                                                                      : InkWell(
                                                                          child:
                                                                              ButtonPrimary(buttonTitle: StringConsts.submit),
                                                                          onTap:
                                                                              () async {
                                                                            if (_formKey.currentState!.validate()) {
                                                                              _formKey.currentState!.save();

                                                                              final existingProject = await DatabaseProvider().findProjectByName(_projectName ?? '');
                                                                              if (existingProject != null) {
                                                                                if (context.mounted) {
                                                                                  Navigator.of(context).pop();
                                                                                  showSnackBar(context, StringConsts.projectAlreadyExistWithName);
                                                                                }
                                                                                return;
                                                                              }

                                                                              await _saveProjectToDb(projectViewModel, context);
                                                                            }
                                                                          },
                                                                        )
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  ));
                                            });
                                      },
                                    ),
                                    spacing(height: dimen21),
                                    Expanded(
                                      child: StreamBuilder<List<Project>>(
                                        stream: projectViewModel.projectsStream,
                                        builder: (context, snapshot) {
                                          if (snapshot.connectionState ==
                                              ConnectionState.waiting) {
                                            return const Center(
                                                child:
                                                    CircularProgressIndicator());
                                          } else if (snapshot.hasError) {
                                            return const Center(
                                                child: HeadingTextWidget(
                                                    text:
                                                        "Facing error while getting projects"));
                                          } else if (!snapshot.hasData ||
                                              snapshot.data!.isEmpty) {
                                            return const Center(
                                                child: InputHeadingWidget(
                                                    text:
                                                        "No Projects yet! Please add one"));
                                          } else {
                                            final projects = snapshot.data!;
                                            projects.sort((a, b) =>
                                                DateTime.parse(b.createdAt!)
                                                    .compareTo(DateTime.parse(
                                                        a.createdAt!)));
                                            return projectViewModel.isSyncing
                                                ? const Center(
                                                    child:
                                                        CircularProgressIndicator())
                                                : ListView.separated(
                                                    padding: EdgeInsets.zero,
                                                    itemCount: projects.length,
                                                    separatorBuilder: (context,
                                                            index) =>
                                                        spacing(
                                                            height: dimen12),
                                                    itemBuilder:
                                                        (context, index) {
                                                      final project =
                                                          projects[index];
                                                      return project.isDeleted !=
                                                                  null &&
                                                              project.isDeleted ==
                                                                  true
                                                          ? const SizedBox()
                                                          : InkWell(
                                                              child:
                                                                  MainListItem(
                                                                title: project
                                                                    .projectName!,
                                                                synced: project
                                                                        .isSynced ??
                                                                    false,
                                                              ),
                                                              onTap: () {
                                                                debugPrint(project
                                                                    .toString());
                                                                Navigator.push(
                                                                  context,
                                                                  MaterialPageRoute(
                                                                    builder: (context) =>
                                                                        ProjectSettingsScreen(
                                                                            project:
                                                                                project),
                                                                  ),
                                                                );
                                                              },
                                                            );
                                                    },
                                                  );
                                          }
                                        },
                                      ),
                                    ),
                                    /*    InkWell(
                                      onTap: () async {
                                        await launchInAppBrowser(ApiConstants.samplingInstructionsUrl, context);
                                      },
                                      child: ButtonPrimary(buttonTitle: StringConsts.samplingInstructions),
                                    ), */
                                    // spacing(height: dimen20)
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      )
                    ],
                  ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }
}
