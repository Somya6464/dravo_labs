import 'package:flutter/material.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/utils/dimens.dart';
import 'package:provider/provider.dart';

import '../../network/viewmodel/select_location_viewmodel.dart';
import '../../utils/extensions.dart';
import '../../utils/strings.dart';
import '../heading_text_widget.dart';
import '../main_list_item.dart';
import 'unreadable_tube_sheet.dart';

class SelectLocationWidget extends StatelessWidget {
  final Project project;
  const SelectLocationWidget({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => SelectLocationViewModel())],
      child: SelectLocationBottomSheet(project: project),
    );
  }
}

class SelectLocationBottomSheet extends StatefulWidget {
  final Project project;
  const SelectLocationBottomSheet({super.key, required this.project});

  @override
  State<SelectLocationBottomSheet> createState() => _SelectLocationBottomSheetState();
}

class _SelectLocationBottomSheetState extends State<SelectLocationBottomSheet> {
  final List<String> location = ['Wales Street', 'Long Street', 'Short Road'];

  @override
  void initState() {
    context.read<SelectLocationViewModel>().getSelectLocations(widget.project.projectId!, context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
          HeadingTextWidget(text: StringConsts.selectLocation),
          spacing(height: dimen22),
          Consumer<SelectLocationViewModel>(
            builder: (context, viewModel, child) {
              if (viewModel.isLoading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              if (viewModel.locations.isEmpty) {
                return Center(
                  child: Text(
                    StringConsts.noLocationAvailable,
                    textAlign: TextAlign.center,
                  ),
                );
              }
              return ListView.separated(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: viewModel.locations.length,
                separatorBuilder: (context, index) => spacing(height: dimen12),
                itemBuilder: (context, index) {
                  final location = viewModel.locations[index];
                  return InkWell(
                    child: MainListItem(title: location.locationName,canShowSyncIcon: false,),
                    onTap: () {
                      Navigator.of(context).pop();
                      showModalBottomSheet(
                          isScrollControlled: true,
                          context: context,
                          builder: (context) {
                            return UnreadableTubeSheet(
                              project: widget.project,
                              tubes: viewModel.locations[index].tubes,
                              locationName: viewModel.locations[index].locationName,
                            );
                          });
                    },
                  );
                },
              );
            },
          ),
          spacing(height: dimen42),
        ],
      ),
    );
  }
}
