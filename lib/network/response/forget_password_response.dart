
import 'dart:convert';

ForgetPasswordResponse forgetPasswordResponseFromJson(String str) => ForgetPasswordResponse.fromJson(json.decode(str));

String forgetPasswordResponseToJson(ForgetPasswordResponse data) => json.encode(data.toJson());

class ForgetPasswordResponse {
    ForgetPasswordResponse({
        required this.message,
        required this.status,
    });

    String message;
    int status;

    factory ForgetPasswordResponse.fromJson(Map<dynamic, dynamic> json) => ForgetPasswordResponse(
        message: json["message"],
        status: json["status"],
    );

    Map<dynamic, dynamic> toJson() => {
        "message": message,
        "status": status,
    };
}
