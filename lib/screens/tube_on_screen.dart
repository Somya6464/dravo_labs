import 'package:flutter/material.dart';
import 'package:gradko_app/db/model/batch_model.dart';
import 'package:gradko_app/db/model/location_model.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/db/model/tube_model.dart';
import 'package:gradko_app/db/model/tube_type.dart';
import 'package:gradko_app/network/viewmodel/sync_viewmodel.dart';
import 'package:gradko_app/network/viewmodel/tube_viewmodel.dart';
import 'package:gradko_app/providers/database_provider.dart';
import 'package:gradko_app/utils/Constants.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:gradko_app/utils/dimens.dart';
import 'package:gradko_app/utils/extensions.dart';
import 'package:gradko_app/utils/font_family.dart';
import 'package:gradko_app/utils/formatter.dart';
import 'package:gradko_app/utils/strings.dart';
import 'package:gradko_app/widgets/bottomsheets/add_new_location_bottom_sheet.dart';
import 'package:gradko_app/widgets/button_primary.dart';
import 'package:gradko_app/widgets/button_primary_outline.dart';
import 'package:gradko_app/widgets/button_secondary.dart';
import 'package:gradko_app/widgets/custom_appbar.dart';
import 'package:gradko_app/widgets/custom_text_field.dart';
import 'package:gradko_app/widgets/loader_widget.dart';
import 'package:provider/provider.dart';

import '../widgets/bottomsheets/add_batch_bottom_sheet.dart';

class TubeOnScreen extends StatefulWidget {
  const TubeOnScreen({super.key, required this.project, required this.code});

  final Project project;
  final String code;

  @override
  State<TubeOnScreen> createState() => _TubeOnScreenState();
}

class _TubeOnScreenState extends State<TubeOnScreen> {
  Location? _selectedLocation;

  final tubeTypes = [
    TubeType(tubeTypeId: 1, tubeTypeName: "Nitrogen Dioxide", tubeCode: 'NO2'),
    TubeType(tubeTypeId: 2, tubeTypeName: "Sulphur Dioxide", tubeCode: 'SO2'),
    TubeType(tubeTypeId: 3, tubeTypeName: "Ozone", tubeCode: 'O3'),
    TubeType(tubeTypeId: 4, tubeTypeName: "Hydrogen sulphide", tubeCode: 'H2S'),
    TubeType(tubeTypeId: 5, tubeTypeName: "Ammonia", tubeCode: 'NH3')
  ];

  String _selectedDate = currentDateOrTime(Formatter.backendDateFormat);
  String _selectedTime = currentDateOrTime(Formatter.backendTimeFormat);

  final _notesEditingController = TextEditingController();

  Future<void> _pickTime(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (pickedTime != null) {
      final now = DateTime.now();
      final selectedTime = DateTime(now.year, now.month, now.day, pickedTime.hour, pickedTime.minute);
      setState(() {
        _selectedTime = dateFormat(Formatter.backendTimeFormat, selectedTime);
      });
    }
  }

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? pickedDate =
        await showDatePicker(context: context, firstDate: DateTime(2000), lastDate: DateTime.now(), initialDate: DateTime.now());
    if (pickedDate != null) {
      setState(() {
        _selectedDate = dateFormat(Formatter.backendDateFormat, pickedDate);
      });
    }
  }

  Future<void> _saveTube(TubeViewmodel tubeViewmodel) async {
    if (tubeViewmodel.getSeletedLocation?.locationName == null) {
      showSnackBar(context, StringConsts.pleaseSelectLocation);
    } else if (tubeViewmodel.selectedTubeType == null) {
      showSnackBar(context, StringConsts.pleaseSelectTubeType);
    } else if (tubeViewmodel.selectedBatch == null) {
      showSnackBar(context, StringConsts.pleaseSelectBatch);
    } else {
      final tube = TubeModel(
          tubeId: randomId(),
          projectId: widget.project.projectId,
          tubeNumber: widget.code,
          dateOn: _selectedDate,
          timeOn: _selectedTime,
          locationName: tubeViewmodel.getSeletedLocation?.locationName ?? '',
          tubeType: tubeViewmodel.selectedTubeType?.tubeTypeName ?? '',
          batchName: tubeViewmodel.selectedBatch?.batchName ?? '',
          onNotes: _notesEditingController.text,
          tubeStatus: TubeStatus.timeOn,
          createdAt: currentDateTimeWithoutMillis(),
          updatedAt: currentDateTimeWithoutMillis());

      printLog("Tube Time On : ${tube.toMap()}");
      await tubeViewmodel.addTube(tube, context);
      if (context.mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final tubeViewModel = Provider.of<TubeViewmodel>(context);
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: CustomAppBar(appbarColor: primaryColor, isImageTitle: true),
      body: Consumer<SyncViewmodel>(
        builder: (context, syncViewmodel, child) {
          return syncViewmodel.isSyncing
              ? const LoaderWidget()
              : SingleChildScrollView(
                  child: Column(
                  children: [
                    Stack(
                      children: [
                        // Image.asset("assets/images/tube_image.png"),
                        Image.asset("assets/images/tube_deploy.png"),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: double.maxFinite,
                            height: 44,
                            color: Colors.black.withValues(alpha: 0.5),
                            child: Align(
                              alignment: Alignment.center,
                              child: Text(
                                textAlign: TextAlign.center,
                                widget.code,
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 26),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    Container(
                      width: double.maxFinite,
                      color: backgroundColor,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: dimen20, right: dimen20, top: dimen18, bottom: dimen21),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                        child: Text(
                                      StringConsts.dateOn,
                                      style: TextStyle(color: textColor, fontSize: dimen13, fontWeight: FontWeight.bold),
                                    )),
                                    Expanded(
                                        child: Text(
                                      StringConsts.timeOn,
                                      style: TextStyle(color: textColor, fontSize: dimen13, fontWeight: FontWeight.bold),
                                    )),
                                  ],
                                ),
                                spacing(height: dimen4),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(right: dimen22),
                                        child: InkWell(
                                          onTap: () {
                                            _pickDate(context);
                                          },
                                          child: Container(
                                            height: dimen48,
                                            decoration: roundedCornersDecoration(),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(left: dimen16),
                                                    child: Text(
                                                      Formatter.formatToUiDate(_selectedDate),
                                                      style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: dimen14),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.only(right: dimen16),
                                                  child: Image.asset("assets/images/calendar.png"),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          _pickTime(context);
                                        },
                                        child: Container(
                                          height: dimen48,
                                          decoration: roundedCornersDecoration(),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Padding(
                                                  padding: const EdgeInsets.only(left: dimen16),
                                                  child: Text(
                                                    Formatter.formatToUiTime(_selectedTime),
                                                    style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: dimen14),
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(right: dimen16),
                                                child: Image.asset("assets/images/clock.png"),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                spacing(height: dimen10),
                                InkWell(
                                  onTap: () {},
                                  child: Text(
                                    StringConsts.locationName,
                                    style: TextStyle(fontSize: dimen13, color: textColor, fontWeight: FontWeight.w500),
                                  ),
                                ),
                                spacing(height: dimen6),
                                Container(
                                    width: double.maxFinite,
                                    padding: const EdgeInsets.symmetric(horizontal: dimen16),
                                    decoration: roundedCornersDecoration(),
                                    child: StreamBuilder<List<Location>>(
                                      stream: DatabaseProvider().watchLocations(widget.project.projectId),
                                      builder: (context, snapshot) {
                                        if (!snapshot.hasData || snapshot.data!.isEmpty) {
                                          return Center(
                                            child: Padding(
                                              padding: const EdgeInsets.symmetric(vertical: dimen10),
                                              child: Text(
                                                StringConsts.noLocationsAvailablePleaseCreateOne,
                                                style:
                                                    const TextStyle(fontSize: dimen16, fontFamily: FontFamily.openSans, fontWeight: FontWeight.w500),
                                              ),
                                            ),
                                          );
                                        }
                                        final locations = snapshot.data ?? [];

                                        // printLog(locations.contains(_selectedLocation));
                                        return DropdownButtonHideUnderline(
                                          child: DropdownButton<Location>(
                                            isExpanded: true,
                                            icon: Image.asset("assets/images/arrow_down.png"),
                                            value: locations.contains(tubeViewModel.getSeletedLocation) ? tubeViewModel.getSeletedLocation : null,
                                            hint: const Text(
                                              "Select Location",
                                            ),
                                            items: locations.map((Location location) {
                                              return DropdownMenuItem<Location>(
                                                value: location,
                                                child: Text(
                                                  location.locationName,
                                                  style: TextStyle(
                                                      fontSize: dimen16,
                                                      fontWeight: FontWeight.bold,
                                                      color: textColor,
                                                      fontFamily: FontFamily.openSans),
                                                ),
                                              );
                                            }).toList(),
                                            onChanged: (Location? value) {
                                              if (value != null) {
                                                tubeViewModel.addLocation(value);
                                              }
                                            },
                                          ),
                                        );
                                      },
                                    )),
                                spacing(height: dimen18),
                                InkWell(
                                  onTap: () {
                                    showModalBottomSheet(
                                        context: context,
                                        isScrollControlled: true,
                                        builder: (bottomSheetContext) {
                                          return AddNewLocationBottomSheet(
                                            parentContext: context,
                                            project: widget.project,
                                            isBack: true,
                                          );
                                        });
                                  },
                                  child: ButtonSecondary(
                                    buttonTitle: StringConsts.addNewLocation,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: double.maxFinite,
                            color: Colors.white,
                            child: Padding(
                              padding: const EdgeInsets.only(top: dimen15, left: dimen20, right: dimen20, bottom: dimen20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    StringConsts.tubeType,
                                    style:
                                        TextStyle(color: textColor, fontSize: dimen15, fontWeight: FontWeight.bold, fontFamily: FontFamily.openSans),
                                  ),
                                  spacing(height: dimen10),
                                  SizedBox(
                                    height: 50,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      shrinkWrap: true,
                                      itemCount: tubeTypes.length,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: const EdgeInsets.only(right: dimen5),
                                          child: ChoiceChip(
                                            elevation: dimen5,
                                            showCheckmark: false,
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(dimen20)),
                                            label: Text(tubeTypes[index].tubeTypeName),
                                            selected: tubeViewModel.selectedTubeTypeIndex == index,
                                            onSelected: (bool selected) {
                                              tubeViewModel.selectTubeType(selected ? index : tubeViewModel.selectedTubeTypeIndex, tubeTypes[index]);
                                            },
                                            selectedColor: primaryColor,
                                            backgroundColor: chipUnselectedColor,
                                            labelStyle: TextStyle(
                                                fontSize: dimen16,
                                                fontFamily: FontFamily.openSans,
                                                fontWeight: FontWeight.w500,
                                                color: tubeViewModel.selectedTubeTypeIndex == index ? Colors.white : textColor),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          spacing(height: dimen9),
                          Container(
                            width: double.maxFinite,
                            color: Colors.white,
                            child: Padding(
                              padding: const EdgeInsets.only(top: dimen15, left: dimen20, right: dimen20, bottom: dimen20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    StringConsts.batch,
                                    style:
                                        TextStyle(color: textColor, fontSize: dimen15, fontWeight: FontWeight.bold, fontFamily: FontFamily.openSans),
                                  ),
                                  spacing(height: dimen12),
                                  StreamBuilder<List<Batch>>(
                                    stream: DatabaseProvider().watchBatches(widget.project.projectId),
                                    builder: (context, snapshot) {
                                      if (snapshot.hasError) {
                                        return Center(
                                          child: Text(
                                            "Error",
                                            style: TextStyle(fontSize: dimen16, color: textColor, fontFamily: FontFamily.openSans),
                                          ),
                                        );
                                      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                                        return Center(
                                          child: Text(StringConsts.noBatchesAvailablePleaseCreateOne),
                                        );
                                      } else {
                                        final batches = snapshot.data!;
                                        return SizedBox(
                                          height: 50,
                                          child: ListView.builder(
                                            scrollDirection: Axis.horizontal,
                                            shrinkWrap: true,
                                            itemCount: batches.length,
                                            itemBuilder: (context, index) {
                                              return batches[index].isDeleted != null && batches[index].isDeleted == true
                                                  ? const SizedBox()
                                                  : Padding(
                                                      padding: const EdgeInsets.only(right: dimen5),
                                                      child: ChoiceChip(
                                                        elevation: dimen5,
                                                        showCheckmark: false,
                                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(dimen20)),
                                                        label: Text(batches[index].batchName),
                                                        selected: tubeViewModel.selectedBatchIndex == index,
                                                        onSelected: (bool selected) {
                                                          tubeViewModel.selectBatch(
                                                              selected ? index : tubeViewModel.selectedBatchIndex, batches[index]);
                                                        },
                                                        selectedColor: primaryColor,
                                                        backgroundColor: chipUnselectedColor,
                                                        labelStyle: TextStyle(
                                                            fontSize: dimen16,
                                                            fontFamily: FontFamily.openSans,
                                                            fontWeight: FontWeight.w500,
                                                            color: tubeViewModel.selectedBatchIndex == index ? Colors.white : textColor),
                                                      ),
                                                    );
                                            },
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                  spacing(height: dimen18),
                                  InkWell(
                                    onTap: () {
                                      showModalBottomSheet(
                                          context: context,
                                          isScrollControlled: true,
                                          builder: (context) {
                                            return AddBatchBottomSheet(project: widget.project);
                                          });
                                    },
                                    child: ButtonSecondary(
                                      buttonTitle: StringConsts.addNewBatch,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: dimen20, right: dimen20, top: dimen18, bottom: dimen25),
                            child: SizedBox(
                              width: double.maxFinite,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(StringConsts.notes),
                                  spacing(height: dimen6),
                                  CustomTextField(
                                    hint: "",
                                    maxLines: 5,
                                    maxLength: Constants.notesTextLength,
                                    textEditingController: _notesEditingController,
                                  ),
                                  spacing(height: dimen18),
                                  Row(
                                    children: [
                                      Expanded(
                                          child: Padding(
                                        padding: const EdgeInsets.only(right: dimen8),
                                        child: InkWell(
                                          onTap: () {
                                            Navigator.of(context).pop();
                                          },
                                          child: ButtonPrimaryOutline(buttonTitle: StringConsts.cancel),
                                        ),
                                      )),
                                      Expanded(
                                          child: Padding(
                                        padding: const EdgeInsets.only(left: dimen8),
                                        child: tubeViewModel.loading
                                            ? const Center(child: CircularProgressIndicator())
                                            : InkWell(
                                                onTap: () async {
                                                  await _saveTube(tubeViewModel);
                                                },
                                                child: ButtonPrimary(buttonTitle: StringConsts.submit),
                                              ),
                                      )),
                                    ],
                                  ),
                                  spacing(height: dimen25)
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ));
        },
      ),
    );
  }
}
