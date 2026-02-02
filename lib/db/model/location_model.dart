import 'dart:convert';

import 'package:floor/floor.dart';

@Entity(tableName: 'location')
class Location {
  @PrimaryKey()
  String? locationId;
  final String? projectId;
  final String locationName;
  final int? status;
  String? createdAt;
  String? updatedAt;
  bool isSynced;
  bool? isEdited;
  bool? isDeleted;

  Location(
      {this.locationId,
      required this.projectId,
      required this.locationName,
      this.status = 0,
      required this.createdAt,
      required this.updatedAt,
      this.isDeleted = false,
      this.isEdited = false,
      this.isSynced = false});

  Map<String, dynamic> toJson() => {
        'locationId': locationId,
        'projectId': projectId,
        'locationName': locationName,
        'isSelected': status,
        'isSynced': isSynced,
        'isEdited': isEdited,
        'isDeleted': isDeleted,
        'createdAt': createdAt,
        'updatedAt': updatedAt
      };

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
        locationId: json['locationId'],
        projectId: json['projectId'],
        locationName: json['locationName'],
        status: json['isSelected'],
        createdAt: json['createdAp'],
        updatedAt: json['updatedAt'],
        isSynced: json['isSynced'] ?? false,
        isEdited: json['isEdited'],
        isDeleted: json['isDeleted']);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Location &&
          runtimeType == other.runtimeType &&
          locationId == other.locationId &&
          projectId == other.projectId &&
          locationName == other.locationName &&
          status == other.status &&
          createdAt == other.createdAt &&
          updatedAt == other.updatedAt &&
          isSynced == other.isSynced &&
          isDeleted == other.isDeleted &&
          isEdited == other.isEdited;

  @override
  int get hashCode =>
      locationId.hashCode ^
      projectId.hashCode ^
      locationName.hashCode ^
      status.hashCode ^
      createdAt.hashCode ^
      updatedAt.hashCode ^
      isEdited.hashCode ^
      isDeleted.hashCode ^
      isSynced.hashCode;
}

class LocationConverter extends TypeConverter<Location, String> {
  @override
  Location decode(String databaseValue) {
    Map<String, dynamic> json = jsonDecode(databaseValue);
    return Location.fromJson(json);
  }

  @override
  String encode(Location value) {
    return jsonEncode(value.toJson());
  }
}
