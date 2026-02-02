import 'dart:convert';

DeleteTubeResponse addBatchResponseFromJson(String str) =>
    DeleteTubeResponse.fromJson(json.decode(str));

String addBatchResponseToJson(DeleteTubeResponse data) =>
    json.encode(data.toJson());

class DeleteTubeResponse {
  DeleteTubeResponse({
    required this.message,
    required this.status,
  });

  String message;
  int status;

  factory DeleteTubeResponse.fromJson(Map<dynamic, dynamic> json) =>
      DeleteTubeResponse(
        message: json["message"],
        status: json["status"],
      );

  Map<dynamic, dynamic> toJson() => {
        "message": message,
        "status": status,
      };
}
