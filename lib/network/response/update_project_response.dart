
import 'dart:convert';

UpdateProjectResponse addBatchResponseFromJson(String str) => UpdateProjectResponse.fromJson(json.decode(str));

String addBatchResponseToJson(UpdateProjectResponse data) => json.encode(data.toJson());

class UpdateProjectResponse {
    UpdateProjectResponse({
        required this.data,
        required this.message,
        required this.status,
    });

    Data data;
    String message;
    int status;

    factory UpdateProjectResponse.fromJson(Map<dynamic, dynamic> json) => UpdateProjectResponse(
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
        required this.projectId,
    });

    int projectId;

    factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        projectId: json["batchId"],
    );

    Map<dynamic, dynamic> toJson() => {
        "batchId": projectId,
    };
}
