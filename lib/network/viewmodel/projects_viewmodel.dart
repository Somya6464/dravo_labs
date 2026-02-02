import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:gradko_app/db/model/batch_model.dart';
import 'package:gradko_app/db/model/location_model.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/db/model/tube_model.dart';
import 'package:gradko_app/network/remote/api_constants.dart';
import 'package:gradko_app/network/respository/projects_repository.dart';
import 'package:gradko_app/providers/database_provider.dart';
import 'package:gradko_app/utils/connection_validator.dart';
import 'package:gradko_app/utils/extensions.dart';
import 'package:gradko_app/utils/shared_pref_helper.dart';
import 'package:gradko_app/utils/strings.dart';

class ProjectsViewmodel extends ChangeNotifier {
  final _projectsRepository = ProjectsRepository();

  final StreamController<List<Project>> _projectsStreamController =
      StreamController.broadcast();

  Stream<List<Project>> get projectsStream => _projectsStreamController.stream;

  final List<Project> _projects = [];

  bool _addProjectLoading = false;

  bool get addProjectLoading => _addProjectLoading;
  bool _isSyncing = false;

  bool get isSyncing => _isSyncing;

  void setSyncing(bool value) {
    _isSyncing = value;
    notifyListeners(); // Notify listeners about the syncing status change
  }

  Future<void> getProjectsDetails(BuildContext context, bool syncing) async {
    final isConnected = await ConnectionValidator().check(context: context);
    if (syncing && !isConnected) {
      if (context.mounted) {
        showSnackBar(context, StringConsts.noInternetMsg);
        return;
      }
    }
    if (!isConnected) {
      await _setProjectsFromDb();
    } else {
      try {
        setSyncing(true);
        final response = await _projectsRepository.getProjectsDetails();
        if (response.status == ApiConstants.successCode) {
          printLog("Dashboard Response : ${response.toJson()}");
          final userId = await SharedPrefHelper.getUserId();
          await _deleteProjectsFromDb(userId);
          final projects = response.data.projects;
          if (projects.isNotEmpty) {
            for (var project in projects) {
              await deleteLocationsFromDb(project.projectId.toString());
              await deleteBatchesFromDb(project.projectId.toString());
              await deleteTubesFromDb(project.projectId.toString());
              await DatabaseProvider().insertProject(Project(
                  userId: userId,
                  isSynced: true,
                  projectId: project.projectId.toString(),
                  projectName: project.projectName,
                  contactName: project.contactName,
                  emailForReports: project.emailForReports,
                  emailForQueries: project.emailForQueries,
                  createdAt: project.createdAt,
                  updatedAt: currentDateTimeWithoutMillis(),
                  projectAccessId: project.projectAccessId));

              for (var batch in project.batches) {
                await DatabaseProvider().insertBatch(Batch(
                  batchId: batch.batchId.toString(),
                  projectId: batch.projectId.toString(),
                  batchName: batch.batchName,
                  sorNumber: batch.sorNumber,
                  jobNumber: batch.jobNumber,
                  createdAt: batch.createdAt,
                  updatedAt: currentDateTimeWithoutMillis(),
                  isSynced: true,
                ));
              }
              for (var location in project.locations) {
                await DatabaseProvider().insertLocation(Location(
                  locationId: location.locationId.toString(),
                  projectId: project.projectId.toString(),
                  locationName: location.locationName,
                  createdAt: location.createdAt,
                  updatedAt: currentDateTimeWithoutMillis(),
                  isSynced: true,
                ));
              }

              for (var tube in project.tubes) {
                await DatabaseProvider().insertTube(TubeModel(
                  tubeType: tube.tubeType,
                  tubeNumber: tube.tubeNumber,
                  dateOn: tube.dateOn,
                  timeOn: tube.timeOn,
                  tubeStatus: tube.tubeStatus.toString(),
                  batchName: tube.batchName,
                  locationName: tube.locationName,
                  createdAt: tube.createdAt,
                  updatedAt: currentDateTimeWithoutMillis(),
                  isSynced: true,
                  onNotes: tube.onNotes,
                  offNotes: tube.offNotes,
                  missingNotes: tube.missingNotes,
                  projectId: tube.projectId.toString(),
                  timeOff: tube.timeOff,
                  dateOff: tube.dateOff,
                  tubeId: tube.tubeId.toString(),
                ));
              }
            }
          }
          await _setProjectsFromDb();
        } else {
          printLog(response.message);
          if (context.mounted) {
            showSnackBar(context, response.message);
          }
        }
      } catch (e) {
        printLog("Dashboard Response Error : $e");
      } finally {
        setSyncing(false);
        await _setProjectsFromDb();
      }
    }
  }


  Future<void> getProjects(BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    if (!isConnected) {
      await _setProjectsFromDb();
    } else {
      try {
        final response = await _projectsRepository.getProjects();
        if (response.status == ApiConstants.successCode) {
          final userId = await SharedPrefHelper.getUserId();
          printLog("User Id : $userId");
          final data = response.data;
          printLog('Projects Response : ${response.toJson()}');
          await _deleteProjectsFromDb(userId);
          for (var project in data) {
            project.userId = userId;
            project.isSynced = true;
            printLog('Backend Project : ${project.toJson()}');
            await DatabaseProvider().insertProject(project);
          }
          _setProjectsFromDb();
        } else {
          if (context.mounted) {
            showSnackBar(context, response.message);
          }
        }
      } catch (e) {
        printLog(e);
        await _setProjectsFromDb();
      }
    }
  }
  Future<void> _addNewProjectToDb(Project project, bool isSynced) async {
    project.isSynced = isSynced;
    if (!isSynced) {
      project.projectId = randomId();
    }
    _projects.add(project);
    _projectsStreamController.add(_projects);
    await DatabaseProvider().insertProject(project);
  }

  Future<void> _updatProjectInDb(Project project, bool isSynced) async {
    setSyncing(true);
    project.isSynced = isSynced;
    int startIndex = _projects.indexWhere(
      (element) => element.projectId == project.projectId,
    );
    DatabaseProvider().markProjectAsUnSynced(project);
    _projects.replaceRange(startIndex, startIndex + 1, [project]);
    _projectsStreamController.add(_projects);
    await DatabaseProvider().updateProject(project).then(
          (_) => setSyncing(false),
        );
  }

  Future<void> _deleteExitingProjectFromDb(
      Project project, bool isSynced) async {
    setSyncing(true);
    project.isSynced = isSynced;
    int startIndex = _projects.indexWhere(
      (element) => element.projectId == project.projectId,
    );
    DatabaseProvider().markProjectAsUnSynced(project);
    isSynced
        ? _projects
            .removeWhere((element) => element.projectId == project.projectId)
        : _projects.replaceRange(startIndex, startIndex + 1, [project]);
    _projectsStreamController.add(_projects);
    isSynced
        ? await DatabaseProvider().deleteProject(project).then(
              (_) => setSyncing(false),
            )
        : await DatabaseProvider().updateProject(project).then(
          (_) => setSyncing(false),
        );
  }

  Future<void> _deleteProjectsFromDb(int userId) async {
    final projects = await DatabaseProvider().getProjects(userId);
    for (var project in projects) {
      await DatabaseProvider().deleteProject(project);
      if (project.isSynced ?? false) {}
    }
  }

  Future<void> deleteBatchesFromDb(String projectId) async {
    final batches = await DatabaseProvider().getBatches(projectId);
    for (var batch in batches) {
      await DatabaseProvider().deleteBatch(batch);
    }
  }

  Future<void> deleteTubesFromDb(String projectId) async {
    final tubes = await DatabaseProvider().findAllTubes(projectId);
    for (var tube in tubes) {
      await DatabaseProvider().deleteTube(tube);
    }
  }

  Future<void> deleteLocationsFromDb(String projectId) async {
    final locations = await DatabaseProvider().getLocations(projectId);
    for (var location in locations) {
      await DatabaseProvider().deleteLocation(location);
    }
  }

  Future<void> _setProjectsFromDb() async {
    _projects.clear();
    final userId = await SharedPrefHelper.getUserId();
    final dbProjects = await DatabaseProvider().getProjects(userId);
    _projects.addAll(dbProjects);
    _projectsStreamController.add(_projects);
    if (kDebugMode) {
      for (var project in dbProjects) {
        printLog("Db Project : ${project.toJson()}");
      }
    }
  }

  Future<void> addProject(Project project, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    if (!isConnected) {
      _addNewProjectToDb(project, false);
    } else {
      try {
        _setAddProjectLoading(true);
        final bodyMap = {
          ApiConstants.projectName: project.projectName,
          ApiConstants.contactName: project.contactName,
          ApiConstants.emailForReports: project.emailForReports,
          ApiConstants.emailForQueries: project.emailForQueries
        };
        final response = await _projectsRepository.addProject(bodyMap);
        if (response.status == ApiConstants.successCode) {
          project.projectId = response.data.projectId.toString();
          _addNewProjectToDb(project, true);
          _setAddProjectLoading(false);
          showSnackBar(context, response.message);
        } else {
          _setAddProjectLoading(false);
          if (context.mounted) {
            showSnackBar(context, response.message);
          }
        }
      } catch (e) {
        printLog(e);
        _addNewProjectToDb(project, false);
        _setAddProjectLoading(false);
      }
    }
    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  Future<void> editProject(Project project, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    if (!isConnected) {
      _updatProjectInDb(project, false);
    } else {
      try {
        _setAddProjectLoading(true);
        final bodyMap = {
          ApiConstants.projectName: project.projectName,
          ApiConstants.contactName: project.contactName,
          ApiConstants.emailForReports: project.emailForReports,
          ApiConstants.emailForQueries: project.emailForQueries,
          ApiConstants.projectId: project.projectId,
        };
        final response = await _projectsRepository.editProject(bodyMap);
        if (response.status == ApiConstants.successCode) {
          project.projectId = response.data.projectId.toString();
          _updatProjectInDb(project, true);
        } else {
          _updatProjectInDb(project, false);
          if (context.mounted) {
            showSnackBar(context, response.message);
          }
        }
      } catch (e) {
        printLog(e);
        _updatProjectInDb(project, false);
      } finally {
        _setAddProjectLoading(false);
      }
    }
  }

  Future<void> deleteProject(Project project, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    if (!isConnected) {
      _deleteExitingProjectFromDb(project, false);
    } else {
      _setAddProjectLoading(true);
      try {
        final bodyMap = {
          ApiConstants.entityName: StringConsts.apiProjects,
          ApiConstants.accessId: project.projectId,
        };
        final response = await _projectsRepository.deleteProject(bodyMap);
        if (response.status == ApiConstants.successCode) {
          _deleteExitingProjectFromDb(project, true);
        } else {
          _deleteExitingProjectFromDb(project, false);
          showSnackBar(context, response.message);
        }
      } catch (e) {
        printLog(e);
        _deleteExitingProjectFromDb(project, false);
      } finally {
        _setAddProjectLoading(false);
      }
    }
  }

  void _setAddProjectLoading(bool value) {
    _addProjectLoading = value;
    notifyListeners();
  }
}
