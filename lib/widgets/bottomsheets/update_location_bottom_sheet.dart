import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:provider/provider.dart';

import '../../db/model/location_model.dart';
import '../../network/viewmodel/location_viewmodel.dart';
import '../../network/viewmodel/sync_viewmodel.dart';
import '../../network/viewmodel/tube_viewmodel.dart';
import '../../providers/database_provider.dart';
import '../../utils/connection_validator.dart';
import '../../utils/custom_colors.dart';
import '../../utils/extensions.dart';
import '../../utils/permissions/alert_delete.dart';
import '../../utils/permissions/app_strings.dart';
import '../../utils/strings.dart';
import '../../utils/validators.dart';
import '../button_primary.dart';
import '../custom_text_field.dart';
import '../heading_text_widget.dart';
import '../input_heading_widget.dart';
import '../loader_widget.dart';

class UpdateLocationBottomSheet extends StatefulWidget {
  const UpdateLocationBottomSheet(
      {super.key, required this.project, required this.location});

  final Project project;
  final Location location;
  @override
  State<UpdateLocationBottomSheet> createState() =>
      _UpdateLocationBottomSheetState();
}

class _UpdateLocationBottomSheetState extends State<UpdateLocationBottomSheet> {
  final TextEditingController _locationNameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  FocusNode focusNode = FocusNode();

  Future<void> _updateLocation(LocationViewmodel locationViewModel) async {
    final location = Location(
      locationName: _locationNameController.text.trim(),
      isDeleted: false,
      isEdited:
          int.tryParse(widget.location.locationId!) == null ? false : true,
      projectId: widget.project.projectId,
      createdAt: widget.location.createdAt,
      locationId: widget.location.locationId,
      updatedAt: currentDateTimeWithoutMillis(),
    );
    await getToBeEditedTube(
        widget.project.projectId!, widget.location.locationName, context);
    await locationViewModel.updateLocation(location, context);
  }

  Future<void> getToBeEditedTube(
      String projectId, String locationName, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    final tubes = await DatabaseProvider().findAllTubes(projectId);
    for (var tube in tubes) {
      if ((tube.projectId == projectId) &&
          (tube.locationName == locationName)) {
        if (locationName != _locationNameController.text &&
            isConnected == false &&
            context.mounted) {
          tube.locationName = _locationNameController.text.trim();
          context.read<TubeViewmodel>().updateTube(tube, context);
        }
      }
    }
  }

  Future<void> _deleteLocation(LocationViewmodel locationViewModel) async {
    final location = widget.location;
    location.updatedAt = currentDateTimeWithoutMillis();
    location.isDeleted = true;
    location.isEdited = false;
    await locationViewModel.deleteLocation(location, context);
  }

  @override
  void initState() {
    _locationNameController.text = widget.location.locationName;
    super.initState();
  }

  @override
  void dispose() {
    _locationNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SyncViewmodel>(builder: (context, syncViewmodel, child) {
      return Container(
        child: syncViewmodel.isSyncing
            ? const LoaderWidget()
            : Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom),
                child: Consumer<LocationViewmodel>(
                  builder: (context, viewModel, child) {
                    return Container(
                      decoration: bottomSheetDecoration(),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 25, right: 25, top: 11, bottom: 30),
                        child: Wrap(
                          children: [
                            Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Align(
                                    alignment: Alignment.center,
                                    child: Image.asset(
                                        "assets/images/line_icon.png"),
                                  ),
                                  spacing(height: 12),
                                  HeadingTextWidget(
                                      text: StringConsts.updateLocation),
                                  spacing(height: 12),
                                  InputHeadingWidget(
                                      text: StringConsts.location),
                                  spacing(height: 5),
                                  CustomTextField(
                                    focusNode: focusNode,
                                    hint: StringConsts.batchName,
                                    textEditingController:
                                        _locationNameController,
                                    validator: (value) =>
                                        Validators.emptyFieldValidator(
                                            value, StringConsts.locationName),
                                    onSaved: (value) =>
                                        {_locationNameController.text = value!},
                                  ),
                                  Column(
                                    children: [
                                      spacing(height: 19.h),
                                      InkWell(
                                        onTap: () {
                                          if (_formKey.currentState!
                                              .validate()) {
                                            _formKey.currentState!.save();
                                            _updateLocation(viewModel)
                                                .whenComplete(() {
                                              if (context.mounted) {
                                                Navigator.of(context).pop();
                                              }
                                            });
                                          }
                                        },
                                        child: ButtonPrimary(
                                          buttonTitle: StringConsts.update,
                                        ),
                                      ),
                                      spacing(height: 12.h),
                                      InkWell(
                                        onTap: () =>
                                            AlertDelete.showActionDialog(
                                                context: context,
                                                description: AppStrings
                                                    .deleteLocationAlert,
                                                onPositiveClick: () {
                                                  _deleteLocation(viewModel)
                                                      .whenComplete(() {
                                                    syncViewmodel
                                                        .navigateToDashboard();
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
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
      );
    }
    );
  }
}
