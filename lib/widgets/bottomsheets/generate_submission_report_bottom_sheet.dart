import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../db/model/batch_model.dart';
import '../../db/model/project.dart';
import '../../network/viewmodel/tube_viewmodel.dart';
import '../../utils/dimens.dart';
import '../../utils/extensions.dart';
import '../../utils/strings.dart';
import '../../utils/validators.dart';
import '../button_primary.dart';
import '../custom_text_field.dart';
import '../heading_text_widget.dart';
import '../input_heading_widget.dart';

class GenerateSubmissionReportBottomSheet extends StatefulWidget {
  const GenerateSubmissionReportBottomSheet({
    super.key,
    required this.project,
    required this.batch,
  });

  final Project project;
  final Batch batch;

  @override
  State<GenerateSubmissionReportBottomSheet> createState() => _GenerateSubmissionReportBottomSheetState();
}

class _GenerateSubmissionReportBottomSheetState extends State<GenerateSubmissionReportBottomSheet> {
  final _emailInputController = TextEditingController();

  Future<void> _generateSubmissionSheet(TubeViewmodel viewmodel, BuildContext context) async {
    final emailsInput = _emailInputController.text;

    if (emailsInput.isNotEmpty) {
      List<String> emails = emailsInput.split(',');
      emails = emails.map((email) => email.trim()).toList();
      printLog("All Emails ${emails.toString()}");
      var invalidEmails = emails.where((email) => !Validators.isValidEmail(email)).toList();
      if (invalidEmails.isNotEmpty) {
        printLog("Invalid Emails : ${invalidEmails.toString()}");
        showToast('${StringConsts.invalidEmail} : $invalidEmails');
        return;
      }
    }
    await viewmodel.generateSubmissionReport(widget.project, emailsInput, context, widget.batch);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: bottomSheetDecoration(),
      child: Padding(
        padding: EdgeInsets.only(left: 25, right: 25, top: 11, bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Wrap(
          children: [
            Consumer<TubeViewmodel>(
              builder: (context, viewmodel, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Image.asset("assets/images/line_icon.png"),
                    ),
                    spacing(height: 12),
                    HeadingTextWidget(text: StringConsts.generateSubmissionSheet),
                    spacing(height: 12),
                    InputHeadingWidget(text: StringConsts.additionalEmailsOptional),
                    spacing(height: 5),
                    CustomTextField(
                      inputType: TextInputType.emailAddress,
                      textEditingController: _emailInputController,
                      hint: StringConsts.multipleEmailsHint,
                    ),
                    spacing(height: dimen16),
                    viewmodel.loading
                        ? const Center(child: CircularProgressIndicator())
                        : InkWell(
                            child: ButtonPrimary(buttonTitle: StringConsts.submit),
                            onTap: () async {
                              await _generateSubmissionSheet(viewmodel, context);
                            }),
                    spacing(height: dimen20),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
