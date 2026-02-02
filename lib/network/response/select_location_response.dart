import 'dart:convert';

SelectLocationResponse selectLocationResponseFromJson(String str) => SelectLocationResponse.fromJson(json.decode(str));

String selectLocationResponseToJson(SelectLocationResponse data) => json.encode(data.toJson());

class SelectLocationResponse {
  int status;
  String message;
  List<LocationData> data;

  SelectLocationResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  SelectLocationResponse copyWith({
    int? status,
    String? message,
    List<LocationData>? data,
  }) =>
      SelectLocationResponse(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory SelectLocationResponse.fromJson(Map<String, dynamic> json) => SelectLocationResponse(
        status: json["status"],
        message: json["message"],
        data: List<LocationData>.from(json["data"].map((x) => LocationData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class LocationData {
  String locationId;
  String locationName;
  List<Tube> tubes;

  LocationData({
    required this.locationId,
    required this.locationName,
    required this.tubes,
  });

  LocationData copyWith({
    String? locationId,
    String? locationName,
    List<Tube>? tubes,
  }) =>
      LocationData(
        locationId: locationId ?? this.locationId,
        locationName: locationName ?? this.locationName,
        tubes: tubes ?? this.tubes,
      );

  factory LocationData.fromJson(Map<String, dynamic> json) => LocationData(
        locationId: json["locationId"],
        locationName: json["locationName"],
        tubes: List<Tube>.from(json["tubes"].map((x) => Tube.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "locationId": locationId,
        "locationName": locationName,
        "tubes": List<dynamic>.from(tubes.map((x) => x.toJson())),
      };
}

class Tube {
  String tubeId;
  String tubeNumber;
  String batchId;
  String batchName;
  String sorNumber;
  String jobNumber;
  String projectId;
  String tubeStatus;
  String tubeType;
  String onNotes;
  String offNotes;
  String missingNotes;
  String timeOn;
  String timeOff;
  DateTime dateOn;
  String dateOff;

  Tube({
    required this.tubeId,
    required this.tubeNumber,
    required this.batchId,
    required this.batchName,
    required this.sorNumber,
    required this.jobNumber,
    required this.projectId,
    required this.tubeStatus,
    required this.tubeType,
    required this.onNotes,
    required this.offNotes,
    required this.missingNotes,
    required this.timeOn,
    required this.timeOff,
    required this.dateOn,
    required this.dateOff,
  });

  Tube copyWith({
    String? tubeId,
    String? tubeNumber,
    String? batchId,
    String? batchName,
    String? sorNumber,
    String? jobNumber,
    String? projectId,
    String? tubeStatus,
    String? tubeType,
    String? onNotes,
    String? offNotes,
    String? missingNotes,
    String? timeOn,
    String? timeOff,
    DateTime? dateOn,
    String? dateOff,
  }) =>
      Tube(
        tubeId: tubeId ?? this.tubeId,
        tubeNumber: tubeNumber ?? this.tubeNumber,
        batchId: batchId ?? this.batchId,
        batchName: batchName ?? this.batchName,
        sorNumber: sorNumber ?? this.sorNumber,
        jobNumber: jobNumber ?? this.jobNumber,
        projectId: projectId ?? this.projectId,
        tubeStatus: tubeStatus ?? this.tubeStatus,
        tubeType: tubeType ?? this.tubeType,
        onNotes: onNotes ?? this.onNotes,
        offNotes: offNotes ?? this.offNotes,
        missingNotes: missingNotes ?? this.missingNotes,
        timeOn: timeOn ?? this.timeOn,
        timeOff: timeOff ?? this.timeOff,
        dateOn: dateOn ?? this.dateOn,
        dateOff: dateOff ?? this.dateOff,
      );

  factory Tube.fromJson(Map<String, dynamic> json) => Tube(
        tubeId: json["tubeId"],
        tubeNumber: json["tubeNumber"],
        batchId: json["batchId"],
        batchName: json["batchName"],
        sorNumber: json["sorNumber"],
        jobNumber: json["jobNumber"],
        projectId: json["projectId"],
        tubeStatus: json["tubeStatus"],
        tubeType: json["tubeType"],
        onNotes: json["onNotes"],
        offNotes: json["offNotes"],
        missingNotes: json["missingNotes"],
        timeOn: json["timeOn"],
        timeOff: json["timeOff"],
        dateOn: DateTime.parse(json["dateOn"]),
        dateOff: json["dateOff"],
      );

  Map<String, dynamic> toJson() => {
        "tubeId": tubeId,
        "tubeNumber": tubeNumber,
        "batchId": batchId,
        "batchName": batchName,
        "sorNumber": sorNumber,
        "jobNumber": jobNumber,
        "projectId": projectId,
        "tubeStatus": tubeStatus,
        "tubeType": tubeType,
        "onNotes": onNotes,
        "offNotes": offNotes,
        "missingNotes": missingNotes,
        "timeOn": timeOn,
        "timeOff": timeOff,
        "dateOn":
            "${dateOn.year.toString().padLeft(4, '0')}-${dateOn.month.toString().padLeft(2, '0')}-${dateOn.day.toString().padLeft(2, '0')}",
        "dateOff": dateOff,
      };
}
