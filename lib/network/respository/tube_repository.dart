import 'package:gradko_app/network/remote/api_service.dart';
import 'package:gradko_app/network/response/add_tube_response.dart';
import 'package:gradko_app/network/response/check_tube_status_response.dart';
import 'package:gradko_app/network/response/get_tubes_response.dart';
import 'package:gradko_app/network/response/report_submission_response.dart';
import 'package:gradko_app/network/response/update_tube_response.dart';

import '../response/delete_tube_response.dart';
import '../response/edit_tube_response.dart';

class TubeRepository {
  final _apiService = ApiService();

  Future<AddTubeResponse> addTube(Map<String, dynamic> bodyMap) async {
    final response = await _apiService.addTube(bodyMap);
    return response;
  }

  Future<GetTubesResponse> getTubes(Map<String, dynamic> bodyMap) async {
    final response = await _apiService.getTubes(bodyMap);
    return response;
  }

  Future<UpdateTubeResponse> updateTube(Map<String, dynamic> bodyMap) async {
    final response = await _apiService.updateTube(bodyMap);
    return response;
  }

  Future<EditTubeResponse> editTube(Map<String, dynamic> bodyMap) async {
    final response = await _apiService.editTube(bodyMap);
    return response;
  }

  Future<DeleteTubeResponse> deleteTube(Map<String, dynamic> bodyMap) async {
    final response = await _apiService.deleteTube(bodyMap);
    return response;
  }

  Future<CheckTubeStatusResponse> checkTubeStatus(
      Map<String, dynamic> bodyMap) async {
    final response = await _apiService.checkTubeStatus(bodyMap);
    return response;
  }

  Future<ReportSubmissionResponse> generateSubmissionReport(Map<String,dynamic> bodyMap) async {
    final response = await _apiService.generateSubmissionReport(bodyMap);
    return response;
  }
  Future<ReportSubmissionResponse> shareReport(Map<String,dynamic> bodyMap) async {
    final response = await _apiService.shareReport(bodyMap);
    return response;
  }
}
