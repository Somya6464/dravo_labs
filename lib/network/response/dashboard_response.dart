/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

DashboardResponse dashboardResponseFromJson(String str) => DashboardResponse.fromJson(json.decode(str));

String dashboardResponseToJson(DashboardResponse data) => json.encode(data.toJson());

class DashboardResponse {
    DashboardResponse({
        required this.data,
        required this.message,
        required this.status,
    });

    Data data;
    String message;
    int status;

    factory DashboardResponse.fromJson(Map<dynamic, dynamic> json) => DashboardResponse(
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
        required this.projects,
    });

    List<ProjectData> projects;

    factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        projects: List<ProjectData>.from(json["projects"].map((x) => ProjectData.fromJson(x))),
    );

    Map<dynamic, dynamic> toJson() => {
        "projects": List<dynamic>.from(projects.map((x) => x.toJson())),
    };
}

class ProjectData {
    ProjectData({
        required this.emailForQueries,
        required this.batches,
        required this.contactName,
        required this.tubes,
        required this.emailForReports,
        required this.locations,
        required this.projectName,
        required this.projectId,
        required this.createdAt,
        required this.projectAccessId,
    });

    String emailForQueries;
    List<BatchModel> batches;
    String contactName;
    List<Tube> tubes;
    String emailForReports;
    List<LocationModel> locations;
    String projectName;
    String projectId;
    String createdAt;
    String? projectAccessId;

    factory ProjectData.fromJson(Map<dynamic, dynamic> json) => ProjectData(
        emailForQueries: json["emailForQueries"],
        batches: List<BatchModel>.from(json["batches"].map((x) => BatchModel.fromJson(x))),
        contactName: json["contactName"],
        tubes: List<Tube>.from(json["tubes"].map((x) => Tube.fromJson(x))),
        emailForReports: json["emailForReports"],
        locations: List<LocationModel>.from(json["locations"].map((x) => LocationModel.fromJson(x))),
        projectName: json["projectName"],
        projectId: json["projectId"],
        createdAt: json["createdAt"],
        projectAccessId: json["projectAccessId"],
    );

    Map<dynamic, dynamic> toJson() => {
        "emailForQueries": emailForQueries,
        "batches": List<dynamic>.from(batches.map((x) => x.toJson())),
        "contactName": contactName,
        "tubes": List<dynamic>.from(tubes.map((x) => x.toJson())),
        "emailForReports": emailForReports,
        "locations": List<dynamic>.from(locations.map((x) => x.toJson())),
        "projectName": projectName,
        "projectId": projectId,
        "createdAt" : createdAt,
        "projectAccessId" : projectAccessId,
    };
}

class BatchModel {
    BatchModel({
        required this.batchName,
        required this.createdAt,
        required this.sorNumber,
        required this.batchId,
        required this.projectId,
        required this.jobNumber,
    });

    String batchName;
    String createdAt;
    String sorNumber;
    int batchId;
    int projectId;
    String jobNumber;

    factory BatchModel.fromJson(Map<dynamic, dynamic> json) => BatchModel(
        batchName: json["batchName"],
        createdAt: json["createdAt"],
        sorNumber: json["sorNumber"],
        batchId: json["batchId"],
        projectId: json["projectId"],
        jobNumber: json["jobNumber"],
    );

    Map<dynamic, dynamic> toJson() => {
        "batchName": batchName,
        "createdAt": createdAt,
        "sorNumber": sorNumber,
        "batchId": batchId,
        "projectId": projectId,
        "jobNumber": jobNumber,
    };
}

class LocationModel {
    LocationModel({
        required this.createdAt,
        required this.locationName,
        required this.locationId,
        required this.projectId,
        required this.status,
    });

    String createdAt;
    String locationName;
    int locationId;
    int projectId;
    int? status;

    factory LocationModel.fromJson(Map<dynamic, dynamic> json) => LocationModel(
        createdAt:json["createdAt"],
        locationName: json["locationName"],
        locationId: json["locationId"],
        projectId: json["projectId"],
        status: json["status"],
    );

    Map<dynamic, dynamic> toJson() => {
        "createdAt": createdAt,
        "locationName": locationName,
        "locationId": locationId,
        "projectId": projectId,
        "status": status,
    };
}

class Tube {
    Tube({
        required this.timeOn,
        required this.batchName,
        required this.locationName,
        required this.dateOff,
        required this.onNotes,
        required this.batchId,
        required this.timeOff,
        required this.missingNotes,
        required this.tubeType,
        required this.tubeId,
        required this.createdAt,
        required this.userId,
        required this.locationId,
        required this.offNotes,
        required this.tubeNumber,
        required this.dateOn,
        required this.projectId,
        required this.tubeStatus,
        this.updatedAt,
    });

    String timeOn;
    String batchName;
    String locationName;
    String dateOff;
    String onNotes;
    int batchId;
    String timeOff;
    String? missingNotes;
    String tubeType;
    int tubeId;
    String createdAt;
    int userId;
    int locationId;
    String? offNotes;
    String tubeNumber;
    String dateOn;
    int projectId;
    int tubeStatus;
    String? updatedAt;

    factory Tube.fromJson(Map<dynamic, dynamic> json) => Tube(
        timeOn: json["timeOn"],
        batchName: json["batchName"],
        locationName:json["locationName"],
        dateOff: json["dateOff"],
        onNotes: json["onNotes"],
        batchId: json["batchId"],
        timeOff: json["timeOff"],
        missingNotes:json["missingNotes"],
        tubeType: json["tubeType"],
        tubeId: json["tubeId"],
        createdAt: json["createdAt"],
        userId: json["user_id"],
        locationId: json["locationId"],
        offNotes: json["offNotes"],
        tubeNumber: json["tubeNumber"],
        dateOn: json["dateOn"],
        projectId: json["projectId"],
        tubeStatus: json["tubeStatus"],
        updatedAt: json["updatedAt"] ,
    );

    Map<dynamic, dynamic> toJson() => {
        "timeOn": timeOn,
        "batchName": batchName,
        "locationName": locationName,
        "dateOff": dateOff,
        "onNotes": onNotes,
        "batchId": batchId,
        "timeOff": timeOff,
        "missingNotes": missingNotes,
        "tubeType": tubeType,
        "tubeId": tubeId,
        "createdAt": createdAt,
        "user_id": userId,
        "locationId": locationId,
        "offNotes": offNotes,
        "tubeNumber": tubeNumber,
        "dateOn": dateOn,
        "projectId": projectId,
        "tubeStatus": tubeStatus,
        "updatedAt": updatedAt,
    };
}
