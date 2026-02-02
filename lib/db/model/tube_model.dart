import 'package:floor/floor.dart';
import 'package:gradko_app/utils/strings.dart';

@Entity(tableName: 'tube')
class TubeModel {
  @PrimaryKey()
  String? tubeId;
  String? tubeType;
  final String? tubeNumber;
  final String? dateOn;
  final String? timeOn;
  String? dateOff;
  String? timeOff;
  final String? onNotes;
  String? offNotes;
  String? tubeStatus = TubeStatus.timeOn;
  String? missingNotes;
  bool? isSynced;
  final String? projectId;
  String? batchName;
  String? locationName;
  String? createdAt;
  String? updatedAt;
  bool? isEdited;
  bool? isDeleted;

  TubeModel(
      {this.tubeId,
      required this.tubeType,
      required this.tubeNumber,
      required this.dateOn,
      required this.timeOn,
      this.dateOff,
      this.timeOff,
      this.onNotes,
      this.offNotes,
      required this.tubeStatus,
      this.missingNotes,
      this.isSynced,
      this.projectId,
      this.isDeleted = false,
      this.isEdited = false,
      required this.batchName,
      required this.locationName,
      required this.createdAt,
      required this.updatedAt});

  Map<String, dynamic> toMap() {
    return {
      'tubeId': tubeId,
      'tubeType': tubeType,
      'tubeNumber': tubeNumber,
      'dateOn': dateOn,
      'timeOn': timeOn,
      'dateOff': dateOff,
      'timeOff': timeOff,
      'onNotes': onNotes,
      'offNotes': offNotes,
      'tubeStatus': tubeStatus,
      'missingNotes': missingNotes,
      'isSynced': isSynced,
      'projectId': projectId,
      'isEdited': isEdited,
      'isDeleted': isDeleted,
      'batchName': batchName,
      'locationName': locationName,
      'createdAt': createdAt,
      'updatedAt': updatedAt
    };
  }

  factory TubeModel.fromMap(Map<dynamic, dynamic> map) {
    return TubeModel(
        tubeId: map['tubeId'] as String,
        tubeType: map['tubeType'] as String,
        tubeNumber: map['tubeNumber'] as String,
        dateOn: map['dateOn'] as String?,
        timeOn: map['timeOn'] as String?,
        dateOff: map['dateOff'] as String?,
        timeOff: map['timeOff'] as String?,
        onNotes: map['onNotes'] as String?,
        offNotes: map['offNotes'] as String?,
        tubeStatus: map['tubeStatus'] as String?,
        missingNotes: map['missingNotes'] as String?,
        isSynced: map['isSynced'] as bool?,
        isEdited: map['isEdited'] as bool?,
        isDeleted: map['isDeleted'] as bool?,
        projectId: map['projectId'] as String,
        batchName: map['batchName'] as String,
        locationName: map['locationName'] as String,
        createdAt: map['createdAt'] as String?,
        updatedAt: map['updatedAt'] as String?);
  }

  @override
  String toString() {
    return 'TubeModel{tubeId: $tubeId, tubeType: $tubeType, tubeNumber: $tubeNumber, dateOn: $dateOn, timeOn: $timeOn, dateOff: $dateOff, timeOff: $timeOff, onNotes: $onNotes, offNotes: $offNotes, tubeStatus: $tubeStatus, missingNotes: $missingNotes, isSynced: $isSynced, isEdited : $isEdited , isDeleted : $isDeleted , projectId: $projectId, batchName: $batchName, locationName: $locationName, createdAt: $createdAt, updatedAt: $updatedAt}';
  }
}
