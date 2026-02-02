import 'package:flutter/material.dart';
import 'package:gradko_app/network/remote/api_constants.dart';
import 'package:gradko_app/network/viewmodel/sync_viewmodel.dart';
import 'package:gradko_app/screens/auth/change_password_screen.dart';
import 'package:gradko_app/screens/auth/login_screen.dart';
import 'package:gradko_app/utils/font_family.dart';
import 'package:gradko_app/utils/image_assets.dart';
import 'package:gradko_app/utils/navigation_helper.dart';
import 'package:gradko_app/utils/shared_pref_helper.dart';
import 'package:gradko_app/widgets/heading_text_widget.dart';
import 'package:gradko_app/widgets/loader_widget.dart';
import 'package:gradko_app/widgets/text_widget.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/custom_colors.dart';
import '../utils/dimens.dart';
import '../utils/extensions.dart';
import '../utils/strings.dart';
import '../widgets/custom_appbar.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _username = '';
  String _userEmail = '';
  String appVersion = '';

  Future<void> _loadProfileDetails() async {
    _username = await SharedPrefHelper.getDisplayName() ?? '';
    _userEmail = await SharedPrefHelper.getEmail() ?? '';
  }

  Future<void> _loadAppVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      appVersion = packageInfo.version;
    });
  }

  Future<void> _showLogoutDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: Colors.white,
          titlePadding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
          contentPadding: const EdgeInsets.fromLTRB(24, 0, 24, 0),
          actionsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          title: Row(
            children: [
              const Icon(Icons.logout_rounded, color: Colors.red, size: 26),
              const SizedBox(width: 10),
              const Text(
                "Confirm Logout",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // const SizedBox(height: 10),
              /*   const Text(
                "Are you sure you want to logout?",
                style: TextStyle(
                  fontSize: 16,
                  height: 1.4,
                  color: Colors.black87,
                ),
              ), */
              const SizedBox(height: 6),
              const Text(
                StringConsts.unsyncDataWarningLogout,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: Colors.redAccent,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
          actions: [
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.black87,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              ),
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text(
                "Cancel",
                style: TextStyle(fontSize: 16),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              ),
              onPressed: () {
                Navigator.of(dialogContext).pop();
                _logoutUser(context); // Call your method
              },
              child: const Text(
                "Logout",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _logoutUser(BuildContext context) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.clear();

    if (context.mounted) {
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginScreen()), (Route<dynamic> route) => false);
    }
  }

  @override
  void initState() {
    setState(() {
      _loadProfileDetails();
      _loadAppVersion();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: primaryColor,
        appBar: CustomAppBar(
          appbarColor: primaryColor,
          appBarTitle: StringConsts.profileSettings,
        ),
        body: Consumer<SyncViewmodel>(
          builder: (context, syncViewmodel, child) {
            return syncViewmodel.isSyncing
                ? LoaderWidget()
                : Container(
                    width: double.maxFinite,
                    height: double.maxFinite,
                    decoration: bottomSheetDecoration(),
                    child: Padding(
                      padding: const EdgeInsets.only(top: dimen27, left: dimen25, right: dimen25),
                      child: Column(
                        children: [
                          HeadingTextWidget(
                            text: _username,
                            textSize: dimen26,
                            fontWeight: FontWeight.bold,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(height: 17, width: 17, child: Image.asset(ImageAssets.emailIcon)),
                              spacing(width: dimen4),
                              TextWidget(
                                text: _userEmail,
                                textSize: dimen13,
                              )
                            ],
                          ),
                          spacing(height: dimen20),
                          Container(
                            width: double.maxFinite,
                            decoration: roundedCornersDecoration(),
                            child: Padding(
                              padding: const EdgeInsets.only(top: dimen16, left: dimen19, right: dimen15, bottom: dimen15),
                              child: Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      NavigationHelper.navigateTo(context, const ChangePassword());
                                    },
                                    child: Row(
                                      children: [
                                        Image.asset(ImageAssets.passwordIcon),
                                        spacing(width: dimen23),
                                        Expanded(child: TextWidget(text: StringConsts.changePassword)),
                                        SizedBox(width: 15, height: 15, child: Image.asset(ImageAssets.arrowRightIcon))
                                      ],
                                    ),
                                  ),
                                  spacing(height: dimen12),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 45),
                                    child: Divider(
                                      height: 1,
                                      color: backgroundColor,
                                    ),
                                  ),
                                  spacing(height: dimen12),
                                  InkWell(
                                    onTap: () async {
                                      // await launchInAppBrowser(ApiConstants.aboutUrl, context);
                                    },
                                    child: Row(
                                      children: [
                                        Image.asset(ImageAssets.infoIcon),
                                        spacing(width: dimen23),
                                        Expanded(child: TextWidget(text: StringConsts.about)),
                                        SizedBox(width: 15, height: 15, child: Image.asset(ImageAssets.arrowRightIcon))
                                      ],
                                    ),
                                  ),
                                  spacing(height: dimen12),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 45),
                                    child: Divider(
                                      height: 1,
                                      color: backgroundColor,
                                    ),
                                  ),
                                  spacing(height: dimen12),
                                  InkWell(
                                    onTap: () {
                                      _showLogoutDialog(context);
                                    },
                                    child: Row(
                                      children: [
                                        Image.asset(ImageAssets.logoutIcon),
                                        spacing(width: dimen23),
                                        Expanded(child: TextWidget(text: StringConsts.logout)),
                                        SizedBox(width: 15, height: 15, child: Image.asset(ImageAssets.arrowRightIcon))
                                      ],
                                    ),
                                  ),
                                  spacing(height: dimen12),
                                  // Padding(
                                  //   padding: const EdgeInsets.only(left: 45),
                                  //   child: Divider(
                                  //     height: 1,
                                  //     color: backgroundColor,
                                  //   ),
                                  // ),
                                ],
                              ),
                            ),
                          ),
                          spacing(height: dimen22),
                          TextWidget(
                            text: StringConsts.version + appVersion,
                            fontColor: Colors.grey,
                            fontWeight: FontWeight.w400,
                          ),
                          const Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () async {
                                  // await launchInAppBrowser(ApiConstants.privacyPolicyUrl, context);
                                },
                                child: Text(
                                  StringConsts.privacyPolicy,
                                  style: const TextStyle(fontFamily: FontFamily.openSans, fontSize: dimen13, color: Colors.black, decoration: TextDecoration.underline),
                                ),
                              ),
                              spacing(width: dimen4),
                              const Text(
                                '|',
                                style: TextStyle(
                                  fontFamily: FontFamily.openSans,
                                  fontSize: dimen13,
                                  color: Colors.black,
                                ),
                              ),
                              spacing(width: dimen4),
                              InkWell(
                                onTap: () async {
                                  // await launchInAppBrowser(ApiConstants.termsAndConditionsUrl, context);
                                },
                                child: Text(
                                  StringConsts.termsCondition,
                                  style: const TextStyle(fontFamily: FontFamily.openSans, fontSize: dimen13, color: Colors.black, decoration: TextDecoration.underline),
                                ),
                              )
                            ],
                          ),
                          spacing(height: dimen70)
                        ],
                      ),
                    ),
                  );
          },
        ));
  }
}
