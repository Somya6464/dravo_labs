
import 'dart:convert';

AddProjectResponse addProjectResponseFromJson(String str) => AddProjectResponse.fromJson(json.decode(str));

String addProjectResponseToJson(AddProjectResponse data) => json.encode(data.toJson());

class AddProjectResponse {
    AddProjectResponse({
        required this.data,
        required this.message,
        required this.status,
    });

    Data data;
    String message;
    int status;

    factory AddProjectResponse.fromJson(Map<dynamic, dynamic> json) => AddProjectResponse(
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
        projectId: json["projectId"],
    );

    Map<dynamic, dynamic> toJson() => {
        "projectId": projectId,
    };
}
