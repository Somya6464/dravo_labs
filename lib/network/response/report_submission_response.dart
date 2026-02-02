
import 'dart:convert';

ReportSubmissionResponse reportSubmissionResponseFromJson(String str) => ReportSubmissionResponse.fromJson(json.decode(str));

String reportSubmissionResponseToJson(ReportSubmissionResponse data) => json.encode(data.toJson());

class ReportSubmissionResponse {
    ReportSubmissionResponse({
        required this.data,
        required this.message,
        required this.status,
    });

    String? data;
    String message;
    int status;

    factory ReportSubmissionResponse.fromJson(Map<dynamic, dynamic> json) => ReportSubmissionResponse(
        data: json["data"],
        message: json["message"],
        status: json["status"],
    );

    Map<dynamic, dynamic> toJson() => {
        "data": data,
        "message": message,
        "status": status,
    };
}
