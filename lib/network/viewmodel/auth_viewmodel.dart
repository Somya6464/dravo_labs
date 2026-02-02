// import 'package:appspector/appspector.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gradko_app/network/remote/api_constants.dart';
import 'package:gradko_app/network/respository/auth_repository.dart';
import 'package:gradko_app/screens/dashboard.dart';
import 'package:gradko_app/utils/connection_validator.dart';
import 'package:gradko_app/utils/extensions.dart';
import 'package:gradko_app/utils/navigation_helper.dart';
import 'package:gradko_app/utils/shared_pref_helper.dart';
import 'package:gradko_app/utils/strings.dart';

class AuthViewmodel extends ChangeNotifier {
  final _authRepository = AuthRepository();

  bool _isLoading = false;

  bool get isLoading => _isLoading;
  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  Future<void> login(
      String email, String password, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    if (!isConnected && context.mounted) {
      showSnackBar(context, StringConsts.noInternetMsg);
      return;
    }
    //  Logger.d("Data check in login provider", "the connectivity data is = $isConnected");
    _setLoading(true);
    final response = await _authRepository.loginUser(email, password).timeout(
      const Duration(seconds: 60),
      onTimeout: () {
        _setLoading(false);
        //    Logger.d("Login timeout", "Login request timed out");
        return null;
      },
    );
    if (response != null && response.status == ApiConstants.successCode) {
      SharedPrefHelper.setUserId(int.parse(response.data.id));
      SharedPrefHelper.setLogin(true);
      SharedPrefHelper.setEmail(response.data.userEmail);
      SharedPrefHelper.setDisplayName(response.data.displayName);
      SharedPrefHelper.setToken(response.data.token);
      if (context.mounted) {
        NavigationHelper.navigateWithReplace(context, const Dashboard());
      }
      _errorMessage = null;
    } else {
      if (context.mounted) {
        showSnackBar(context, StringConsts.invalidEmailOrPassword);
      }
      _errorMessage = StringConsts.invalidEmailOrPassword;
    }
    _setLoading(false);
  }

  Future<void> sendForgetPasswordLink(
      String email, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    if (!isConnected && context.mounted) {
      showSnackBar(context, StringConsts.noInternetMsg);
      return;
    }
    _setLoading(true);
    final response = await _authRepository.sendForgetPasswordLink(email);
    if (context.mounted) {
      showSnackBar(context, response?.message);
    }
    _setLoading(false);
  }

  Future<void> changePassword(String currentPassword, String newPassword,
      String confirmPassword, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    if (!isConnected) {
      if (context.mounted) {
        showSnackBar(context, StringConsts.noInternetMsg);
        return;
      }
    } else {
      _setLoading(true);
      final bodyMap = {
        ApiConstants.currentPassword: currentPassword,
        ApiConstants.newPassword: newPassword,
        ApiConstants.confirmPassword: confirmPassword
      };

      try {
        final response = await _authRepository.changePassword(bodyMap);
        if (response.status == ApiConstants.successCode) {
          if (context.mounted) {
            showSnackBar(context, response.message);
            Navigator.of(context).pop();
          }
        }else{
          if(context.mounted){
            showSnackBar(context, response.message);
          }
        }
      } catch (e) {
        if (context.mounted) {
          showSnackBar(context, e.toString());
        }
      } finally {
        _setLoading(false);
      }
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
