import 'dart:convert';

import 'package:floor/floor.dart';

@Entity(tableName: 'tube_type')
class TubeType {
  @primaryKey
  final int tubeTypeId;
  final String tubeTypeName;
  final String tubeCode;
  bool isSynced;

  TubeType(
      {required this.tubeTypeId,
      required this.tubeTypeName,
      required this.tubeCode,
      this.isSynced = false});

  Map<String, dynamic> toJson() {
    return {
      'tubeTypeId': tubeTypeId,
      'tubeTypeName': tubeTypeName,
      'tubeCode': tubeCode,
      'isSynced': isSynced
    };
  }

  // Create a TubeType object from a JSON map
  factory TubeType.fromJson(Map<String, dynamic> json) {
    return TubeType(
        tubeTypeId: json['tubeTypeId'],
        tubeTypeName: json['tubeTypeName'],
        tubeCode: json['tubeCode'],
        isSynced: json['isSynced']);
  }

  @override
  String toString() {
    return 'TubeType(tubeTypeId: $tubeTypeId, tubeTypeName: $tubeTypeName, tubeCode : $tubeCode, isSynced : $isSynced)';
  }
}

class TubeTypeConverter extends TypeConverter<TubeType, String> {
  @override
  TubeType decode(String databaseValue) {
    Map<String, dynamic> json = jsonDecode(databaseValue);
    return TubeType.fromJson(json);
  }

  @override
  String encode(TubeType value) {
    return jsonEncode(value.toJson());
  }
}
