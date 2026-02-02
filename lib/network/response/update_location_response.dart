import 'dart:convert';

UpdateLocationResponse addBatchResponseFromJson(String str) =>
    UpdateLocationResponse.fromJson(json.decode(str));

String addBatchResponseToJson(UpdateLocationResponse data) =>
    json.encode(data.toJson());

class UpdateLocationResponse {
  UpdateLocationResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  Data data;
  String message;
  int status;

  factory UpdateLocationResponse.fromJson(Map<dynamic, dynamic> json) =>
      UpdateLocationResponse(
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
