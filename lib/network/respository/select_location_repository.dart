import '../remote/api_service.dart';
import '../response/select_location_response.dart';

class SelectLocationRepository {
  final _apiService = ApiService();

  Future<SelectLocationResponse?> getLocationData(Map<String, dynamic> bodyMap) async {
    final locationResponse = await _apiService.getSelectLocationData(bodyMap);
    return locationResponse;
  }
}
