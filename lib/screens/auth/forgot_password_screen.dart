import 'package:flutter/material.dart';
import 'package:gradko_app/network/viewmodel/auth_viewmodel.dart';
import 'package:gradko_app/utils/font_family.dart';
import 'package:gradko_app/utils/strings.dart';
import 'package:gradko_app/utils/validators.dart';
import 'package:gradko_app/widgets/custom_appbar.dart';
import 'package:provider/provider.dart';

import '../../utils/custom_colors.dart';
import '../../widgets/button_primary.dart';
import '../../widgets/custom_text_field.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: backgroundColor,
        appBar: const CustomAppBar(
          backIconColor: Colors.black,
        ),
        body: Padding(
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 30),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child:
                  Consumer<AuthViewmodel>(builder: (context, viewmodel, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 22),
                    Align(
                        alignment: Alignment.center,
                        child: SizedBox(
                            width: MediaQuery.of(context).size.width * 0.6,
                            child:SizedBox()
                                /* Image.asset("assets/images/gradko_logo.png") */)),
                    const SizedBox(height: 35),
                    Text(
                      StringConsts.forgotPassword,
                      style:  const TextStyle(
                        fontFamily: FontFamily.openSans,
                          color: Colors.black,
                          fontSize: 22,
                          fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      StringConsts.enterEmailDescription,
                      style: TextStyle(
                          color: textColor,
                          fontFamily: FontFamily.openSans,
                          fontWeight: FontWeight.w500,
                          fontSize: 13),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      "Email",
                      style: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 13),
                    ),
                    const SizedBox(height: 5),
                    CustomTextField(
                        textEditingController: _emailController,
                        validator: (value) => Validators.emailValidator(value),
                        padding: null,
                        hint: "Email",
                        inputType: TextInputType.emailAddress,
                        prefixIcon: Image.asset("assets/images/email_icon.png"),
                        suffixIcon: null),
                    const SizedBox(height: 26),
                    viewmodel.isLoading
                        ? Align(
                            alignment: Alignment.center,
                            child: CircularProgressIndicator(
                              color: primaryColor,
                            ))
                        : InkWell(
                            child: ButtonPrimary(
                              buttonTitle: StringConsts.submit,
                            ),
                            onTap: () {
                              if (_formKey.currentState!.validate()) {
                                _formKey.currentState!.save();
                                viewmodel.sendForgetPasswordLink(
                                    _emailController.text, context);
                              }
                            },
                          ),
                  ],
                );
              }),
            ),
          ),
        ));
  }
}
