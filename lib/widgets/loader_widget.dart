import 'package:flutter/material.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:gradko_app/utils/extensions.dart';
import 'package:gradko_app/utils/strings.dart';
import 'package:gradko_app/widgets/heading_text_widget.dart';

class LoaderWidget extends StatefulWidget {
  const LoaderWidget({super.key});

  @override
  State<LoaderWidget> createState() => _LoaderWidgetState();
}

class _LoaderWidgetState extends State<LoaderWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      height: double.maxFinite,
      color: primaryColor,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(color: Colors.white,),
            spacing(height: 30),
            HeadingTextWidget(
              text: StringConsts.pleaseWaitSyncIsInProgress,
              textColor: Colors.white,
              fontWeight: FontWeight.bold
            )
          ],
        ),
      ),
    );
  }
}
