import 'dart:convert';

import 'package:floor/floor.dart';

@Entity(tableName: 'batch')
class Batch {
  @PrimaryKey()
  String? batchId;
  final String? projectId;
  final String batchName;
  final String sorNumber;
  final String? jobNumber;
  String? createdAt;
  String? updatedAt;
  bool? isSynced;
  bool? isEdited;
  bool? isDeleted;

  Batch({
    this.batchId,
    required this.projectId,
    required this.batchName,
    required this.sorNumber,
    required this.jobNumber,
    required this.createdAt,
    required this.updatedAt,
    this.isSynced = false,
    this.isDeleted = false,
    this.isEdited = false,
  });

  Map<String, dynamic> toJson() => {
        'batchId': batchId,
        'projectId': projectId,
        'batchName': batchName,
        'sorNumber': sorNumber,
        'jobNumber': jobNumber,
        'createdAt': createdAt,
        'updatedAt': updatedAt,
        'isSynced': isSynced,
        'isEdited': isEdited,
        'isDeleted': isDeleted,
      };

  // Create Batch object from JSON (Map<String, dynamic>)
  factory Batch.fromJson(Map<String, dynamic> json) {
    return Batch(
        batchId: json['batchId'],
        projectId: json['projectId'],
        batchName: json['batchName'],
        sorNumber: json['sorNumber'],
        jobNumber: json['jobNumber'],
        createdAt: json['createdAt'],
        updatedAt: json['updatedAt'],
        isDeleted: json['isDeleted'],
        isEdited: json['isEdited'],
        isSynced: json['isSynced']);
  }

  @override
  String toString() {
    return 'Batch{batchId: $batchId, projectId: $projectId, batchName: $batchName, sorNumber: $sorNumber, jobNumber: $jobNumber, createdAt: $createdAt, updatedAt: $updatedAt, isSynced: $isSynced , isEdited : $isEdited , isDeleted : $isDeleted}';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Batch &&
          runtimeType == other.runtimeType &&
          batchId == other.batchId &&
          projectId == other.projectId &&
          batchName == other.batchName &&
          sorNumber == other.sorNumber &&
          jobNumber == other.jobNumber &&
          createdAt == other.createdAt &&
          updatedAt == other.updatedAt &&
          isSynced == other.isSynced &&
          isEdited == other.isEdited &&
          isDeleted == other.isDeleted;

  @override
  int get hashCode =>
      batchId.hashCode ^
      projectId.hashCode ^
      batchName.hashCode ^
      sorNumber.hashCode ^
      jobNumber.hashCode ^
      createdAt.hashCode ^
      updatedAt.hashCode ^
      isSynced.hashCode ^
      isDeleted.hashCode ^
      isEdited.hashCode;
}

class BatchConverter extends TypeConverter<Batch, String> {
  // Convert JSON string to Batch object
  @override
  Batch decode(String databaseValue) {
    Map<String, dynamic> json = jsonDecode(databaseValue);
    return Batch.fromJson(json);
  }

  // Convert Batch object to JSON string
  @override
  String encode(Batch value) {
    return jsonEncode(value.toJson());
  }
}
