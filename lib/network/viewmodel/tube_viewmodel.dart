import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:gradko_app/db/model/batch_model.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/db/model/tube_model.dart';
import 'package:gradko_app/db/model/tube_type.dart';
import 'package:gradko_app/network/remote/api_constants.dart';
import 'package:gradko_app/network/respository/tube_repository.dart';
import 'package:gradko_app/network/viewmodel/sync_viewmodel.dart';
import 'package:gradko_app/providers/database_provider.dart';
import 'package:gradko_app/screens/tube_off_screen.dart';
import 'package:gradko_app/screens/tube_on_screen.dart';
import 'package:gradko_app/utils/connection_validator.dart';
import 'package:gradko_app/utils/extensions.dart';
import 'package:gradko_app/utils/strings.dart';
import 'package:provider/provider.dart';

import '../../db/model/location_model.dart';

class TubeViewmodel extends ChangeNotifier {
  final _tubeRepository = TubeRepository();

  bool _barcodeProcessing = false;

  bool get barcodeProcessing => _barcodeProcessing;

  bool _loading = false;
  bool _isTubeOff = false;

  bool get loading => _loading;

  bool get isTubeOff => _isTubeOff;

  int _selectedTubeTypeIndex = -1;

  int get selectedTubeTypeIndex => _selectedTubeTypeIndex;

  int _selectedBatchIndex = -1;
  Location? _selectedLocation;

  int get selectedBatchIndex => _selectedBatchIndex;
  Location? get getSeletedLocation => _selectedLocation;
  Batch? selectedBatch;

  TubeType? selectedTubeType;

  void selectBatch(int index, Batch batch) {
    _selectedBatchIndex = index;
    selectedBatch = batch;
    notifyListeners();
    printLog(batch.batchName);
  }

  void addLocation(Location location) {
    _selectedLocation = location;
    notifyListeners();
  }

  void changeTubeOffToTrue() {
    _isTubeOff = true;
    notifyListeners();
  }

  void changeTubeOffToFalse() {
    _isTubeOff = false;
  }

  void deleteLocation() {
    _selectedLocation = null;
    notifyListeners();
  }

  void selectTubeType(int index, TubeType tubeType) {
    _selectedTubeTypeIndex = index;
    selectedTubeType = tubeType;
    notifyListeners();
  }

  void clearData() {
    _selectedBatchIndex = -1;
    _selectedTubeTypeIndex = -1;
    selectedBatch = null;
  }
  // Future<void> updateTube(TubeModel tube, BuildContext context) async {
  //   _setLoading(true);
  //   final isConnected = await ConnectionValidator().check();
  //   if(!isConnected ){
  //     await _updateTubeInDb(tube, false);
  //   }
  // }

  Future<void> addTube(TubeModel tube, BuildContext context) async {
    _setLoading(true);
    final isConnected = await ConnectionValidator().check(context: context);
    if (!isConnected) {
      await _addTubeToDb(tube, false);
    } else {
      try {
        final bodyMap = {
          ApiConstants.projectId: tube.projectId,
          ApiConstants.tubeNumber: tube.tubeNumber,
          ApiConstants.timeOn: tube.timeOn,
          ApiConstants.dateOn: tube.dateOn,
          ApiConstants.timeOff: tube.timeOff,
          ApiConstants.dateOff: tube.dateOff,
          ApiConstants.tubeType: tube.tubeType,
          ApiConstants.onNotes: tube.onNotes,
          ApiConstants.offNotes: tube.offNotes,
          ApiConstants.batchName: tube.batchName,
          ApiConstants.locationName: tube.locationName,
          ApiConstants.tubeStatus: tube.tubeStatus
        };
        final response = await _tubeRepository.addTube(bodyMap);
        if (response.status == ApiConstants.successCode) {
          tube.tubeId = response.data.tubeId.toString();
          await _addTubeToDb(tube, true);
        } else {
          if (context.mounted) {
            showSnackBar(context, response.message);
          }
        }
      } catch (e) {
        printLog(e);
        await _addTubeToDb(tube, false);
      } finally {
        _setLoading(false);
      }
    }
  }

  Future<void> _addTubeToDb(TubeModel tube, bool isSynced) async {
    final project = await DatabaseProvider().findProjectById(tube.projectId ?? '0');
    await DatabaseProvider().markProjectAsUnSynced(project!);
    tube.isSynced = isSynced;
    await DatabaseProvider().insertTube(tube);
  }

  void _setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<void> getTubes(Project project, BuildContext context) async {
    final isConnected = context.read<SyncViewmodel>().isConnected;
    if (!isConnected) {
      _setLoading(false);
    } else {
      try {
        _setLoading(true);
        final bodyMap = {ApiConstants.projectId: project.projectId};
        final response = await _tubeRepository.getTubes(bodyMap);
        if (response.status == ApiConstants.successCode) {
          printLog("Tubes response : ${response.toJson()}");
          final tubes = response.data;
          if (tubes != null && tubes.isNotEmpty) {
            await _deleteTubesFromDb(project);
            for (var tube in tubes) {
              tube.isSynced = true;
              await DatabaseProvider().insertTube(tube);
            }
          }
        }
      } catch (e) {
        printLog("${e}Tubes Error");
        showSnackBar(context, e.toString());
        _setLoading(false);
      } finally {
        _setLoading(false);
      }
    }
  }

  Future<void> _deleteTubesFromDb(Project project) async {
    final tubesInDb = await DatabaseProvider().findAllTubes(project.projectId!);
    for (var tube in tubesInDb) {
      if (tube.isSynced ?? false) {
        await DatabaseProvider().deleteTube(tube);
      }
    }
  }

  Future<void> _deleteTubeInDb(TubeModel tube, bool isSynced) async {
    final project = await DatabaseProvider().findProjectById(tube.projectId ?? '0');
    await DatabaseProvider().markProjectAsUnSynced(project!);
    tube.isSynced = isSynced;
    isSynced ? await DatabaseProvider().deleteTube(tube) : await DatabaseProvider().updateTube(tube);
  }

  Future<void> updateTube(TubeModel tube, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    if (!isConnected) {
      await _updateTubeInDb(tube, false);
    } else {
      _setLoading(true);
      try {
        final bodyMap = {
          ApiConstants.projectId: tube.projectId,
          ApiConstants.tubeNumber: tube.tubeNumber,
          ApiConstants.timeOn: tube.timeOn,
          ApiConstants.dateOn: tube.dateOn,
          ApiConstants.timeOff: tube.timeOff,
          ApiConstants.dateOff: tube.dateOff,
          ApiConstants.tubeType: tube.tubeType,
          ApiConstants.onNotes: tube.onNotes,
          ApiConstants.offNotes: tube.offNotes,
          ApiConstants.missingNotes: tube.missingNotes,
          ApiConstants.batchName: tube.batchName,
          ApiConstants.locationName: tube.locationName,
          ApiConstants.tubeStatus: tube.tubeStatus
        };
        printLog(bodyMap);
        final response = await _tubeRepository.updateTube(bodyMap);
        if (response.status == ApiConstants.successCode) {
          await _updateTubeInDb(tube, true);
        } else {
          await _updateTubeInDb(tube, false);
        }
      } catch (e) {
        printLog(e);
        await _updateTubeInDb(tube, false);
      } finally {
        _setLoading(false);
      }
    }
  }

  Future<void> editTube(TubeModel tube, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    if (!isConnected) {
      await _updateTubeInDb(tube, false);
    } else {
      _setLoading(true);
      try {
        final bodyMap = {
          ApiConstants.projectId: tube.projectId,
          ApiConstants.tubeId: tube.tubeId,
          ApiConstants.tubeNumber: tube.tubeNumber,
          ApiConstants.timeOn: tube.timeOn,
          ApiConstants.dateOn: tube.dateOn,
          ApiConstants.timeOff: tube.timeOff,
          ApiConstants.dateOff: tube.dateOff,
          ApiConstants.tubeType: tube.tubeType,
          ApiConstants.onNotes: tube.onNotes,
          ApiConstants.offNotes: tube.offNotes,
          ApiConstants.missingNotes: tube.missingNotes,
          ApiConstants.batchName: tube.batchName,
          ApiConstants.locationName: tube.locationName,
          ApiConstants.tubeStatus: tube.tubeStatus,
        };
        printLog("body map is = ${jsonEncode(bodyMap)}");
        final response = await _tubeRepository.editTube(bodyMap);
        if (response.status == ApiConstants.successCode) {
          tube.tubeId = response.data!.tubeId.toString();
          await _updateTubeInDb(tube, true);
        } else {
          await _updateTubeInDb(tube, false);
        }
      } catch (e) {
        printLog(e);
        await _updateTubeInDb(tube, false);
      } finally {
        _setLoading(false);
      }
    }
  }

  Future<void> deleteTube(TubeModel tube, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    if (!isConnected) {
      await _deleteTubeInDb(tube, false);
    } else {
      _setLoading(true);
      try {
        final bodyMap = {
          ApiConstants.entityName: StringConsts.apiTubes,
          ApiConstants.accessId: tube.tubeId,
          ApiConstants.isDeleted: tube.isDeleted,
          ApiConstants.isEdited: tube.isEdited,
        };
        printLog(bodyMap);
        final response = await _tubeRepository.deleteTube(bodyMap);
        if (response.status == ApiConstants.successCode) {
          await _deleteTubeInDb(tube, true);
        } else {
          await _deleteTubeInDb(tube, false);
        }
      } catch (e) {
        printLog(e);
        await _deleteTubeInDb(tube, false);
      } finally {
        _setLoading(false);
      }
    }
  }

  Future<void> _updateTubeInDb(TubeModel tube, bool isSynced) async {
    final project = await DatabaseProvider().findProjectById(tube.projectId ?? '0');
    await DatabaseProvider().markProjectAsUnSynced(project!);
    tube.isSynced = isSynced;
    if (int.tryParse(tube.tubeId!) == null) {
      tube.isEdited = false;
    }
    await DatabaseProvider().updateTube(tube);
  }

  Future<void> checkTubeStatus(Project project, String tubeNumber, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    if (!isConnected && context.mounted) {
      await _processOfflineTubeValidation(project, tubeNumber, context);
    } else {
      try {
        _setLoading(true);
        final bodyMap = {ApiConstants.projectId: project.projectId, ApiConstants.tubeNumber: tubeNumber};

        final response = await _tubeRepository.checkTubeStatus(bodyMap);
        if (response.status == ApiConstants.successCode && context.mounted) {
          final data = response.data;
          if (data == null) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ChangeNotifierProvider(
                          create: (_) => TubeViewmodel(),
                          child: TubeOnScreen(project: project, code: tubeNumber),
                        ))).then((value) {
              if (context.mounted) {
                Navigator.of(context).pop();
              }
            });
          } else {
            if (data.tubeStatus == TubeStatus.timeOff) {
              showSnackBar(context, StringConsts.thisTubeIsAlreadyCompleted);
            } else if (data.tubeStatus == TubeStatus.missing) {
              showSnackBar(context, StringConsts.thisTubeIsMissing);
            } else {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => ChangeNotifierProvider(
                            create: (_) => TubeViewmodel(),
                            child: TubeOffScreen(code: tubeNumber, tube: data),
                          ))).then((value) {
                Navigator.of(context).pop();
              });
            }
          }
        } else {
          if (context.mounted) {
            showSnackBar(context, response.message);
          }
        }
      } catch (e) {
        printLog(e);
        if (context.mounted) {
          _processOfflineTubeValidation(project, tubeNumber, context);
        }
      } finally {
        _setLoading(false);
      }
    }
  }

  Future<void> _processOfflineTubeValidation(Project project, String tubeNumber, BuildContext context) async {
    final existingTube = await _isTubeAvailableInDb(tubeNumber);
    if (existingTube != null && context.mounted) {
      if (existingTube.tubeStatus == TubeStatus.timeOn) {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => ChangeNotifierProvider(
                      create: (_) => TubeViewmodel(),
                      child: TubeOffScreen(
                        code: tubeNumber,
                        tube: existingTube,
                      ),
                    ))).then((value) {
          if (context.mounted) {
            Navigator.of(context).pop();
          }
        });
      } else if (existingTube.tubeStatus == TubeStatus.timeOff) {
        showSnackBar(context, StringConsts.thisTubeIsAlreadyCompleted);
      } else if (existingTube.tubeStatus == TubeStatus.missing) {
        showSnackBar(context, StringConsts.thisTubeIsMissing);
      }
    } else {
      if (context.mounted) {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => ChangeNotifierProvider(
                      create: (_) => TubeViewmodel(),
                      child: TubeOnScreen(project: project, code: tubeNumber),
                    ))).then((value) {
          if (context.mounted) {
            Navigator.of(context).pop();
          }
        });
      }
    }
  }

  Future<TubeModel?> _isTubeAvailableInDb(String tubeNumber) async {
    final tubeInDb = await DatabaseProvider().findTubeByNumber(tubeNumber);
    return tubeInDb;
  }

  void setBarcodeProcessing() {
    _barcodeProcessing = true;
    notifyListeners();

    Future.delayed(const Duration(seconds: 2), () {
      _barcodeProcessing = false;
      notifyListeners();
    });
  }

  Future<void> generateSubmissionReport(Project project, String additionalEmails, BuildContext context, Batch batch) async {
    final isConnected = await ConnectionValidator().check(context: context);
    if (!isConnected) {
      if (context.mounted) {
        Navigator.of(context).pop();
        showSubmissionSheetSnackBar(context, StringConsts.noInternetMsg);
        return;
      }
    } else {
      _setLoading(true);
      try {
        final bodyMap = {
          ApiConstants.projectId: project.projectId,
          ApiConstants.additionalEmails: additionalEmails,
          ApiConstants.batchId: batch.batchId
        };
        final response = await _tubeRepository.generateSubmissionReport(bodyMap);
        if (response.status == ApiConstants.successCode) {
          if (context.mounted) {
            Navigator.of(context).pop();
            showSubmissionSheetSnackBar(context, response.message);
          }
        } else {
          if (context.mounted) {
            Navigator.of(context).pop();
            showSubmissionSheetSnackBar(context, response.message);
          }
        }
      } catch (e) {
        if (context.mounted) {
          Navigator.of(context).pop();
          showSubmissionSheetSnackBar(context, e.toString());
        }
      } finally {
        _setLoading(false);
      }
    }
  }

  Future<void> shareReport(Project project, String userEmail, BuildContext context, Batch batch) async {
    final isConnected = await ConnectionValidator().check(context: context);
    if (!isConnected) {
      if (context.mounted) {
        Navigator.of(context).pop();
        showSubmissionSheetSnackBar(context, StringConsts.noInternetMsg);
        return;
      }
    } else {
      _setLoading(true);
      try {
        final bodyMap = {
          ApiConstants.projectId: project.projectId,
          ApiConstants.userEmail: userEmail,
          ApiConstants.batchId: batch.batchId,
        };
        final response = await _tubeRepository.shareReport(bodyMap);
        if (response.status == ApiConstants.successCode) {
          if (context.mounted) {
            Navigator.of(context).pop();
            showSubmissionSheetSnackBar(context, response.message);
          }
        } else {
          if (context.mounted) {
            Navigator.of(context).pop();
            showSubmissionSheetSnackBar(context, response.message);
          }
        }
      } catch (e) {
        if (context.mounted) {
          Navigator.of(context).pop();
          showSubmissionSheetSnackBar(context, e.toString());
        }
      } finally {
        _setLoading(false);
      }
    }
  }
}
