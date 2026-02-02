import 'package:gradko_app/network/remote/api_service.dart';
import 'package:gradko_app/network/response/default_response.dart';
import 'package:gradko_app/network/response/forget_password_response.dart';
import 'package:gradko_app/network/response/login_response.dart';

class AuthRepository {
  final _apiService = ApiService();

  Future<LoginResponse?> loginUser(String email, String password) async {
    final loginResponse = await _apiService.login(email, password);
    return loginResponse;
  }

  Future<ForgetPasswordResponse?> sendForgetPasswordLink(String email) async {
    final response = await _apiService.sendForgetPasswordLink(email);
    return response;
  }

  Future<DefaultResponse> changePassword(Map<String,dynamic> bodyMap) async {
    final response = await _apiService.changePassword(bodyMap);
    return response;
  }
}
