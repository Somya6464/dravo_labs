
import 'dart:convert';

AddBatchResponse addBatchResponseFromJson(String str) => AddBatchResponse.fromJson(json.decode(str));

String addBatchResponseToJson(AddBatchResponse data) => json.encode(data.toJson());

class AddBatchResponse {
    AddBatchResponse({
        required this.data,
        required this.message,
        required this.status,
    });

    Data data;
    String message;
    int status;

    factory AddBatchResponse.fromJson(Map<dynamic, dynamic> json) => AddBatchResponse(
        data: Data.fromJson(json["data"]),
        message: json["message"],
        status: json["status"],
    );

    Map<dynamic, dynamic> toJson() => {
        "data": data.toJson(),
        "message": message,
        "status": status,
    };
}

class Data {
    Data({
        required this.batchId,
    });

    int batchId;

    factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        batchId: json["batchId"],
    );

    Map<dynamic, dynamic> toJson() => {
        "batchId": batchId,
    };
}
