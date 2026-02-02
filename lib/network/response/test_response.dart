
import 'dart:convert';

TestResponse testResponseFromJson(String str) => TestResponse.fromJson(json.decode(str));

String testResponseToJson(TestResponse data) => json.encode(data.toJson());

class TestResponse {
    TestResponse({
        required this.message,
        required this.status,
    });

    String message;
    int status;

    factory TestResponse.fromJson(Map<dynamic, dynamic> json) => TestResponse(
        message: json["message"],
        status: json["status"],
    );

    Map<dynamic, dynamic> toJson() => {
        "message": message,
        "status": status,
    };
}
