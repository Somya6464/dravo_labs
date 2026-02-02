import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../db/model/project.dart';
import '../../network/response/select_location_response.dart';
import '../../network/viewmodel/select_location_viewmodel.dart';
import '../../utils/dimens.dart';
import '../../utils/extensions.dart';
import '../../utils/strings.dart';
import '../heading_text_widget.dart';
import '../tube/time_on_item_widget.dart';

class UnreadableTubeSheet extends StatelessWidget {
  final Project project;
  final List<Tube> tubes;
  final String locationName;
  const UnreadableTubeSheet({super.key, required this.project, required this.tubes, required this.locationName});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => SelectLocationViewModel())],
      child: Container(
        padding: EdgeInsets.only(left: 20, right: 20, top: 11, bottom: MediaQuery.of(context).viewInsets.bottom),
        decoration: bottomSheetDecoration(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.center,
              child: Image.asset("assets/images/line_icon.png"),
            ),
            spacing(height: dimen12),
            HeadingTextWidget(text: StringConsts.tubes),
            spacing(height: dimen22),
            ListView.separated(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: tubes.length,
              separatorBuilder: (context, index) => spacing(height: dimen12),
              itemBuilder: (context, index) {
                final tubeModel = tubes[index].toTubeModel(locationName: locationName);
                return TimeOnItemWidget(
                  project: project,
                  tube: tubeModel,
                  wasTubeMissing: true,
                );
              },
            ),
            spacing(height: dimen42),
          ],
        ),
      ),
    );
  }
}
