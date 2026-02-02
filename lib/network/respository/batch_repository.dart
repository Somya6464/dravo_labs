import 'package:gradko_app/network/remote/api_service.dart';
import 'package:gradko_app/network/response/add_batch_response.dart';
import 'package:gradko_app/network/response/get_batches_response.dart';

import '../response/delete_batch_response.dart';
import '../response/update_batch_response.dart';

/// Base respository for batch data we will add update and delete batch here as well

class BatchRepository {
  final _apiService = ApiService();

  Future<GetBatchesResponse> getBatches(Map<String, dynamic> bodyMap) async {
    final response = _apiService.getBatches(bodyMap);
    return response;
  }

  Future<AddBatchResponse> addBatch(Map<String, dynamic> bodyMap) async {
    final response = _apiService.addBatch(bodyMap);
    return response;
  }

  Future<UpdateBatchResponse> updateBatch(Map<String, dynamic> bodyMap) async {
    final response = _apiService.updateBatch(bodyMap);
    return response;
  }

  Future<DeleteBatchResponse> deleteBatch(Map<String, dynamic> bodyMap) async {
    final response = _apiService.deleteBatch(bodyMap);
    return response;
  }
}
