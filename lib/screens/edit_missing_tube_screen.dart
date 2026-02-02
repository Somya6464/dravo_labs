import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
import 'package:gradko_app/widgets/button_secondary.dart';
import 'package:gradko_app/widgets/custom_appbar.dart';
import 'package:gradko_app/widgets/custom_text_field.dart';
import 'package:gradko_app/widgets/loader_widget.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../utils/permissions/alert_delete.dart';
import '../utils/permissions/app_strings.dart';
import '../widgets/bottomsheets/add_batch_bottom_sheet.dart';

class EditMissingTubeScreen extends StatefulWidget {
  const EditMissingTubeScreen({
    super.key,
    required this.project,
    required this.tube,
  });

  final Project project;
  final TubeModel tube;

  @override
  State<EditMissingTubeScreen> createState() => _EditMissingTubeScreenState();
}

class _EditMissingTubeScreenState extends State<EditMissingTubeScreen> {
  Location? _selectedLocation;

  final tubeTypes = [
    TubeType(tubeTypeId: 1, tubeTypeName: "Nitrogen Dioxide", tubeCode: 'NO2'),
    TubeType(tubeTypeId: 2, tubeTypeName: "Sulphur Dioxide", tubeCode: 'SO2'),
    TubeType(tubeTypeId: 3, tubeTypeName: "Ozone", tubeCode: 'O3'),
    TubeType(tubeTypeId: 4, tubeTypeName: "Hydrogen sulphide", tubeCode: 'H2S'),
    TubeType(tubeTypeId: 5, tubeTypeName: "Ammonia", tubeCode: 'NH3')
  ];

  late String _selectedOnDate;
  late String _selectedOnTime;
  late String _selectedOffDate;
  late String _selectedOffTime;

  final _notesOnEditingController = TextEditingController();
  final _notesOffEditingController = TextEditingController();
  final _notesMissingEditingController = TextEditingController();
  Future<void> _pickOffTime(BuildContext context) async {
    final TimeOfDay? pickedTime =
        await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (pickedTime != null) {
      final now = DateTime.now();
      final selectedTime = DateTime(
          now.year, now.month, now.day, pickedTime.hour, pickedTime.minute);
      setState(() {
        _selectedOffTime =
            dateFormat(Formatter.backendTimeFormat, selectedTime);
      });
    }
  }

  Future<void> _pickOffDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
        context: context,
        firstDate: DateTime(2000),
        lastDate: DateTime.now(),
        initialDate: DateTime.now());
    if (pickedDate != null) {
      setState(() {
        _selectedOffDate = dateFormat(Formatter.backendDateFormat, pickedDate);
      });
    }
  }

  Future<void> _pickOnTime(BuildContext context) async {
    final TimeOfDay? pickedTime =
        await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (pickedTime != null) {
      final now = DateTime.now();
      final selectedTime = DateTime(
          now.year, now.month, now.day, pickedTime.hour, pickedTime.minute);
      setState(() {
        _selectedOnTime = dateFormat(Formatter.backendTimeFormat, selectedTime);
      });
    }
  }

  Future<void> _pickOnDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
        context: context,
        firstDate: DateTime(2000),
        lastDate: DateTime.now(),
        initialDate: DateTime.now());
    if (pickedDate != null) {
      setState(() {
        _selectedOnDate = dateFormat(Formatter.backendDateFormat, pickedDate);
      });
    }
  }

  late int locationIndex;

  Future<void> _updateTube(TubeViewmodel tubeViewmodel) async {
    final tube = TubeModel(
      tubeId: widget.tube.tubeId,
      projectId: widget.project.projectId,
      tubeNumber: widget.tube.tubeNumber,
      dateOn: _selectedOnDate,
      timeOn: _selectedOnTime,
      dateOff: tubeViewmodel.isTubeOff ? _selectedOffDate : null,
      timeOff: tubeViewmodel.isTubeOff ? _selectedOffTime : null,
      isEdited: int.tryParse(widget.tube.tubeId!) == null ? false : true,
      isDeleted: false,
      locationName: tubeViewmodel.getSeletedLocation?.locationName ?? 
                    _selectedLocation?.locationName ?? 
                    widget.tube.locationName,
      tubeType:
          tubeViewmodel.selectedTubeType?.tubeTypeName ?? widget.tube.tubeType,
      batchName:
          tubeViewmodel.selectedBatch?.batchName ?? widget.tube.batchName,
      onNotes: _notesOnEditingController.text,
      offNotes: _notesOffEditingController.text,
      missingNotes: _notesMissingEditingController.text,
      tubeStatus:
          tubeViewmodel.isTubeOff ? TubeStatus.timeOff : TubeStatus.timeOn,
      createdAt: widget.tube.createdAt,
      updatedAt: currentDateTimeWithoutMillis(),
    );
    await tubeViewmodel.editTube(tube, context);
    if (context.mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _deleteTube(TubeViewmodel tubeViewmodel) async {
    final tube = widget.tube;
    tube.isDeleted = true;
    tube.isEdited = false;
    tube.updatedAt = currentDateTimeWithoutMillis();
    printLog("Tube Time On : ${tube.toMap()}");
    await tubeViewmodel.deleteTube(tube, context).then((_) {
      if (context.mounted) {
        Navigator.of(context).pop();
      }
    });
  }

  bool _validateTimeOffDateTime(BuildContext context, String timeOnDate,
      String timeOn, String timeOffDate, String timeOff) {
    final DateFormat dateFormat = DateFormat(Formatter.backendDateFormat);
    final DateFormat timeFormat = DateFormat(Formatter.backendTimeFormat);

    // Parse the date strings
    DateTime firstDate = dateFormat.parse(timeOnDate);
    DateTime secondDate = dateFormat.parse(timeOffDate);

    DateTime firstTime = timeFormat.parse(timeOn);
    DateTime secondTime = timeFormat.parse(timeOff);

    DateTime firstDateTime = DateTime(
      firstDate.year,
      firstDate.month,
      firstDate.day,
      firstTime.hour,
      firstTime.minute,
      firstTime.second,
    );

    DateTime secondDateTime = DateTime(
      secondDate.year,
      secondDate.month,
      secondDate.day,
      secondTime.hour,
      secondTime.minute,
      secondTime.second,
    );
    if (secondDateTime.isBefore(firstDateTime)) {
      showSnackBar(context, StringConsts.timeOffDateError);
      return false;
    } else {
      printLog("Date and time are valid.");
      return true;
    }
  }

  @override
  void initState() {
    super.initState();
    _selectedOffDate =
        widget.tube.dateOff == "0000-00-00" || widget.tube.dateOff == null
            ? currentDateOrTime(Formatter.backendDateFormat)
            : widget.tube.dateOff!;
    _selectedOffTime =
        widget.tube.timeOff == "00:00:00" || widget.tube.timeOff == null
            ? currentDateOrTime(Formatter.backendTimeFormat)
            : widget.tube.timeOff!;
    _selectedOnDate = widget.tube.dateOn!;
    _selectedOnTime = widget.tube.timeOn!;
    _notesOffEditingController.text = widget.tube.offNotes ?? "";
    _notesOnEditingController.text = widget.tube.onNotes ?? "";
    _notesMissingEditingController.text = widget.tube.missingNotes ?? "";

    locationIndex = tubeTypes
        .indexWhere((test) => test.tubeTypeName == widget.tube.tubeType);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TubeViewmodel>().changeTubeOffToTrue();
    });
  }

  @override
  void dispose() {
    _notesOffEditingController.dispose();
    _notesOnEditingController.dispose();
    _notesMissingEditingController.dispose();

    super.dispose();
  }

  bool isValidDate(String dateStr) {
    try {
      DateTime.parse(dateStr);
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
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
                        Image.asset("assets/images/tube_collect.png"),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: double.maxFinite,
                            height: 44.h,
                            color: Colors.black.withValues(alpha: 0.5),
                            child: Align(
                              alignment: Alignment.center,
                              child: Text(
                                textAlign: TextAlign.center,
                                widget.tube.tubeNumber ?? "",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 26.sp,
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    Consumer<TubeViewmodel>(
                        builder: (context, tubeViewModel, child) {
                      return Container(
                        width: double.maxFinite,
                        color: backgroundColor,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: dimen20,
                                  right: dimen20,
                                  top: dimen18,
                                  bottom: dimen21),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          StringConsts.dateOn,
                                          style: TextStyle(
                                            color: textColor,
                                            fontSize: dimen13,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          StringConsts.timeOn,
                                          style: TextStyle(
                                            color: textColor,
                                            fontSize: dimen13,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  spacing(height: dimen4),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              right: dimen22),
                                          child: InkWell(
                                            onTap: () {
                                              _pickOnDate(context);
                                            },
                                            child: Container(
                                              height: dimen48,
                                              decoration:
                                                  roundedCornersDecoration(),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: dimen16),
                                                      child: Text(
                                                        Formatter.formatToUiDate(
                                                            _selectedOnDate),
                                                        style: TextStyle(
                                                            color: textColor,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: dimen14),
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            right: dimen16),
                                                    child: Image.asset(
                                                        "assets/images/calendar.png"),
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
                                            _pickOnTime(context);
                                          },
                                          child: Container(
                                            height: dimen48,
                                            decoration:
                                                roundedCornersDecoration(),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            left: dimen16),
                                                    child: Text(
                                                      Formatter.formatToUiTime(
                                                          _selectedOnTime),
                                                      style: TextStyle(
                                                          color: textColor,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: dimen14),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          right: dimen16),
                                                  child: Image.asset(
                                                      "assets/images/clock.png"),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Visibility(
                                        visible: tubeViewModel.isTubeOff,
                                        child: Expanded(
                                          child: Text(
                                            StringConsts.dateOff,
                                            style: TextStyle(
                                              color: textColor,
                                              fontSize: dimen13,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Visibility(
                                        visible: tubeViewModel.isTubeOff,
                                        child: Expanded(
                                          child: Text(
                                            StringConsts.timeOff,
                                            style: TextStyle(
                                              color: textColor,
                                              fontSize: dimen13,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  spacing(height: dimen4),
                                  Row(
                                    children: [
                                      Visibility(
                                        visible: tubeViewModel.isTubeOff,
                                        child: Expanded(
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                right: dimen22),
                                            child: InkWell(
                                              onTap: () {
                                                _pickOffDate(context);
                                              },
                                              child: Container(
                                                height: dimen48,
                                                decoration:
                                                    roundedCornersDecoration(),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: dimen16),
                                                        child: Text(
                                                          Formatter.formatToUiDate(
                                                              _selectedOffDate),
                                                          style: TextStyle(
                                                              color: textColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize:
                                                                  dimen14),
                                                        ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              right: dimen16),
                                                      child: Image.asset(
                                                          "assets/images/calendar.png"),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Visibility(
                                        visible: tubeViewModel.isTubeOff,
                                        child: Expanded(
                                          child: InkWell(
                                            onTap: () {
                                              _pickOffTime(context);
                                            },
                                            child: Container(
                                              height: dimen48,
                                              decoration:
                                                  roundedCornersDecoration(),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: dimen16),
                                                      child: Text(
                                                        Formatter.formatToUiTime(
                                                            _selectedOffTime),
                                                        style: TextStyle(
                                                            color: textColor,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: dimen14),
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            right: dimen16),
                                                    child: Image.asset(
                                                        "assets/images/clock.png"),
                                                  )
                                                ],
                                              ),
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
                                      style: TextStyle(
                                          fontSize: dimen13,
                                          color: textColor,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                  spacing(height: dimen6),
                                  Container(
                                      width: double.maxFinite,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: dimen16),
                                      decoration: roundedCornersDecoration(),
                                      child: StreamBuilder<List<Location>>(
                                        stream: DatabaseProvider()
                                            .watchLocations(
                                                widget.project.projectId),
                                        builder: (context, snapshot) {
                                          if (!snapshot.hasData ||
                                              snapshot.data!.isEmpty) {
                                            return Center(
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  vertical: dimen10,
                                                ),
                                                child: Text(
                                                  StringConsts
                                                      .noLocationsAvailablePleaseCreateOne,
                                                  style: const TextStyle(
                                                      fontSize: dimen16,
                                                      fontFamily:
                                                          FontFamily.openSans,
                                                      fontWeight:
                                                          FontWeight.w500),
                                                ),
                                              ),
                                            );
                                          }
                                          final locations = snapshot.data!;
                                          int dataLocation =
                                              locations.indexWhere((index) =>
                                                  index.locationName ==
                                                  widget.tube.locationName);
                                          
                                          // Determine the selected location
                                          Location? selectedLoc = tubeViewModel.getSeletedLocation;
                                          if (selectedLoc == null || !locations.contains(selectedLoc)) {
                                            selectedLoc = locations[dataLocation];
                                          }
                                          
                                          return DropdownButtonHideUnderline(
                                            child: DropdownButton<Location>(
                                              isExpanded: true,
                                              icon: Image.asset(
                                                  "assets/images/arrow_down.png"),
                                              value: selectedLoc,
                                              hint: const Text(
                                                "Select Location",
                                              ),
                                              items: locations
                                                  .map((Location location) {
                                                return DropdownMenuItem<
                                                    Location>(
                                                  value: location,
                                                  child: Text(
                                                    location.locationName,
                                                    style: TextStyle(
                                                      fontSize: dimen16,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: textColor,
                                                      fontFamily:
                                                          FontFamily.openSans,
                                                    ),
                                                  ),
                                                );
                                              }).toList(),
                                              onChanged: (Location? value) {
                                                if (value != null) {
                                                  tubeViewModel.addLocation(value);
                                                  setState(() {
                                                    _selectedLocation = value;
                                                  });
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
                                padding: const EdgeInsets.only(
                                    top: dimen15,
                                    left: dimen20,
                                    right: dimen20,
                                    bottom: dimen20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      StringConsts.tubeType,
                                      style: TextStyle(
                                          color: textColor,
                                          fontSize: dimen15,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: FontFamily.openSans),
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
                                            padding: const EdgeInsets.only(
                                                right: dimen5),
                                            child: ChoiceChip(
                                              elevation: dimen5,
                                              showCheckmark: false,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          dimen20)),
                                              label: Text(tubeTypes[index]
                                                  .tubeTypeName),
                                              selected: tubeViewModel
                                                          .selectedTubeTypeIndex ==
                                                      -1
                                                  ? locationIndex == index
                                                  : tubeViewModel
                                                          .selectedTubeTypeIndex ==
                                                      index,
                                              onSelected: (bool selected) {
                                                tubeViewModel.selectTubeType(
                                                    selected
                                                        ? index
                                                        : tubeViewModel
                                                            .selectedTubeTypeIndex,
                                                    tubeTypes[index]);
                                              },
                                              selectedColor: primaryColor,
                                              backgroundColor:
                                                  chipUnselectedColor,
                                              labelStyle: TextStyle(
                                                  fontSize: dimen16,
                                                  fontFamily:
                                                      FontFamily.openSans,
                                                  fontWeight: FontWeight.w500,
                                                  color: tubeViewModel
                                                              .selectedTubeTypeIndex ==
                                                          index
                                                      ? Colors.white
                                                      : textColor),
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
                                padding: const EdgeInsets.only(
                                    top: dimen15,
                                    left: dimen20,
                                    right: dimen20,
                                    bottom: dimen20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      StringConsts.batch,
                                      style: TextStyle(
                                          color: textColor,
                                          fontSize: dimen15,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: FontFamily.openSans),
                                    ),
                                    spacing(height: dimen12),
                                    StreamBuilder<List<Batch>>(
                                      stream: DatabaseProvider().watchBatches(
                                          widget.project.projectId),
                                      builder: (context, snapshot) {
                                        if (snapshot.hasError) {
                                          return Center(
                                            child: Text(
                                              "Error",
                                              style: TextStyle(
                                                  fontSize: dimen16,
                                                  color: textColor,
                                                  fontFamily:
                                                      FontFamily.openSans),
                                            ),
                                          );
                                        } else if (!snapshot.hasData ||
                                            snapshot.data!.isEmpty) {
                                          return Center(
                                            child: Text(StringConsts
                                                .noBatchesAvailablePleaseCreateOne),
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
                                                return batches[index]
                                                                .isDeleted !=
                                                            null &&
                                                        batches[index]
                                                                .isDeleted ==
                                                            true
                                                    ? const SizedBox()
                                                    : Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          right: dimen5),
                                                  child: ChoiceChip(
                                                    elevation: dimen5,
                                                    showCheckmark: false,
                                                    shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                                    dimen20)),
                                                    label: Text(batches[index]
                                                        .batchName),
                                                    selected: tubeViewModel
                                                                .selectedBatchIndex ==
                                                            -1
                                                        ? batches.indexWhere((test) =>
                                                                test.batchName ==
                                                                widget.tube
                                                                    .batchName) ==
                                                            index
                                                        : tubeViewModel
                                                                .selectedBatchIndex ==
                                                            index,
                                                    onSelected:
                                                        (bool selected) {
                                                      tubeViewModel.selectBatch(
                                                                selected
                                                                    ? index
                                                                    : tubeViewModel
                                                                        .selectedBatchIndex,
                                                          batches[index]);
                                                    },
                                                    selectedColor: primaryColor,
                                                    backgroundColor:
                                                        chipUnselectedColor,
                                                    labelStyle: TextStyle(
                                                        fontSize: dimen16,
                                                        fontFamily:
                                                            FontFamily.openSans,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: tubeViewModel
                                                                    .selectedBatchIndex ==
                                                                index
                                                            ? Colors.white
                                                            : textColor),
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
                                              return AddBatchBottomSheet(
                                                  project: widget.project);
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
                              padding: const EdgeInsets.only(
                                  left: dimen20,
                                  right: dimen20,
                                  top: dimen18,
                                  bottom: dimen25),
                              child: SizedBox(
                                width: double.maxFinite,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(StringConsts.notesOn),
                                    spacing(height: dimen6),
                                    CustomTextField(
                                      hint: "",
                                      maxLines: 5,
                                      maxLength: Constants.notesTextLength,
                                      textEditingController:
                                          _notesOnEditingController,
                                    ),
                                    spacing(height: dimen12),
                                    Visibility(
                                      visible: tubeViewModel.isTubeOff,
                                      child: Text(
                                        StringConsts.notesOff,
                                      ),
                                    ),
                                    Visibility(
                                      visible: tubeViewModel.isTubeOff,
                                      child: spacing(
                                        height: dimen6,
                                      ),
                                    ),
                                    Visibility(
                                      visible: tubeViewModel.isTubeOff,
                                      child: CustomTextField(
                                        hint: "",
                                        maxLines: 5,
                                        maxLength: Constants.notesTextLength,
                                        textEditingController:
                                            _notesOffEditingController,
                                      ),
                                    ),
                                    spacing(height: dimen12),
                                    Text(StringConsts.missingNotes),
                                    spacing(height: dimen6),
                                    CustomTextField(
                                      hint: "",
                                      maxLines: 5,
                                      maxLength: Constants.notesTextLength,
                                      textEditingController:
                                      _notesMissingEditingController,
                                    ),
                                    spacing(height: dimen12),
                                    Padding(
                                      padding:
                                          const EdgeInsets.only(left: dimen8),
                                      child: tubeViewModel.loading
                                          ? const Center(
                                              child:
                                                  CircularProgressIndicator())
                                          : Column(
                                              children: [
                                                spacing(height: 19.h),
                                                InkWell(
                                                  onTap: () {
                                                    if (tubeViewModel
                                                            .isTubeOff &&
                                                        _validateTimeOffDateTime(
                                                          context,
                                                          _selectedOnDate,
                                                          _selectedOnTime,
                                                          _selectedOffDate,
                                                          _selectedOffTime,
                                                        )) {
                                                      _updateTube(
                                                          tubeViewModel);
                                                    } else if (!tubeViewModel
                                                        .isTubeOff) {
                                                      _updateTube(
                                                          tubeViewModel);
                                                    }
                                                  },
                                                  child: ButtonPrimary(
                                                    buttonTitle:
                                                        StringConsts.update,
                                                  ),
                                                ),
                                                spacing(height: 12.h),
                                                InkWell(
                                                  onTap: () => AlertDelete
                                                      .showActionDialog(
                                                          context: context,
                                                          description: AppStrings
                                                              .deleteTubeAlert,
                                                          onPositiveClick:
                                                              () async {
                                                            await _deleteTube(
                                                                    tubeViewModel)
                                                                .whenComplete(
                                                                    () {
                                                              syncViewmodel
                                                                  .navigateToDashboard();
                                                            });
                                                          },
                                                          onNegativeClick: () {
                                                            if (context
                                                                .mounted) {
                                                              Navigator.of(
                                                                      context)
                                                                  .pop();
                                                            }
                                                          }),
                                                  child: ButtonPrimary(
                                                    buttonTitle:
                                                        StringConsts.delete,
                                                    buttonColor:
                                                        deleteButtonColor,
                                                    buttonTextColor:
                                                        deleteTextColor,
                                                  ),
                                                ),
                                              ],
                                            ),
                                    ),
                                    spacing(height: dimen25)
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      );
                    }),
                  ],
                ));
        },
      ),
    );
  }
}
