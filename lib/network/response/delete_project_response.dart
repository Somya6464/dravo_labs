import 'dart:convert';

DeleteProjectResponse addBatchResponseFromJson(String str) =>
    DeleteProjectResponse.fromJson(json.decode(str));

String addBatchResponseToJson(DeleteProjectResponse data) =>
    json.encode(data.toJson());

class DeleteProjectResponse {
  DeleteProjectResponse({
    required this.message,
    required this.status,
  });

  String message;
  int status;

  factory DeleteProjectResponse.fromJson(Map<dynamic, dynamic> json) =>
      DeleteProjectResponse(
        message: json["message"],
        status: json["status"],
      );

  Map<dynamic, dynamic> toJson() => {
        "message": message,
        "status": status,
      };
}
