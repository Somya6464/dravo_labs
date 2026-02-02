import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gradko_app/db/model/location_model.dart';
import 'package:gradko_app/db/model/tube_model.dart';
import 'package:gradko_app/network/remote/api_constants.dart';
import 'package:gradko_app/network/respository/location_repository.dart';
import 'package:gradko_app/network/viewmodel/sync_viewmodel.dart';
import 'package:gradko_app/providers/database_provider.dart';
import 'package:gradko_app/utils/connection_validator.dart';
import 'package:gradko_app/utils/extensions.dart';
import 'package:provider/provider.dart';

import '../../utils/strings.dart';
import 'tube_viewmodel.dart';

class LocationViewmodel extends ChangeNotifier {
  final _locationRepository = LocationRepository();

  final List<Location> _locations = [];

  final StreamController<List<Location>> _locationsStreamController =
      StreamController.broadcast();

  Stream<List<Location>> get locationStream =>
      _locationsStreamController.stream;

  bool _addLocationLoading = false;

  bool get addLocationLoading => _addLocationLoading;

  Future<void> addLocation(Location location, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);

    if (!isConnected) {
      await _addNewLocationToDb(location, false,randomId());
    } else {
      try {
        _setAddLocationLoading(true);
        final bodyMap = {
          ApiConstants.projectId: location.projectId,
          ApiConstants.locationName: location.locationName,
          ApiConstants.locationStatus: location.status
        };

        final response = await _locationRepository.addLocation(bodyMap);
        if (response.status == ApiConstants.successCode) {
          _addNewLocationToDb(location, true,response.data.locationId.toString());
          _setAddLocationLoading(false);
        } else {
          _setAddLocationLoading(false);
          if (context.mounted) {
            showSnackBar(context, response.message);
          }
        }
      } catch (e) {
        printLog(e);
        _addNewLocationToDb(location, false,randomId());
        _setAddLocationLoading(false);
      }
    }
  }

  Future<void> updateLocation(Location location, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);

    if (!isConnected) {
      await _updateExistingLocationToDb(location, false);
    } else {
      try {
        _setAddLocationLoading(true);
        final bodyMap = {
          ApiConstants.projectId: location.projectId,
          ApiConstants.locationName: location.locationName,
          ApiConstants.locationStatus: location.status,
          ApiConstants.createdAt: location.createdAt,
          ApiConstants.locationId: location.locationId,
          // ApiConstants.isDeleted: location.isDeleted,
          // ApiConstants.isEdited: location.isEdited
        };
        final response = await _locationRepository.updateLocation(bodyMap);
        if (response.status == ApiConstants.successCode) {
          _updateExistingLocationToDb(location, true);
          _setAddLocationLoading(false);
        } else {
          _setAddLocationLoading(false);
          if (context.mounted) {
            showSnackBar(context, response.message);
          }
        }
      } catch (e) {
        printLog(e);
        _updateExistingLocationToDb(location, false);
        _setAddLocationLoading(false);
      }
    }
  }

  Future<TubeModel?> getToBeDeltedTube(
      String projectId, String locationName) async {
    final tubes = await DatabaseProvider().findAllTubes(projectId);
    TubeModel? toBeDeletedTube;
    for (var tube in tubes) {
      if ((tube.projectId == projectId) &&
          (tube.locationName == locationName)) {
        toBeDeletedTube = tube;
      }
    }
    return toBeDeletedTube;
  }

  Future<void> deleteLocation(Location location, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    var tube =
        await getToBeDeltedTube(location.projectId!, location.locationName);
    if (!isConnected) {
      await _deleteExistingLocationFromDb(location, false);
      if (context.mounted && tube != null) {
        tube.isDeleted = true;
        tube.isEdited = false;
        context.read<TubeViewmodel>().deleteTube(tube, context);
      }
    } else {
      try {
        _setAddLocationLoading(true);
        final bodyMap = {
          ApiConstants.entityName: StringConsts.apiLocation,
          ApiConstants.accessId: location.locationId,
        };

        final response = await _locationRepository.deleteLocation(bodyMap);
        if (response.status == ApiConstants.successCode) {
          _deleteExistingLocationFromDb(location, true);
          _setAddLocationLoading(false);
        } else {
          _setAddLocationLoading(false);
          if (context.mounted) {
            showSnackBar(context, response.message);
          }
        }
      } catch (e) {
        printLog(e);
        _deleteExistingLocationFromDb(location, false);
        if (context.mounted && tube != null) {
          context.read<TubeViewmodel>().deleteTube(tube, context);
        }
        _setAddLocationLoading(false);
      }
    }
  }

  Future<void> _addNewLocationToDb(Location location, bool isSynced,String locationId) async {
    final project = await DatabaseProvider().findProjectById(location.projectId ?? '0');
    await DatabaseProvider().markProjectAsUnSynced(project!);
    location.isSynced = isSynced;
    location.locationId = locationId;
    _locations.add(location);
    _locationsStreamController.add(_locations);
    await DatabaseProvider().insertLocation(location);
  }

  Future<void> _updateExistingLocationToDb(
      Location location, bool isSynced) async {
    final project =
        await DatabaseProvider().findProjectById(location.projectId ?? '0');
    await DatabaseProvider().markProjectAsUnSynced(project!);
    location.isSynced = isSynced;
    int startIndex =
        _locations.indexWhere((data) => data.locationId == location.locationId);
    _locations.replaceRange(startIndex, startIndex + 1, [location]);
    _locationsStreamController.add(_locations);
    await DatabaseProvider().updateLocation(location);
  }

  Future<void> _deleteExistingLocationFromDb(
      Location location, bool isSynced) async {
    final project =
        await DatabaseProvider().findProjectById(location.projectId ?? '0');
    await DatabaseProvider().markProjectAsUnSynced(project!);
    location.isSynced = isSynced;
    int startIndex =
        _locations.indexWhere((data) => data.locationId == location.locationId);
    isSynced
        ? _locations.remove(location)
        : _locations.replaceRange(startIndex, startIndex + 1, [location]);
    _locationsStreamController.add(_locations);
    isSynced
        ? await DatabaseProvider().deleteLocation(location)
        : await DatabaseProvider().updateLocation(location);
  }

  void _setAddLocationLoading(bool value) {
    _addLocationLoading = value;
    notifyListeners();
  }

  Future<void> getLocations(String projectId, BuildContext context) async {
    final isConnected = context.read<SyncViewmodel>().isConnected;
    if (!isConnected) {
      await _setProjectsFromDb(projectId);
    } else {
      try {
        final bodyMap = {ApiConstants.projectId: projectId};
        final response = await _locationRepository.getLocations(bodyMap);
        if (response.status == ApiConstants.successCode) {
          final locations = response.data;
          await _deleteLocationsFromDb(projectId);
          for (var location in locations) {
            location.isSynced = true;
            await DatabaseProvider().insertLocation(location);
          }
          _setProjectsFromDb(projectId);
        } else {
          printLog(response.message);
          showSnackBar(context, response.message);
        }
      } catch (e) {
        printLog(e);
        await _setProjectsFromDb(projectId);
      }
    }
  }

  Future<void> _deleteLocationsFromDb(String projectId) async {
    final dbLocations = await DatabaseProvider().getLocations(projectId);
    for (var location in dbLocations) {
      if (location.isSynced) {
        await DatabaseProvider().deleteLocation(location);
      }
    }
  }

  Future<void> _setProjectsFromDb(String projectId) async {
    _locations.clear();
    final dbLocations = await DatabaseProvider().getLocations(projectId);
    _locations.addAll(dbLocations);
    _locationsStreamController.add(_locations);
  }
}
