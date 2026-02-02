import 'package:flutter/material.dart';
import 'package:gradko_app/db/model/tube_model.dart';
import 'package:gradko_app/network/viewmodel/sync_viewmodel.dart';
import 'package:gradko_app/widgets/custom_chip_widget.dart';
import 'package:gradko_app/widgets/dialogs/barcode_action_dialog.dart';
import 'package:gradko_app/widgets/loader_widget.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../network/viewmodel/tube_viewmodel.dart';
import '../utils/Constants.dart';
import '../utils/custom_colors.dart';
import '../utils/dimens.dart';
import '../utils/extensions.dart';
import '../utils/font_family.dart';
import '../utils/formatter.dart';
import '../utils/strings.dart';
import '../widgets/button_primary.dart';
import '../widgets/button_primary_outline.dart';
import '../widgets/custom_appbar.dart';
import '../widgets/custom_text_field.dart';

class TubeOffScreen extends StatefulWidget {
  const TubeOffScreen({super.key, required this.code, required this.tube, this.showBarcodeAlert = false});

  final TubeModel tube;
  final String code;
  final bool showBarcodeAlert;

  @override
  State<TubeOffScreen> createState() => _TubeOffScreenState();
}

class _TubeOffScreenState extends State<TubeOffScreen> {
  String _selectedDate = currentDateOrTime(Formatter.backendDateFormat);
  String _selectedTime = currentDateOrTime(Formatter.backendTimeFormat);
  final _notesEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.showBarcodeAlert) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        BarcodeActionDialog.show(
          context: context,
          onPositiveClick: () {
            Navigator.of(context).pop();
          },
        );
      });
    }
  }

  Future<void> _pickTime(BuildContext context) async {
    final TimeOfDay? pickedTime =
    await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (pickedTime != null) {
      final now = DateTime.now();
      final selectedTime = DateTime(
          now.year, now.month, now.day, pickedTime.hour, pickedTime.minute);
      setState(() {
        _selectedTime = dateFormat(Formatter.backendTimeFormat, selectedTime);
      });
    }
  }

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
        context: context,
        firstDate: DateTime(2000),
        lastDate: DateTime.now(),
        initialDate: DateTime.now());
    if (pickedDate != null) {
      setState(() {
        _selectedDate = dateFormat(Formatter.backendDateFormat, pickedDate);
      });
    }
  }

  bool _validateTimeOffDateTime(BuildContext context,
      String timeOnDate, String timeOn, String timeOffDate, String timeOff) {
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

  Future<void> _updateTube(TubeViewmodel tubeViewmodel) async {
    final existingTube = widget.tube;
    existingTube.dateOff = _selectedDate;
    existingTube.timeOff = _selectedTime;
    existingTube.offNotes = _notesEditingController.text;
    existingTube.tubeStatus = TubeStatus.timeOff;

    await tubeViewmodel.updateTube(existingTube, context);
    if (context.mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final tubeViewModel = Provider.of<TubeViewmodel>(context);
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: CustomAppBar(appbarColor: primaryColor, isImageTitle: true),
      body: Consumer<SyncViewmodel>(
        builder: (context,syncViewmodel,child){
            return syncViewmodel.isSyncing
                ? const LoaderWidget()
                : SingleChildScrollView(
              child: Column(
                children: [
                  Stack(
                    children: [
                      // Image.asset("assets/images/tube_image.png"),
                      Image.asset("assets/images/tube_collect.png"),
                      Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: double.maxFinite,
                            height: 44,
                            color: Colors.black.withValues(alpha:0.5),
                            child: Align(
                              alignment: Alignment.center,
                              child: Text(
                                textAlign: TextAlign.center,
                                widget.code,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 26),
                              ),
                            ),
                          ))
                    ],
                  ),
                  Container(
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
                                  Text(
                                    '${StringConsts.dateOn}: ',
                                    style: TextStyle(
                                        color: textColor,
                                        fontSize: dimen13,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Expanded(
                                    child: Text(
                                      Formatter.formatToUiDate(widget.tube.dateOn),
                                      style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: dimen13,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Text(
                                    '${StringConsts.timeOn}: ',
                                    style: TextStyle(
                                        color: textColor,
                                        fontSize: dimen13,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Expanded(
                                    child: Text(
                                      Formatter.formatToUiTime(widget.tube.timeOn),
                                      style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: dimen13,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                              spacing(height: dimen12),
                              Row(
                                children: [
                                  Expanded(
                                      child: Text(
                                        StringConsts.dateOff,
                                        style: TextStyle(
                                            color: textColor,
                                            fontSize: dimen13,
                                            fontWeight: FontWeight.bold),
                                      )),
                                  Expanded(
                                      child: Text(
                                        StringConsts.timeOff,
                                        style: TextStyle(
                                            color: textColor,
                                            fontSize: dimen13,
                                            fontWeight: FontWeight.bold),
                                      )),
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
                                          _pickDate(context);
                                        },
                                        child: Container(
                                          height: dimen48,
                                          decoration: roundedCornersDecoration(),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Padding(
                                                  padding: const EdgeInsets.only(
                                                      left: dimen16),
                                                  child: Text(
                                                    Formatter.formatToUiDate(
                                                        _selectedDate),
                                                    style: TextStyle(
                                                        color: textColor,
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: dimen14),
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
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
                                        _pickTime(context);
                                      },
                                      child: Container(
                                        height: dimen48,
                                        decoration: roundedCornersDecoration(),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    left: dimen16),
                                                child: Text(
                                                  Formatter.formatToUiTime(
                                                      _selectedTime),
                                                  style: TextStyle(
                                                      color: textColor,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: dimen14),
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                              const EdgeInsets.only(right: dimen16),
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
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: dimen16),
                                  decoration: roundedCornersDecoration(),
                                  child: Padding(
                                    padding:
                                    const EdgeInsets.symmetric(vertical: dimen10),
                                    child: Text(
                                      textAlign: TextAlign.left,
                                      widget.tube.locationName ?? '',
                                      style: const TextStyle(
                                          fontSize: dimen16,
                                          fontFamily: FontFamily.openSans,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  )),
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
                                CustomChipWidget(chipText: widget.tube.tubeType ??
                                    ''),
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
                                CustomChipWidget(chipText: widget.tube.batchName ??
                                    ''),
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
                                          padding: const EdgeInsets.only(
                                              right: dimen8),
                                          child: InkWell(
                                            onTap: () {
                                              Navigator.of(context).pop();
                                            },
                                            child: ButtonPrimaryOutline(
                                                buttonTitle: StringConsts.cancel),
                                          ),
                                        )),
                                    Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              left: dimen8),
                                          child: tubeViewModel.loading
                                              ? const Center(
                                              child: CircularProgressIndicator())
                                              : InkWell(
                                            onTap: () {
                                              if (_validateTimeOffDateTime(
                                                  context,
                                                  widget.tube.dateOn!,
                                                  widget.tube.timeOn!,
                                                  _selectedDate, _selectedTime)){
                                                _updateTube(tubeViewModel);
                                              }
                                            },
                                            child: ButtonPrimary(
                                                buttonTitle: StringConsts.submit),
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
      )
    );
  }
}
