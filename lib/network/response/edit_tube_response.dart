import 'dart:convert';

EditTubeResponse editTubeResponseFromJson(String str) =>
    EditTubeResponse.fromJson(json.decode(str));

String editTubeResponseToJson(EditTubeResponse data) =>
    json.encode(data.toJson());

class EditTubeResponse {
  EditTubeResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  Data? data;
  String message;
  int status;

  factory EditTubeResponse.fromJson(Map<dynamic, dynamic> json) =>
      EditTubeResponse(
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

  int tubeId;

  factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        tubeId: json["tubeId"],
      );

  Map<dynamic, dynamic> toJson() => {
        "tubeId": tubeId,
      };
}
