import 'package:flutter/material.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/network/viewmodel/location_viewmodel.dart';
import 'package:provider/provider.dart';

import '../../db/model/location_model.dart';
import '../../network/viewmodel/tube_viewmodel.dart';
import '../../providers/database_provider.dart';
import '../../utils/dimens.dart';
import '../../utils/extensions.dart';
import '../../utils/strings.dart';
import '../../utils/validators.dart';
import '../button_primary.dart';
import '../custom_text_field.dart';
import '../heading_text_widget.dart';
import '../input_heading_widget.dart';

class AddNewLocationBottomSheet extends StatefulWidget {
  const AddNewLocationBottomSheet({super.key, required this.project, required this.parentContext, this.isBack});

  final Project project;
  final BuildContext parentContext;
  final bool? isBack;

  @override
  State<AddNewLocationBottomSheet> createState() => _AddNewLocationBottomSheetState();
}

class _AddNewLocationBottomSheetState extends State<AddNewLocationBottomSheet> {
  final _locationFormKey = GlobalKey<FormState>();

  String _locationName = '';

  Future<void> _saveLocationToDb(LocationViewmodel locationViewmodel, BuildContext context) async {
    final existingLocation = await DatabaseProvider().findLocationByName(_locationName, widget.project.projectId ?? '');
    if (existingLocation != null) {
      if (context.mounted) {
        Navigator.pop(context);
        showSnackBar(context, StringConsts.locationAlreadyExistWithName);
      }
    } else {
      final location = Location(
          projectId: widget.project.projectId,
          locationName: _locationName,
          isEdited: false,
          isDeleted: false,
          createdAt: currentDateTimeWithoutMillis(),
          updatedAt: currentDateTimeWithoutMillis());
      await locationViewmodel.addLocation(location, context);

      // Use the parent context (widget.parentContext) to access TubeViewmodel
      if (widget.parentContext.mounted) {
        final tubeViewmodel = Provider.of<TubeViewmodel>(widget.parentContext, listen: false);
        tubeViewmodel.addLocation(location);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Consumer<LocationViewmodel>(
        builder: (context, viewmodel, child) {
          return Wrap(
            children: [
              Container(
                decoration: bottomSheetDecoration(),
                child: Padding(
                  padding: const EdgeInsets.only(left: 25, right: 25, top: 11, bottom: 30),
                  child: Form(
                    key: _locationFormKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: Image.asset("assets/images/line_icon.png"),
                        ),
                        spacing(height: 12),
                        HeadingTextWidget(text: StringConsts.addNewLocation),
                        spacing(height: 12),
                        InputHeadingWidget(text: StringConsts.locationName),
                        spacing(height: 5),
                        CustomTextField(
                          hint: StringConsts.locationName,
                          validator: (value) => Validators.emptyFieldValidator(value, StringConsts.locationName),
                          onSaved: (value) => {_locationName = value!},
                        ),
                        spacing(height: dimen25),
                        viewmodel.addLocationLoading
                            ? const Align(
                                alignment: Alignment.center,
                                child: CircularProgressIndicator(),
                              )
                            : InkWell(
                                child: ButtonPrimary(buttonTitle: StringConsts.submit),
                                onTap: () async {
                                  if (_locationFormKey.currentState!.validate()) {
                                    _locationFormKey.currentState!.save();
                                    await _saveLocationToDb(viewmodel, context).whenComplete(() {
                                      if (widget.isBack != null) {
                                        Navigator.of(context).pop();
                                      }
                                    });
                                  }
                                },
                              ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
