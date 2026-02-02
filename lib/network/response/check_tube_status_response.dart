
import 'dart:convert';

import 'package:gradko_app/db/model/tube_model.dart';

CheckTubeStatusResponse checkTubeStatusResponseFromJson(String str) =>
    CheckTubeStatusResponse.fromJson(json.decode(str));

String checkTubeStatusResponseToJson(CheckTubeStatusResponse data) =>
    json.encode(data.toJson());

class CheckTubeStatusResponse {
  CheckTubeStatusResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  TubeModel? data;
  String message;
  int status;

  factory CheckTubeStatusResponse.fromJson(Map<dynamic, dynamic> json) =>
      CheckTubeStatusResponse(
        data: TubeModel.fromMap(json["data"]),
        message: json["message"],
        status: json["status"],
      );

  Map<dynamic, dynamic> toJson() => {
        "data": data?.toMap(),
        "message": message,
        "status": status,
      };

  factory CheckTubeStatusResponse.fromNullDataMap(Map<dynamic, dynamic> json) =>
      CheckTubeStatusResponse(
        data: json["data"],
        message: json["message"],
        status: json["status"],
      );
}


