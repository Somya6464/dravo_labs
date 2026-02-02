import 'package:flutter/material.dart';

import '../../db/model/tube_model.dart';
import '../../providers/database_provider.dart';
import '../../utils/connection_validator.dart';
import '../../utils/extensions.dart';
import '../remote/api_constants.dart';
import '../response/select_location_response.dart';
import '../respository/select_location_repository.dart';

class SelectLocationViewModel extends ChangeNotifier {
  bool _isLoading = false;
  List<LocationData> locations = [];
  final _locationRepository = SelectLocationRepository();
  final _databaseProvider = DatabaseProvider();

  get isLoading => _isLoading;

  void changeIsLoadingToTrue() {
    _isLoading = true;
    notifyListeners();
  }

  void changeIsLoadingToFalse() {
    _isLoading = false;
    notifyListeners();
  }

  Future<List<LocationData>> getSelectLocations(String projectId, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    changeIsLoadingToTrue();
    if (!isConnected) {
      try {
        final allTubes = await _databaseProvider.findAllTubes(projectId);
        final onTubes = allTubes
            .where((tube) => (tube.isDeleted == false || tube.isDeleted == null) && tube.tubeStatus == "1")
            .toList();
        final locationNames =
            onTubes.map((tube) => tube.locationName).where((name) => name != null).cast<String>().toSet();
        List<LocationData> locationsWithOnTubes = [];
        for (String locationName in locationNames) {
          final location = await _databaseProvider.findLocationByName(locationName, projectId);
          if (location != null) {
            final locationTubes = onTubes
                .where((tube) => tube.locationName == locationName)
                .map((tube) => Tube(
                      tubeId: tube.tubeId ?? '',
                      tubeNumber: tube.tubeNumber ?? '',
                      batchId: '',
                      batchName: tube.batchName ?? '',
                      sorNumber: '',
                      jobNumber: '',
                      projectId: tube.projectId ?? '',
                      tubeStatus: tube.tubeStatus ?? '',
                      tubeType: tube.tubeType ?? '',
                      onNotes: tube.onNotes ?? '',
                      offNotes: tube.offNotes ?? '',
                      missingNotes: tube.missingNotes ?? '',
                      timeOn: tube.timeOn!,
                      timeOff: tube.timeOff ?? '00:00:00',
                      dateOn: DateTime.parse(tube.dateOn ?? ''),
                      dateOff: tube.dateOff ?? '0000:00:00',
                    ))
                .toList();
            if (locationTubes.isNotEmpty) {
              locationsWithOnTubes.add(LocationData(
                locationId: location.locationId!,
                locationName: location.locationName,
                tubes: locationTubes,
              ));
            }
          }
        }
        locations = locationsWithOnTubes;
        changeIsLoadingToFalse();
        return locations;
      } catch (e) {
        changeIsLoadingToFalse();
        if (context.mounted) {
          showSnackBar(context, e.toString());
        }
        return [];
      }
    } else {
      try {
        final bodyMap = {ApiConstants.projectId: projectId};
        final response = await _locationRepository.getLocationData(bodyMap);

        if (response?.status == ApiConstants.successCode) {
          locations = response!.data;
          changeIsLoadingToFalse();
          return locations;
        } else {
          changeIsLoadingToFalse();
          if (context.mounted) {
            showSnackBar(context, response?.message);
          }
          return [];
        }
      } catch (e) {
        changeIsLoadingToFalse();
        if (context.mounted) {
          showSnackBar(context, e.toString());
        }
        return [];
      }
    }
  }
}

extension TubeConverter on Tube {
  TubeModel toTubeModel({required String locationName}) {
    return TubeModel(
        tubeId: tubeId,
        tubeType: tubeType,
        tubeNumber: tubeNumber,
        dateOn: dateOn.toString().split(' ')[0],
        timeOn: timeOn,
        dateOff: dateOff,
        timeOff: timeOff,
        onNotes: onNotes,
        offNotes: offNotes,
        tubeStatus: tubeStatus,
        missingNotes: missingNotes,
        isSynced: false,
        projectId: projectId,
        batchName: batchName,
        locationName: locationName,
        createdAt: DateTime.now().toString(),
        updatedAt: DateTime.now().toString(),
        isEdited: false,
        isDeleted: false);
  }
}
