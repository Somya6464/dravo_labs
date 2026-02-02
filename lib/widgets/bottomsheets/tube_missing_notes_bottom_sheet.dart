import 'package:flutter/material.dart';
import 'package:gradko_app/db/model/tube_model.dart';
import 'package:gradko_app/network/viewmodel/tube_viewmodel.dart';
import 'package:gradko_app/utils/Constants.dart';
import 'package:provider/provider.dart';
import '../../utils/dimens.dart';
import '../../utils/extensions.dart';
import '../../utils/strings.dart';
import '../button_primary.dart';
import '../custom_text_field.dart';
import '../heading_text_widget.dart';
import '../input_heading_widget.dart';

class TubeMissingNotesBottomSheet extends StatefulWidget {
  const TubeMissingNotesBottomSheet({super.key, required this.tube});

  final TubeModel tube;

  @override
  State<TubeMissingNotesBottomSheet> createState() =>
      _TubeMissingNotesBottomSheetState();
}

class _TubeMissingNotesBottomSheetState
    extends State<TubeMissingNotesBottomSheet> {
  final _missingNotesFormKey = GlobalKey<FormState>();

  String _missingNotes = '';

  Future<void> _updateTube(TubeViewmodel viewmodel) async {
    final tube = widget.tube;
    tube.missingNotes = _missingNotes;
    tube.tubeStatus = TubeStatus.missing;
    await viewmodel.updateTube(tube, context);
  }

  @override
  Widget build(BuildContext context) {
    final tubeViewModel = Provider.of<TubeViewmodel>(context);
    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child:Wrap(
        children: [
          Container(
            decoration: bottomSheetDecoration(),
            child: Padding(
              padding: const EdgeInsets.only(
                  left: 25, right: 25, top: 11, bottom: 30),
              child: Form(
                key: _missingNotesFormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Image.asset("assets/images/line_icon.png"),
                    ),
                    spacing(height: 12),
                    HeadingTextWidget(
                        text: StringConsts.addTubeMissingNotes),
                    spacing(height: 12),
                    InputHeadingWidget(text: StringConsts.notes),
                    spacing(height: 5),
                    CustomTextField(
                      maxLines: 5,
                      maxLength: Constants.notesTextLength,
                      hint: StringConsts.writeYourNotesHere,
                      onSaved: (value) => {_missingNotes = value ?? ''},
                    ),
                    spacing(height: dimen25),
                    tubeViewModel.loading
                        ? const Align(
                        alignment: Alignment.center,
                        child: CircularProgressIndicator())
                        : InkWell(
                      child: ButtonPrimary(
                          buttonTitle: StringConsts.submit),
                      onTap: () async {
                        if (_missingNotesFormKey.currentState!
                            .validate()) {
                          _missingNotesFormKey.currentState!.save();
                          await _updateTube(tubeViewModel);
                          Navigator.of(context).pop();
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      )
    );
  }
}
