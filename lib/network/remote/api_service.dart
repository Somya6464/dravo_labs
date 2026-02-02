import 'dart:convert';

//import 'package:appspector/appspector.dart';
import 'package:gradko_app/network/remote/api_constants.dart';
import 'package:gradko_app/network/response/add_batch_response.dart';
import 'package:gradko_app/network/response/add_location_response.dart';
import 'package:gradko_app/network/response/add_project_response.dart';
import 'package:gradko_app/network/response/add_tube_response.dart';
import 'package:gradko_app/network/response/check_tube_status_response.dart';
import 'package:gradko_app/network/response/dashboard_response.dart';
import 'package:gradko_app/network/response/default_response.dart';
import 'package:gradko_app/network/response/forget_password_response.dart';
import 'package:gradko_app/network/response/get_batches_response.dart';
import 'package:gradko_app/network/response/get_locations_response.dart';
import 'package:gradko_app/network/response/get_projects_response.dart';
import 'package:gradko_app/network/response/get_tubes_response.dart';
import 'package:gradko_app/network/response/login_response.dart';
import 'package:gradko_app/network/response/report_submission_response.dart';
import 'package:gradko_app/network/response/update_tube_response.dart';
import 'package:gradko_app/utils/shared_pref_helper.dart';
import 'package:http/http.dart' as http;

import '../response/delete_batch_response.dart';
import '../response/delete_location_response.dart';
import '../response/delete_project_response.dart';
import '../response/delete_tube_response.dart';
import '../response/edit_tube_response.dart';
import '../response/select_location_response.dart';
import '../response/update_batch_response.dart';
import '../response/update_location_response.dart';
import '../response/update_project_response.dart';

class ApiService {
  final String _baseUrl = ApiConstants.baseUrl;

  final headers = {
    'Authorization': 'Bearer ',
    'Content-Type': 'application/json',
  };

  Future<LoginResponse?> login(String email, String password) async {
    final loginEndPoint = _baseUrl + ApiConstants.loginApi;

    Map<String, dynamic> loginData = {ApiConstants.email: email, ApiConstants.password: password};

    try {
      final response = await http.post(
        Uri.parse(loginEndPoint),
        headers: headers,
        body: jsonEncode(loginData),
      );

      if (response.statusCode == 200) {
        //    Logger.d("Login API Success", 'Response ${response.body}');
        var responseJson = jsonDecode(response.body);
        return LoginResponse.fromJson(responseJson);
      }
    } catch (e) {
      //   Logger.d("Login API Error", 'Error occurred during login $e');
    }
    return null;
  }

  Future<ForgetPasswordResponse?> sendForgetPasswordLink(String email) async {
    final endPoint = _baseUrl + ApiConstants.forgotPasswordApi;
    Map<String, dynamic> requestBody = {ApiConstants.email: email};

    try {
      final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(requestBody));
      //     Logger.d("forgot password", "Forget Password Response : ${response.body}");
      var responseJson = jsonDecode(response.body);
      return ForgetPasswordResponse.fromJson(responseJson);
    } catch (e) {
      //    Logger.d("forgot password error", "Error occurred during forgot password : $e");
    }
    return null;
  }

  Future<DefaultResponse> changePassword(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.changePasswordApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    var responseJson = jsonDecode(response.body);
    return DefaultResponse.fromJson(responseJson);
  }

  Future<GetProjectsResponse> getProjects() async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.getProjectsApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.post(Uri.parse(endPoint), headers: headers);
    var responseJson = jsonDecode(response.body);
    return GetProjectsResponse.fromJson(responseJson);
  }

  Future<AddProjectResponse> addProject(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.addProjectApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    var responseJson = jsonDecode(response.body);
    return AddProjectResponse.fromJson(responseJson);
  }

  Future<UpdateProjectResponse> editProject(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.editProjectApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    var responseJson = jsonDecode(response.body);
    return UpdateProjectResponse.fromJson(responseJson);
  }

  Future<DeleteProjectResponse> deleteProject(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.deleteEntity;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.delete(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    return DeleteProjectResponse.fromJson(responseJson);
  }

  // Base API to Get Batches, returens a json model with the batch list

  Future<GetBatchesResponse> getBatches(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.getBatchesApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    return GetBatchesResponse.fromJson(responseJson);
  }

  Future<AddBatchResponse> addBatch(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.addBatchApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    return AddBatchResponse.fromJson(responseJson);
  }

  Future<UpdateBatchResponse> updateBatch(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.editBatchApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    //   Logger.d("update batch response", "Response Data = $responseJson");
    return UpdateBatchResponse.fromJson(responseJson);
  }

  Future<DeleteBatchResponse> deleteBatch(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.deleteEntity;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.delete(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    //   Logger.d("delete batch", "Response body for delete entity is = $responseJson");
    return DeleteBatchResponse.fromJson(responseJson);
  }

  Future<AddLocationResponse> addLocation(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.addLocationApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    return AddLocationResponse.fromJson(responseJson);
  }

  Future<UpdateLocationResponse> updateLocation(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.updateLocationApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    return UpdateLocationResponse.fromJson(responseJson);
  }

  Future<DeleteLocationResponse> deleteLocation(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.deleteEntity;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.delete(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    return DeleteLocationResponse.fromJson(responseJson);
  }

  Future<GetLocationsResponse> getLocations(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.getLocationsApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    return GetLocationsResponse.fromJson(responseJson);
  }

  Future<AddTubeResponse> addTube(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.addTubeApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    return AddTubeResponse.fromJson(responseJson);
  }

  Future<GetTubesResponse> getTubes(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.getTubesApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    return GetTubesResponse.fromJson(responseJson);
  }

  Future<UpdateTubeResponse> updateTube(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.updateTubeApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    return UpdateTubeResponse.fromJson(responseJson);
  }

  Future<EditTubeResponse> editTube(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.editTubeApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    return EditTubeResponse.fromJson(responseJson);
  }

  Future<DeleteTubeResponse> deleteTube(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.deleteEntity;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
    final response = await http.delete(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    return DeleteTubeResponse.fromJson(responseJson);
  }

  Future<CheckTubeStatusResponse> checkTubeStatus(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.checkTubeStatusApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);

    final data = responseJson['data'];
    if (data == null) {
      return CheckTubeStatusResponse.fromNullDataMap(responseJson);
    } else {
      return CheckTubeStatusResponse.fromJson(responseJson);
    }
  }

  Future<DefaultResponse> syncOfflineData(Map<dynamic, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.syncProjectsApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    //  Logger.d("sync offline", "Body ${jsonEncode(bodyMap)}");
    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    return DefaultResponse.fromJson(responseJson);
  }

  Future<ReportSubmissionResponse> generateSubmissionReport(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.generateSubmissionReportApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    return ReportSubmissionResponse.fromJson(responseJson);
  }

  Future<ReportSubmissionResponse> shareReport(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.shareReportApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    final responseJson = jsonDecode(response.body);
    return ReportSubmissionResponse.fromJson(responseJson);
  }

  Future<DashboardResponse> getProjectDetails() async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.getUserDetailsApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final response = await http.get(Uri.parse(endPoint), headers: headers);
    var responseJson = jsonDecode(response.body);
    return DashboardResponse.fromJson(responseJson);
  }

  Future<SelectLocationResponse> getSelectLocationData(Map<String, dynamic> bodyMap) async {
    final token = await SharedPrefHelper.getToken();
    final endPoint = _baseUrl + ApiConstants.getSelectLocationApi;
    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
    //  Logger.d("get location", "Project ID of barcode missing ${jsonEncode(bodyMap)}");
    final response = await http.post(Uri.parse(endPoint), headers: headers, body: jsonEncode(bodyMap));
    var responseJson = jsonDecode(response.body);
    return SelectLocationResponse.fromJson(responseJson);
  }
}
