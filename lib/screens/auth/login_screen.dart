import 'package:flutter/material.dart';
import 'package:gradko_app/network/viewmodel/auth_viewmodel.dart';
import 'package:gradko_app/screens/auth/forgot_password_screen.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:gradko_app/utils/strings.dart';
import 'package:gradko_app/utils/validators.dart';
import 'package:gradko_app/widgets/button_primary.dart';
import 'package:gradko_app/widgets/custom_text_field.dart';
import 'package:gradko_app/widgets/input_heading_widget.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  bool _isPasswordObscured = true;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 30),
        child: SingleChildScrollView(
          child: Form(
              key: _formKey,
              child:
                  Consumer<AuthViewmodel>(builder: (context, viewmodel, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 63),
                    Align(
                        alignment: Alignment.center,
                        child: SizedBox(
                            width: MediaQuery.of(context).size.width * 0.6,
                            child:SizedBox(),
                                /* Image.asset("assets/images/gradko_logo.png") */)),
                    const SizedBox(height: 59),
                    const Text(
                      "Login",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 22,
                          fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 18),
                    InputHeadingWidget(text: StringConsts.email),
                    const SizedBox(height: 5),
                    CustomTextField(
                      textEditingController: _emailController,
                      validator: Validators.emailValidator,
                      hint: "Email",
                      inputType: TextInputType.emailAddress,
                      prefixIcon: Image.asset("assets/images/email_icon.png"),
                      suffixIcon: null,
                      padding: null,
                    ),
                    const SizedBox(height: 12),
                    InputHeadingWidget(text: StringConsts.password),
                    const SizedBox(height: 4),
                    CustomTextField(
                      textEditingController: _passwordController,
                      validator: (value) => Validators.passwordValidator(value),
                      obscureText: _isPasswordObscured,
                      hint: "Password",
                      inputType: TextInputType.text,
                      prefixIcon: Image.asset(
                        "assets/images/password_icon.png",
                        height: 22,
                        width: 22,
                      ),
                      suffixIcon: IconButton(icon: Icon(
                        _isPasswordObscured ? Icons.visibility_off : Icons.visibility
                      ),onPressed: (){
                        setState(() {
                          _isPasswordObscured = !_isPasswordObscured;
                        });
                      },),
                      padding: null,
                    ),
                    const SizedBox(height: 18),
                    InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const ForgotPasswordScreen()));
                        },
                        child: Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              StringConsts.forgotPassword,
                              style: TextStyle(
                                  color: textColor,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500),
                            ))),
                    const SizedBox(height: 17),
                    viewmodel.isLoading
                        ? Align(
                            alignment: Alignment.center,
                            child: CircularProgressIndicator(
                              color: primaryColor,
                            ))
                        : InkWell(
                            child: ButtonPrimary(buttonTitle: StringConsts.login),
                            onTap: () {
                              if (_formKey.currentState!.validate()) {
                                _formKey.currentState!.save();
                                viewmodel.login(_emailController.text,
                                    _passwordController.text, context);
                              }
                            },
                          ),
                    const SizedBox(height: 51)
                  ],
                );
              })),
        ),
      )),
    );
  }
}
