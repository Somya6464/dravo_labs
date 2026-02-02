/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

AddLocationResponse addLocationResponseFromJson(String str) => AddLocationResponse.fromJson(json.decode(str));

String addLocationResponseToJson(AddLocationResponse data) => json.encode(data.toJson());

class AddLocationResponse {
    AddLocationResponse({
        required this.data,
        required this.message,
        required this.status,
    });

    Data data;
    String message;
    int status;

    factory AddLocationResponse.fromJson(Map<dynamic, dynamic> json) => AddLocationResponse(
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
        required this.locationId,
    });

    int locationId;

    factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        locationId: json["locationId"],
    );

    Map<dynamic, dynamic> toJson() => {
        "locationId": locationId,
    };
}
