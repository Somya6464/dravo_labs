import 'package:flutter/material.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/network/viewmodel/tube_viewmodel.dart';
import 'package:provider/provider.dart';

import '../../db/model/batch_model.dart';
import '../../utils/dimens.dart';
import '../../utils/extensions.dart';
import '../../utils/strings.dart';
import '../../utils/validators.dart';
import '../button_primary.dart';
import '../custom_text_field.dart';
import '../heading_text_widget.dart';
import '../input_heading_widget.dart';

class ShareWithAnotherUserBottomSheet extends StatefulWidget {
  const ShareWithAnotherUserBottomSheet({ 
    super.key,
    required this.project,
    required this.batch,
  });

  final Project project;
  final Batch batch;

  @override
  State<ShareWithAnotherUserBottomSheet> createState() => _ShareWithAnotherUserBottomSheetState();
}

class _ShareWithAnotherUserBottomSheetState extends State<ShareWithAnotherUserBottomSheet> {
  String _email = '';
  final _formKey = GlobalKey<FormState>();

  Future<void> _shareReportWithAnotherUser(TubeViewmodel viewmodel, BuildContext context) async {
    await viewmodel.shareReport(widget.project, _email, context, widget.batch);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: bottomSheetDecoration(),
      child: Padding(
        padding: EdgeInsets.only(left: 25, right: 25, top: 11, bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Wrap(
          children: [
            Form(
              key: _formKey,
              child: Consumer<TubeViewmodel>(
                builder: (context, viewmodel, child) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Image.asset("assets/images/line_icon.png"),
                      ),
                      spacing(height: 12),
                      HeadingTextWidget(text: StringConsts.shareWithAnotherUser),
                      spacing(height: 12),
                      InputHeadingWidget(text: StringConsts.email),
                      spacing(height: 5),
                      CustomTextField(
                        inputType: TextInputType.emailAddress,
                        hint: StringConsts.emailHint,
                        validator: (value) => Validators.emailValidator(value),
                        onSaved: (value) => {_email = value!},
                      ),
                      spacing(height: dimen16),
                      viewmodel.loading
                          ? const Center(child: CircularProgressIndicator())
                          : InkWell(
                              child: ButtonPrimary(buttonTitle: StringConsts.submit),
                              onTap: () async {
                                if (_formKey.currentState!.validate()) {
                                  _formKey.currentState!.save();
                                  await _shareReportWithAnotherUser(viewmodel, context);
                                }
                              }),
                      spacing(height: dimen20),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
