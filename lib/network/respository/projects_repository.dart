import 'package:gradko_app/network/remote/api_service.dart';
import 'package:gradko_app/network/response/dashboard_response.dart';
import 'package:gradko_app/network/response/get_projects_response.dart';

import '../response/add_project_response.dart';
import '../response/delete_project_response.dart';
import '../response/update_project_response.dart';

class ProjectsRepository {
  final _apiService = ApiService();

  Future<DashboardResponse> getProjectsDetails() async {
    final response = await _apiService.getProjectDetails();
    return response;
  }

  Future<GetProjectsResponse> getProjects() async {
    final response = await _apiService.getProjects();
    return response;
  }

  Future<AddProjectResponse> addProject(Map<String, dynamic> bodyMap) async {
    final response = await _apiService.addProject(bodyMap);
    return response;
  }

  Future<UpdateProjectResponse> editProject(
      Map<String, dynamic> bodyMap) async {
    final response = await _apiService.editProject(bodyMap);
    return response;
  }

  Future<DeleteProjectResponse> deleteProject(
      Map<String, dynamic> bodyMap) async {
    final response = await _apiService.deleteProject(bodyMap);
    return response;
  }
}
