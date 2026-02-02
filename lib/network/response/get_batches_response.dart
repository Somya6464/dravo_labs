import 'dart:convert';

import 'package:gradko_app/db/model/batch_model.dart';

GetBatchesResponse getBatchesResponseFromJson(String str) => GetBatchesResponse.fromJson(json.decode(str));

String getBatchesResponseToJson(GetBatchesResponse data) => json.encode(data.toJson());

class GetBatchesResponse {
    GetBatchesResponse({
        required this.data,
        required this.message,
        required this.status,
    });

    List<Batch> data;
    String message;
    int status;

    factory GetBatchesResponse.fromJson(Map<dynamic, dynamic> json) => GetBatchesResponse(
        data: List<Batch>.from(json["data"].map((x) => Batch.fromJson(x))),
        message: json["message"],
        status: json["status"],
    );

    Map<dynamic, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "message": message,
        "status": status,
    };
}
