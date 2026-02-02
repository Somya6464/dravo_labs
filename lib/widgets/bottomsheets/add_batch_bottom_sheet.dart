import 'package:flutter/material.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/network/viewmodel/batch_viewmodel.dart';
import 'package:provider/provider.dart';

import '../../db/model/batch_model.dart';
import '../../providers/database_provider.dart';
import '../../utils/custom_colors.dart';
import '../../utils/dimens.dart';
import '../../utils/extensions.dart';
import '../../utils/font_family.dart';
import '../../utils/strings.dart';
import '../../utils/validators.dart';
import '../button_primary.dart';
import '../custom_text_field.dart';
import '../heading_text_widget.dart';
import '../input_heading_widget.dart';

class AddBatchBottomSheet extends StatefulWidget {
  const AddBatchBottomSheet({super.key, required this.project});

  final Project project;

  @override
  State<AddBatchBottomSheet> createState() => _AddBatchBottomSheetState();
}

class _AddBatchBottomSheetState extends State<AddBatchBottomSheet> {
  String _batchName = '';

  String _sorNumber = '';

  String _jobNumber = '';

  final _formKey = GlobalKey<FormState>();

  FocusNode focusNode = FocusNode();

  Future<void> _saveBatchToDb(BatchViewmodel batchViewmodel) async {
    final batch = Batch(
      projectId: widget.project.projectId,
      batchName: _batchName,
      sorNumber: _sorNumber,
      jobNumber: _jobNumber.isEmpty ? null : _jobNumber,
      createdAt: currentDateTimeWithoutMillis(),
      updatedAt: currentDateTimeWithoutMillis(),
    );

    await batchViewmodel.addBatch(batch, context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Consumer<BatchViewmodel>(
        builder: (context, viewmodel, child) {
          return Container(
            decoration: bottomSheetDecoration(),
            child: Padding(
              padding: const EdgeInsets.only(left: 25, right: 25, top: 11, bottom: 30),
              child: Wrap(
                children: [
                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: Image.asset("assets/images/line_icon.png"),
                        ),
                        spacing(height: 12),
                        HeadingTextWidget(text: StringConsts.addNewBatch),
                        spacing(height: 12),
                        InputHeadingWidget(text: StringConsts.batchName),
                        spacing(height: 5),
                        CustomTextField(
                          focusNode: focusNode,
                          hint: StringConsts.batchName,
                          validator: (value) => Validators.emptyFieldValidator(value, StringConsts.batchName),
                          onSaved: (value) => {_batchName = value!},
                        ),
                        spacing(height: 12),
                        InputHeadingWidget(text: StringConsts.sorNumber),
                        spacing(height: 5),
                        CustomTextField(
                          allowSpacing: false,
                          inputType: TextInputType.number,
                          hint: StringConsts.sorNumber,
                          validator: (value) => Validators.emptyFieldValidator(value, StringConsts.sorNumber),
                          onSaved: (value) => {_sorNumber = value!},
                        ),
                        spacing(height: 12),
                        InputHeadingWidget(text: StringConsts.jobNumber),
                        spacing(height: 5),
                        CustomTextField(
                          allowSpacing: true,
                          hint: StringConsts.jobNumber,
                          // validator: (value) => Validators.emptyFieldValidator(
                          //     value, StringConsts.jobNumber),
                          onSaved: (value) => {_jobNumber = value ?? ''},
                        ),
                        spacing(height: dimen8),
                        RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                  text: StringConsts.note,
                                  style:
                                      TextStyle(fontFamily: FontFamily.openSans, color: textColor, fontSize: dimen14, fontWeight: FontWeight.bold)),
                              TextSpan(
                                text: StringConsts.scanNoteDescription,
                                style: TextStyle(
                                    fontFamily: FontFamily.openSans, color: textColorSecondary, fontSize: dimen13, fontWeight: FontWeight.w500),
                              )
                            ],
                          ),
                        ),
                        spacing(height: dimen16),
                        viewmodel.addBatchLoading
                            ? const Align(alignment: Alignment.center, child: CircularProgressIndicator())
                            : InkWell(
                                child: ButtonPrimary(buttonTitle: StringConsts.submit),
                                onTap: () async {
                                  if (_formKey.currentState!.validate()) {
                                    _formKey.currentState!.save();

                                    final existingBatch = await DatabaseProvider().findBatchByName(_batchName ?? '', widget.project.projectId ?? '');
                                    if (existingBatch != null) {
                                      if (context.mounted) {
                                        Navigator.of(context).pop();
                                        showSnackBar(context, StringConsts.batchAlreadyExistWithName);
                                        return;
                                      }
                                    }
                                    await _saveBatchToDb(viewmodel);
                                    Navigator.pop(context);
                                  }
                                },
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
    );
  }
}
