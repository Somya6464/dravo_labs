import 'dart:convert';

/// status : 200
/// message : "Tubes data fetched Successfully"
/// data : [{"tubeId":"24","tubeNumber":"TUBE-013","batchId":"61","locationId":"91","projectId":"63","tubeStatus":"1","tubeType":"Type A","onNotes":"Tube inspection completed","offNotes":null,"missingNotes":null,"timeOn":"08:00:00","timeOff":null,"dateOn":"2024-10-01","dateOff":null,"locationName":"Delhi","batchName":"January"},{"tubeId":"25","tubeNumber":"333333","batchId":"61","locationId":"91","projectId":"63","tubeStatus":"3","tubeType":"Nitrogen Dioxide","onNotes":"Time on","offNotes":null,"missingNotes":"missing","timeOn":"05:37:00","timeOff":null,"dateOn":"0000-00-00","dateOff":null,"locationName":"Delhi","batchName":"January"}]

TestResponse testResponseFromJson(String str) =>
    TestResponse.fromJson(json.decode(str));

String testResponseToJson(TestResponse data) => json.encode(data.toJson());

class TestResponse {
  TestResponse({
    num? status,
    String? message,
    List<Data>? data,
  }) {
    _status = status;
    _message = message;
    _data = data;
  }

  TestResponse.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(Data.fromJson(v));
      });
    }
  }

  num? _status;
  String? _message;
  List<Data>? _data;

  TestResponse copyWith({
    num? status,
    String? message,
    List<Data>? data,
  }) =>
      TestResponse(
        status: status ?? _status,
        message: message ?? _message,
        data: data ?? _data,
      );

  num? get status => _status;

  String? get message => _message;

  List<Data>? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

/// tubeId : "24"
/// tubeNumber : "TUBE-013"
/// batchId : "61"
/// locationId : "91"
/// projectId : "63"
/// tubeStatus : "1"
/// tubeType : "Type A"
/// onNotes : "Tube inspection completed"
/// offNotes : null
/// missingNotes : null
/// timeOn : "08:00:00"
/// timeOff : null
/// dateOn : "2024-10-01"
/// dateOff : null
/// locationName : "Delhi"
/// batchName : "January"

Data dataFromJson(String str) => Data.fromJson(json.decode(str));

String dataToJson(Data data) => json.encode(data.toJson());

class Data {
  Data({
    String? tubeId,
    String? tubeNumber,
    String? batchId,
    String? locationId,
    String? projectId,
    String? tubeStatus,
    String? tubeType,
    String? onNotes,
    dynamic offNotes,
    dynamic missingNotes,
    String? timeOn,
    dynamic timeOff,
    String? dateOn,
    dynamic dateOff,
    String? locationName,
    String? batchName,
  }) {
    _tubeId = tubeId;
    _tubeNumber = tubeNumber;
    _batchId = batchId;
    _locationId = locationId;
    _projectId = projectId;
    _tubeStatus = tubeStatus;
    _tubeType = tubeType;
    _onNotes = onNotes;
    _offNotes = offNotes;
    _missingNotes = missingNotes;
    _timeOn = timeOn;
    _timeOff = timeOff;
    _dateOn = dateOn;
    _dateOff = dateOff;
    _locationName = locationName;
    _batchName = batchName;
  }

  Data.fromJson(dynamic json) {
    _tubeId = json['tubeId'];
    _tubeNumber = json['tubeNumber'];
    _batchId = json['batchId'];
    _locationId = json['locationId'];
    _projectId = json['projectId'];
    _tubeStatus = json['tubeStatus'];
    _tubeType = json['tubeType'];
    _onNotes = json['onNotes'];
    _offNotes = json['offNotes'];
    _missingNotes = json['missingNotes'];
    _timeOn = json['timeOn'];
    _timeOff = json['timeOff'];
    _dateOn = json['dateOn'];
    _dateOff = json['dateOff'];
    _locationName = json['locationName'];
    _batchName = json['batchName'];
  }

  String? _tubeId;
  String? _tubeNumber;
  String? _batchId;
  String? _locationId;
  String? _projectId;
  String? _tubeStatus;
  String? _tubeType;
  String? _onNotes;
  dynamic _offNotes;
  dynamic _missingNotes;
  String? _timeOn;
  dynamic _timeOff;
  String? _dateOn;
  dynamic _dateOff;
  String? _locationName;
  String? _batchName;

  Data copyWith({
    String? tubeId,
    String? tubeNumber,
    String? batchId,
    String? locationId,
    String? projectId,
    String? tubeStatus,
    String? tubeType,
    String? onNotes,
    dynamic offNotes,
    dynamic missingNotes,
    String? timeOn,
    dynamic timeOff,
    String? dateOn,
    dynamic dateOff,
    String? locationName,
    String? batchName,
  }) =>
      Data(
        tubeId: tubeId ?? _tubeId,
        tubeNumber: tubeNumber ?? _tubeNumber,
        batchId: batchId ?? _batchId,
        locationId: locationId ?? _locationId,
        projectId: projectId ?? _projectId,
        tubeStatus: tubeStatus ?? _tubeStatus,
        tubeType: tubeType ?? _tubeType,
        onNotes: onNotes ?? _onNotes,
        offNotes: offNotes ?? _offNotes,
        missingNotes: missingNotes ?? _missingNotes,
        timeOn: timeOn ?? _timeOn,
        timeOff: timeOff ?? _timeOff,
        dateOn: dateOn ?? _dateOn,
        dateOff: dateOff ?? _dateOff,
        locationName: locationName ?? _locationName,
        batchName: batchName ?? _batchName,
      );

  String? get tubeId => _tubeId;

  String? get tubeNumber => _tubeNumber;

  String? get batchId => _batchId;

  String? get locationId => _locationId;

  String? get projectId => _projectId;

  String? get tubeStatus => _tubeStatus;

  String? get tubeType => _tubeType;

  String? get onNotes => _onNotes;

  dynamic get offNotes => _offNotes;

  dynamic get missingNotes => _missingNotes;

  String? get timeOn => _timeOn;

  dynamic get timeOff => _timeOff;

  String? get dateOn => _dateOn;

  dynamic get dateOff => _dateOff;

  String? get locationName => _locationName;

  String? get batchName => _batchName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['tubeId'] = _tubeId;
    map['tubeNumber'] = _tubeNumber;
    map['batchId'] = _batchId;
    map['locationId'] = _locationId;
    map['projectId'] = _projectId;
    map['tubeStatus'] = _tubeStatus;
    map['tubeType'] = _tubeType;
    map['onNotes'] = _onNotes;
    map['offNotes'] = _offNotes;
    map['missingNotes'] = _missingNotes;
    map['timeOn'] = _timeOn;
    map['timeOff'] = _timeOff;
    map['dateOn'] = _dateOn;
    map['dateOff'] = _dateOff;
    map['locationName'] = _locationName;
    map['batchName'] = _batchName;
    return map;
  }
}
