
import 'dart:convert';

import 'package:gradko_app/db/model/location_model.dart';

GetLocationsResponse getLocationsResponseFromJson(String str) => GetLocationsResponse.fromJson(json.decode(str));

String getLocationsResponseToJson(GetLocationsResponse data) => json.encode(data.toJson());

class GetLocationsResponse {
    GetLocationsResponse({
        required this.data,
        required this.message,
        required this.status,
    });

    List<Location> data;
    String message;
    int status;

    factory GetLocationsResponse.fromJson(Map<dynamic, dynamic> json) => GetLocationsResponse(
        data: List<Location>.from(json["data"].map((x) => Location.fromJson(x))),
        message: json["message"],
        status: json["status"],
    );

    Map<dynamic, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "message": message,
        "status": status,
    };
}
