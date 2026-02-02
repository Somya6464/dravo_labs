import 'dart:convert';

import 'package:gradko_app/db/model/project.dart';

GetProjectsResponse getProjectsResponseFromJson(String str) => GetProjectsResponse.fromJson(json.decode(str));

String getProjectsResponseToJson(GetProjectsResponse data) => json.encode(data.toJson());

class GetProjectsResponse {
    GetProjectsResponse({
        required this.data,
        required this.message,
        required this.status,
    });

    List<Project> data;
    String message;
    int status;

    factory GetProjectsResponse.fromJson(Map<dynamic, dynamic> json) => GetProjectsResponse(
        data: List<Project>.from(json["data"].map((x) => Project.fromJson(x))),
        message: json["message"],
        status: json["status"],
    );

    Map<dynamic, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "message": message,
        "status": status,
    };
}
