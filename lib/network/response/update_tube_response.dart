
import 'dart:convert';

UpdateTubeResponse updateTubeResponseFromJson(String str) => UpdateTubeResponse.fromJson(json.decode(str));

String updateTubeResponseToJson(UpdateTubeResponse data) => json.encode(data.toJson());

class UpdateTubeResponse {
    UpdateTubeResponse({
        required this.data,
        required this.message,
        required this.status,
    });

    Data? data;
    String message;
    int status;

    factory UpdateTubeResponse.fromJson(Map<dynamic, dynamic> json) => UpdateTubeResponse(
        data: Data.fromJson(json["data"]),
        message: json["message"],
        status: json["status"],
    );

    Map<dynamic, dynamic> toJson() => {
        "data": data?.toJson(),
        "message": message,
        "status": status,
    };
}

class Data {
    Data({
        required this.tubeId,
    });

    String tubeId;

    factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        tubeId: json["tubeId"],
    );

    Map<dynamic, dynamic> toJson() => {
        "tubeId": tubeId,
    };
}
