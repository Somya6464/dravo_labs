import 'package:gradko_app/network/remote/api_service.dart';
import 'package:gradko_app/network/response/add_location_response.dart';
import 'package:gradko_app/network/response/get_locations_response.dart';

import '../response/delete_location_response.dart';
import '../response/update_location_response.dart';

class LocationRepository {
  final _apiService = ApiService();

  Future<AddLocationResponse> addLocation(Map<String, dynamic> bodyMap) async {
    final response = await _apiService.addLocation(bodyMap);
    return response;
  }

  Future<GetLocationsResponse> getLocations(
      Map<String, dynamic> bodyMap) async {
    final response = await _apiService.getLocations(bodyMap);
    return response;
  }

  Future<UpdateLocationResponse> updateLocation(
      Map<String, dynamic> bodyMap) async {
    final response = await _apiService.updateLocation(bodyMap);
    return response;
  }

  Future<DeleteLocationResponse> deleteLocation(
      Map<String, dynamic> bodyMap) async {
    final response = await _apiService.deleteLocation(bodyMap);
    return response;
  }
}
