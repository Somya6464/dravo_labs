import 'dart:convert';

DeleteLocationResponse addBatchResponseFromJson(String str) =>
    DeleteLocationResponse.fromJson(json.decode(str));

String addBatchResponseToJson(DeleteLocationResponse data) =>
    json.encode(data.toJson());

class DeleteLocationResponse {
  DeleteLocationResponse({
    required this.message,
    required this.status,
  });

  String message;
  int status;

  factory DeleteLocationResponse.fromJson(Map<dynamic, dynamic> json) =>
      DeleteLocationResponse(
        message: json["message"],
        status: json["status"],
      );

  Map<dynamic, dynamic> toJson() => {
        "message": message,
        "status": status,
      };
}
