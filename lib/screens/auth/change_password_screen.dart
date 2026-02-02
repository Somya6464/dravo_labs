import 'package:flutter/material.dart';
import 'package:gradko_app/network/viewmodel/auth_viewmodel.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:gradko_app/utils/dimens.dart';
import 'package:gradko_app/utils/extensions.dart';
import 'package:gradko_app/utils/image_assets.dart';
import 'package:gradko_app/utils/strings.dart';
import 'package:gradko_app/widgets/button_primary.dart';
import 'package:gradko_app/widgets/custom_appbar.dart';
import 'package:provider/provider.dart';

import '../../utils/validators.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/input_heading_widget.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final _formKey = GlobalKey<FormState>();

  bool _isPasswordObscured = true;
  bool _isNewPasswordObscured = true;
  bool _isConfirmPasswordObscured = true;

  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  Future<void> _validateOrSubmitPassword(
      BuildContext context, AuthViewmodel viewmodel) async {
    final oldPassword = _currentPasswordController.text;
    final newPassword = _newPasswordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (newPassword == confirmPassword) {
      await viewmodel.changePassword(
          oldPassword, newPassword, confirmPassword, context);
    } else {
      if (context.mounted) {
        showSnackBar(context, StringConsts.confirmPasswordNewPasswordNotSame);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: CustomAppBar(
          appbarColor: primaryColor, appBarTitle: StringConsts.changePassword),
      body: Container(
        decoration: bottomSheetDecoration(),
        height: double.maxFinite,
        width: double.maxFinite,
        child: Padding(
          padding: const EdgeInsets.symmetric(
              vertical: dimen27, horizontal: dimen30),
          child: Form(
            key: _formKey,
            child: Consumer<AuthViewmodel>(
              builder: (context, viewmodel, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InputHeadingWidget(text: StringConsts.currentPassword),
                    spacing(height: dimen5),
                    CustomTextField(
                      textEditingController: _currentPasswordController,
                      validator: (value) => Validators.passwordValidator(value),
                      obscureText: _isPasswordObscured,
                      hint: StringConsts.password,
                      inputType: TextInputType.text,
                      prefixIcon: Image.asset(
                        ImageAssets.passwordIcon,
                        height: 22,
                        width: 22,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(_isPasswordObscured
                            ? Icons.visibility_off
                            : Icons.visibility),
                        onPressed: () {
                          setState(() {
                            _isPasswordObscured = !_isPasswordObscured;
                          });
                        },
                      ),
                      padding: null,
                    ),
                    spacing(height: dimen12),
                    InputHeadingWidget(text: StringConsts.newPassword),
                    spacing(height: dimen5),
                    CustomTextField(
                      textEditingController: _newPasswordController,
                      validator: (value) =>
                          Validators.newPasswordValidator(value),
                      obscureText: _isNewPasswordObscured,
                      hint: StringConsts.password,
                      inputType: TextInputType.text,
                      prefixIcon: Image.asset(
                        ImageAssets.passwordIcon,
                        height: 22,
                        width: 22,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(_isNewPasswordObscured
                            ? Icons.visibility_off
                            : Icons.visibility),
                        onPressed: () {
                          setState(() {
                            _isNewPasswordObscured = !_isNewPasswordObscured;
                          });
                        },
                      ),
                      padding: null,
                    ),
                    spacing(height: dimen12),
                    InputHeadingWidget(text: StringConsts.confirmPassword),
                    spacing(height: dimen5),
                    CustomTextField(
                      textEditingController: _confirmPasswordController,
                      validator: (value) =>
                          Validators.confirmPasswordValidator(value),
                      obscureText: _isConfirmPasswordObscured,
                      hint: StringConsts.password,
                      inputType: TextInputType.text,
                      prefixIcon: Image.asset(
                        ImageAssets.passwordIcon,
                        height: 22,
                        width: 22,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(_isConfirmPasswordObscured
                            ? Icons.visibility_off
                            : Icons.visibility),
                        onPressed: () {
                          setState(() {
                            _isConfirmPasswordObscured =
                                !_isConfirmPasswordObscured;
                          });
                        },
                      ),
                      padding: null,
                    ),
                    spacing(height: dimen30),
                    viewmodel.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : InkWell(
                            onTap: () async {
                              if (_formKey.currentState!.validate()) {
                                await _validateOrSubmitPassword(context,viewmodel);
                              }
                            },
                            child:
                                ButtonPrimary(buttonTitle: StringConsts.submit))
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
