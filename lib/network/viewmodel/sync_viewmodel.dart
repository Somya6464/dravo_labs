import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gradko_app/db/model/batch_model.dart';
import 'package:gradko_app/db/model/location_model.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/db/model/tube_model.dart';
import 'package:gradko_app/db/model/un_synced_project.dart';
import 'package:gradko_app/main.dart';
import 'package:gradko_app/network/remote/api_constants.dart';
import 'package:gradko_app/network/respository/sync_repository.dart';
import 'package:gradko_app/providers/database_provider.dart';
import 'package:gradko_app/utils/extensions.dart';
import 'package:gradko_app/utils/shared_pref_helper.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

class SyncViewmodel extends ChangeNotifier {
  void navigateToDashboard() {
    navigatorKey.currentState?.pushNamedAndRemoveUntil('/dashboard', (Route<dynamic> route) => false);
  }

  final _syncRepository = SyncRepository();

  bool _isSyncing = false;

  bool _isInternetConnected = false;

  bool get isConnected => _isInternetConnected;

  bool get isSyncing => _isSyncing;

  StreamSubscription<InternetConnectionStatus>? listener;

  void _setSyncing(bool value) {
    _isSyncing = value;
    notifyListeners();
  }

  Future<void> syncData(BuildContext context) async {
    final unSyncedProjects = await getUnSyncedData();
    if (unSyncedProjects.isEmpty) {
      return;
    }
    _setSyncing(true);
    Map<String, dynamic> data = {"projects": unSyncedProjects.map((project) => project.toMap()).toList()};

    try {
      final response = await _syncRepository.syncData(data);
      if (response.status == ApiConstants.successCode) {
        printLog("Data Synced to backend$data");
        await markUnSyncedDataAsSynced();
      } else {
        printLog("Message from backend${response.message}");
      }
    } catch (e) {
      printLog(e);
    } finally {
      _setSyncing(false);
    }

    printLog(data);
  }

  void startMonitoring(BuildContext context) async {
    final isLoggedIn = await SharedPrefHelper.isLoggedIn();
    if (!isLoggedIn) {
      return;
    }
    listener = InternetConnectionChecker.instance.onStatusChange.listen((status) async {
      printLog("Internet status changed: $status");
      switch (status) {
        case InternetConnectionStatus.connected:
          _isInternetConnected = true;
          notifyListeners();
          // try syncing when connection becomes available
          await syncData(context);
          break;
        case InternetConnectionStatus.disconnected:
          _isInternetConnected = false;
          notifyListeners();
          break;
        case InternetConnectionStatus.slow:
          _isInternetConnected = false;
          notifyListeners();
          break;
      }
    });
  }

  void stopMonitoring() {
    listener?.cancel();
    listener = null;
  }

  Future<List<UnSyncedProject>> getUnSyncedData() async {
    final List<UnSyncedProject> projectsList = [];

    final unSyncedProjectsInDb = await _getUnSyncedProjects(await _getUserId());
    if (unSyncedProjectsInDb.isEmpty) {
      return [];
    }
    for (var unSyncedProject in unSyncedProjectsInDb) {
      final project = UnSyncedProject(
        projectName: unSyncedProject.projectName,
        contactName: unSyncedProject.contactName,
        emailForReports: unSyncedProject.emailForReports,
        emailForQueries: unSyncedProject.emailForQueries,
        projectId: unSyncedProject.projectId,
        isEdited: unSyncedProject.isEdited,
        isDeleted: unSyncedProject.isDeleted,
        createdAt: unSyncedProject.createdAt,
        batches: await _getUnSyncedBatches(
          unSyncedProject.projectId,
        ),
        locations: await _getUnSyncedLocations(
          unSyncedProject.projectId,
        ),
        tubes: await _getUnSyncedTubes(
          unSyncedProject.projectId,
        ),
      );
      projectsList.add(project);
      printLog("UnSynced Project : ${project.toMap()}");
    }
    return projectsList;
  }

  Future<void> markUnSyncedDataAsSynced() async {
    final projects = await _getUnSyncedProjects(await _getUserId());

    for (var project in projects) {
      project.isSynced = true;
      await DatabaseProvider().updateProject(project);

      for (var batch in await _getUnSyncedBatches(project.projectId)) {
        batch.isSynced = true;
        await DatabaseProvider().updateBatch(batch);
      }

      for (var location in await _getUnSyncedLocations(project.projectId)) {
        location.isSynced = true;
        await DatabaseProvider().updateLocation(location);
      }

      for (var tube in await _getUnSyncedTubes(project.projectId)) {
        tube.isSynced = true;
        await DatabaseProvider().updateTube(tube);
      }
    }

    navigateToDashboard();
  }

  Future<int> _getUserId() async {
    return await SharedPrefHelper.getUserId();
  }

  Future<List<Project>> _getUnSyncedProjects(int userId) async {
    return await DatabaseProvider().getAllUnSyncedProjects(userId);
  }

  Future<List<Batch>> _getUnSyncedBatches(String? projectId) async {
    return await DatabaseProvider().getAllUnSyncedBatches(projectId);
  }

  Future<List<Location>> _getUnSyncedLocations(String? projectId) async {
    return DatabaseProvider().getAllUnSyncedLocations(projectId);
  }

  Future<List<TubeModel>> _getUnSyncedTubes(String? projectId) async {
    return await DatabaseProvider().getAllUnSyncedTubes(projectId ?? '0');
  }
}
