import 'dart:convert';

DefaultResponse defaultResponseFromJson(String str) => DefaultResponse.fromJson(json.decode(str));

String defaultResponseToJson(DefaultResponse data) => json.encode(data.toJson());

class DefaultResponse {
    DefaultResponse({
        required this.message,
        required this.status,
    });

    String message;
    int status;

    factory DefaultResponse.fromJson(Map<dynamic, dynamic> json) => DefaultResponse(
        message: json["message"],
        status: json["status"],
    );

    Map<dynamic, dynamic> toJson() => {
        "message": message,
        "status": status,
    };
}
