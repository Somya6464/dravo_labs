
import 'dart:convert';

import 'package:gradko_app/db/model/tube_model.dart';

GetTubesResponse getTubesResponseFromJson(String str) => GetTubesResponse.fromJson(json.decode(str));

String getTubesResponseToJson(GetTubesResponse data) => json.encode(data.toJson());

class GetTubesResponse {
    GetTubesResponse({
        required this.data,
        required this.message,
        required this.status,
    });

    List<TubeModel>? data;
    String message;
    int status;

    factory GetTubesResponse.fromJson(Map<dynamic, dynamic> json) => GetTubesResponse(
        data: List<TubeModel>.from(json["data"].map((x) => TubeModel.fromMap(x))),
        message: json["message"],
        status: json["status"],
    );

    Map<dynamic, dynamic> toJson() => {
        "data": List<dynamic>.from(data!.map((x) => x.toMap())),
        "message": message,
        "status": status,
    };
}

