import 'package:gradko_app/network/remote/api_service.dart';
import 'package:gradko_app/network/response/default_response.dart';

class SyncRepository {
  final _apiService = ApiService();

  Future<DefaultResponse> syncData(Map<dynamic, dynamic> bodyMap) async {
    final response = await _apiService.syncOfflineData(bodyMap);
    return response;
  }
}
