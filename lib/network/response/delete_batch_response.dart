import 'dart:convert';

DeleteBatchResponse addBatchResponseFromJson(String str) =>
    DeleteBatchResponse.fromJson(json.decode(str));

String addBatchResponseToJson(DeleteBatchResponse data) =>
    json.encode(data.toJson());

class DeleteBatchResponse {
  DeleteBatchResponse({
    required this.message,
    required this.status,
  });

  String message;
  int status;

  factory DeleteBatchResponse.fromJson(Map<dynamic, dynamic> json) =>
      DeleteBatchResponse(
        message: json["message"],
        status: json["status"],
      );

  Map<dynamic, dynamic> toJson() => {
        "message": message,
        "status": status,
      };
}
