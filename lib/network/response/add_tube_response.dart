
import 'dart:convert';

AddTubeResponse addTubeResponseFromJson(String str) => AddTubeResponse.fromJson(json.decode(str));

String addTubeResponseToJson(AddTubeResponse data) => json.encode(data.toJson());

class AddTubeResponse {
    AddTubeResponse({
        required this.data,
        required this.message,
        required this.status,
    });

    Data data;
    String message;
    int status;

    factory AddTubeResponse.fromJson(Map<dynamic, dynamic> json) => AddTubeResponse(
        data: Data.fromJson(json["data"]),
        message: json["message"],
        status: json["status"],
    );

    Map<dynamic, dynamic> toJson() => {
        "data": data.toJson(),
        "message": message,
        "status": status,
    };
}

class Data {
    Data({
        required this.tubeId,
    });

    int tubeId;

    factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        tubeId: json["tubeId"],
    );

    Map<dynamic, dynamic> toJson() => {
        "tubeId": tubeId,
    };
}
