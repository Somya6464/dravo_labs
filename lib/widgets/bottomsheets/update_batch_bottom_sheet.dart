import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/network/viewmodel/batch_viewmodel.dart';
import 'package:provider/provider.dart';

import '../../db/model/batch_model.dart';
import '../../network/viewmodel/sync_viewmodel.dart';
import '../../network/viewmodel/tube_viewmodel.dart';
import '../../providers/database_provider.dart';
import '../../utils/connection_validator.dart';
import '../../utils/custom_colors.dart';
import '../../utils/dimens.dart';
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

class UpdateBatchBottomSheet extends StatefulWidget {
  const UpdateBatchBottomSheet({super.key, required this.project, required this.batch});

  final Project project;
  final Batch batch;

  @override
  State<UpdateBatchBottomSheet> createState() => _UpdateBatchBottomSheetState();
}

class _UpdateBatchBottomSheetState extends State<UpdateBatchBottomSheet> {
  final TextEditingController _batchNameController = TextEditingController();
  final TextEditingController _sortNumberController = TextEditingController();
  final TextEditingController _jobNumberController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  FocusNode focusNode = FocusNode();

  Future<void> _updateBatch(BatchViewmodel batchViewmodel) async {
    final batch = Batch(
      batchId: widget.batch.batchId,
      projectId: widget.project.projectId,
      batchName: _batchNameController.text.trim(),
      sorNumber: _sortNumberController.text,
      jobNumber: _jobNumberController.text.isEmpty ? null : _jobNumberController.text,
      isEdited: int.tryParse(widget.batch.batchId!) == null ? false : true,
      isDeleted: false,
      createdAt: widget.batch.createdAt,
      updatedAt: currentDateTimeWithoutMillis(),
    );
    await getToBeEditedTube(widget.project.projectId!, widget.batch.batchName, context);
    await batchViewmodel.updateBatch(widget.project.projectId!, batch, context);
  }

  Future<void> getToBeEditedTube(String projectId, String batchName, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    final tubes = await DatabaseProvider().findAllTubes(projectId);
     if (!context.mounted) return; // ✅ prevent using context if widget is disposed
    for (var tube in tubes) {
      if ((tube.projectId == projectId) && (tube.batchName == batchName)) {
        if (batchName != _batchNameController.text && isConnected == false) {
          tube.batchName = _batchNameController.text;
          context.read<TubeViewmodel>().updateTube(tube, context);
        }
      }
    }
  }

  Future<void> _deleteBatch(BatchViewmodel batchViewmodel) async {
    final batch = widget.batch;
    batch.updatedAt = currentDateTimeWithoutMillis();
    batch.isDeleted = true;
    batch.isEdited = false;
    await batchViewmodel.deleteBatch(widget.project.projectId!, batch, context);
  }

  @override
  void initState() {
    _batchNameController.text = widget.batch.batchName;
    _sortNumberController.text = widget.batch.sorNumber;
    _jobNumberController.text = widget.batch.jobNumber ?? '';

    super.initState();
  }

  @override
  void dispose() {
    _batchNameController.dispose();
    _sortNumberController.dispose();
    _jobNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SyncViewmodel>(builder: (context, syncViewmodel, child) {
      return syncViewmodel.isSyncing
          ? const LoaderWidget()
          : Padding(
              padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Consumer<BatchViewmodel>(
                builder: (context, viewModel, child) {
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
                                  textEditingController: _batchNameController,
                                  validator: (value) => Validators.emptyFieldValidator(value, StringConsts.batchName),
                                  onSaved: (value) => {_batchNameController.text = value!},
                                ),
                                spacing(height: 12),
                                InputHeadingWidget(text: StringConsts.sorNumber),
                                spacing(height: 5),
                                CustomTextField(
                                  allowSpacing: false,
                                  inputType: TextInputType.number,
                                  hint: StringConsts.sorNumber,
                                  textEditingController: _sortNumberController,
                                  validator: (value) => Validators.emptyFieldValidator(value, StringConsts.sorNumber),
                                  onSaved: (value) => {_sortNumberController.text = value!},
                                ),
                                spacing(height: 12),
                                InputHeadingWidget(text: StringConsts.jobNumber),
                                spacing(height: 5),
                                CustomTextField(
                                  allowSpacing: true,
                                  hint: StringConsts.jobNumber,
                                  textEditingController: _jobNumberController,
                                  // validator: (value) =>
                                  //     Validators.emptyFieldValidator(
                                  //         value, StringConsts.jobNumber),
                                  onSaved: (value) => {_jobNumberController.text = value ?? ''},
                                ),
                                spacing(height: dimen16),
                                if (viewModel.editBatchLoading)
                                  const Align(
                                    alignment: Alignment.center,
                                    child: CircularProgressIndicator(),
                                  )
                                else
                                  Column(
                                    children: [
                                      spacing(height: 19.h),
                                      InkWell(
                                        onTap: () {
                                          if (_formKey.currentState!.validate()) {
                                            _formKey.currentState!.save();
                                            _updateBatch(viewModel).whenComplete(() {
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
                                            description: AppStrings.deleteBatchAlert,
                                            onPositiveClick: () {
                                              _deleteBatch(viewModel).whenComplete(() {
                                                syncViewmodel.navigateToDashboard();
                                                viewModel.seletedBatchNull();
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
            );
    });
  }
}
