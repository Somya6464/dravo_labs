import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:gradko_app/utils/dimens.dart';
import 'package:gradko_app/utils/strings.dart';
import 'package:gradko_app/widgets/custom_appbar.dart';
import 'package:gradko_app/widgets/button_primary.dart';
import 'package:gradko_app/widgets/custom_text_field.dart';
import 'package:gradko_app/widgets/input_heading_widget.dart';

import '../../utils/extensions.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      backgroundColor: backgroundColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              spacing(),
              InputHeadingWidget(text: StringConsts.contactName),
              spacing(),
              CustomTextField(hint: StringConsts.contactName),
              spacing(height: 12),
              InputHeadingWidget(text: StringConsts.emailForReports),
              spacing(),
              CustomTextField(hint: StringConsts.email),
              spacing(height: 12),
              InputHeadingWidget(text: StringConsts.emailForQueries),
              spacing(),
              CustomTextField(hint: StringConsts.email),
              spacing(height: 12),
              InputHeadingWidget(text: StringConsts.customerName),
              spacing(),
              CustomTextField(hint: StringConsts.customerName),
              spacing(height: 12),
              InputHeadingWidget(text: StringConsts.sorNumber),
              spacing(),
              CustomTextField(hint: StringConsts.sorNumber),
              spacing(height: 12),
              InputHeadingWidget(text: StringConsts.jobReference),
              spacing(),
              CustomTextField(hint: StringConsts.jobReference),
              spacing(height: 12),
              InputHeadingWidget(text: StringConsts.password),
              spacing(),
              CustomTextField(
                hint: StringConsts.password,
              ),
              spacing(height: 12),
              InputHeadingWidget(text: StringConsts.confirmPassword),
              spacing(),
              CustomTextField(hint: StringConsts.confirmPassword),
              spacing(height: 12),
              Row(
                children: [
                  Transform.scale(
                    scale: 1.5,
                    child: Checkbox(
                      value: isChecked,
                      onChanged: (bool? value) {
                        setState(() {
                          isChecked = value ?? false;
                        });
                      },
                    ),
                  ),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'By signing up, I agree to gradko',
                            style: TextStyle(color: textColor, fontSize: 13, fontWeight: FontWeight.w500),
                          ),
                          TextSpan(
                            text: ' Terms of service ',
                            style: TextStyle(color: secondaryColor),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                // Handle Terms & Conditions click
                                debugPrint(" Terms & Conditions clicked ");
                              },
                          ),
                          TextSpan(
                            text: ' & ',
                            style: TextStyle(color: textColor, fontSize: 13, fontWeight: FontWeight.w500),
                          ),
                          TextSpan(
                              text: ' Privacy Policy ',
                              style: TextStyle(color: secondaryColor, fontSize: 13, fontWeight: FontWeight.w500),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  debugPrint("Privacy Policy clicked");
                                }),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              spacing(height: 26),
              InkWell(
                child: ButtonPrimary(buttonTitle: StringConsts.submit),
                onTap: () {},
              )
            ],
          ),
        ),
      ),
    );
  }
}
