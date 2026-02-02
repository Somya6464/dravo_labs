import 'dart:async';
import 'package:flutter/material.dart';
import 'package:gradko_app/db/model/batch_model.dart';
import 'package:gradko_app/network/remote/api_constants.dart';
import 'package:gradko_app/network/respository/batch_repository.dart';
import 'package:gradko_app/network/viewmodel/sync_viewmodel.dart';
import 'package:gradko_app/providers/database_provider.dart';
import 'package:gradko_app/utils/connection_validator.dart';
import 'package:gradko_app/utils/extensions.dart';
import 'package:provider/provider.dart';
import '../../utils/strings.dart';

class BatchViewmodel extends ChangeNotifier {
  final _batchRepository = BatchRepository();

  final List<Batch> _batches = [];

  List<Batch> get getBatch => _batches;
  Batch? _selectedBatch;

  Batch? get getSelectedBatch => _selectedBatch;

  final StreamController<List<Batch>> _projectsStreamController = StreamController.broadcast();

  Stream<List<Batch>> get projectsStream => _projectsStreamController.stream;

  bool _addBatchLoading = false;
  bool _editBatchLoading = false;
  bool _batchEdited = false;

  bool get addBatchLoading => _addBatchLoading;
  bool get editBatchLoading => _editBatchLoading;
  bool get isBatchEdited => _batchEdited;

  /// This is where all the synchronisation along with adding and deleting if from the database happens.

  Future<void> getBatches(String projectId, BuildContext context) async {
    final isConnected = context.read<SyncViewmodel>().isConnected;
    if (!isConnected) {
      _setBatchesFromDB(projectId);
    } else {
      try {
        final bodyMap = {ApiConstants.projectId: projectId};
        final response = await _batchRepository.getBatches(bodyMap);
        if (response.status == ApiConstants.successCode) {
          final batches = response.data;
          await _deleteAllBatchesFromDB(projectId);
          for (var batch in batches) {
            batch.isSynced = true;
            await DatabaseProvider().insertBatch(batch);
          }
          _setBatchesFromDB(projectId);
        } else {
          showSnackBar(context, response.message);
        }
      } catch (e) {
        printLog(e);
        _setBatchesFromDB(projectId);
      }
    }
  }

  Future<void> deleteBatch(String projectId, Batch batch, BuildContext context) async {
    changeBatchEdited(true);
    final isConnected = await ConnectionValidator().check(context: context);
    if (!isConnected) {
      // if (context.mounted) {
      //   await context
      //       .read<ProjectsViewmodel>()
      //       .deleteLocationsFromDb(projectId);
      // }
      // if (context.mounted) {
      //   await context.read<ProjectsViewmodel>().deleteTubesFromDb(projectId);
      // }
      _deleteBatchFromDb(isSynced: false, batch: batch);
    } else {
      _setEditProjectLoading(true);
      try {
        final bodyMap = {
          ApiConstants.entityName: StringConsts.apiBatch,
          ApiConstants.accessId: batch.batchId,
        };
        final response = await _batchRepository.deleteBatch(bodyMap);
        if (response.status == ApiConstants.successCode) {
          _deleteBatchFromDb(isSynced: true, batch: batch);
        } else {
          _deleteBatchFromDb(isSynced: false, batch: batch);
          showSnackBar(context, response.message);
        }
      } catch (e) {
        printLog(e);
        _deleteBatchFromDb(isSynced: false, batch: batch);
      } finally {
        _setEditProjectLoading(false);
      }
    }
  }

  void addSelectedBatch(Batch batch) {
    _selectedBatch = batch;
    notifyListeners();
  }

  void seletedBatchNull() {
    _selectedBatch = null;
    notifyListeners();
  }

  void deleteBatchFromList(Batch batch) {
    _batches.remove(batch);
  }

  Future<void> updateBatch(String projectId, Batch batch, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    changeBatchEdited(true);
    if (!isConnected) {
      await _updateBatchFromDb(isSynced: false, batch: batch).whenComplete(() {
        addSelectedBatch(batch);
      });
    } else {
      _setEditProjectLoading(true);
      try {
        final bodyMap = {
          ApiConstants.projectId: projectId,
          ApiConstants.batchName: batch.batchName,
          ApiConstants.batchId: batch.batchId,
          ApiConstants.sorNumber: batch.sorNumber,
          ApiConstants.jobNumber: batch.jobNumber,
        };
        debugPrint("body Map of updateBatch is = $bodyMap");
        final response = await _batchRepository.updateBatch(bodyMap);
        if (response.status == ApiConstants.successCode) {
          _updateBatchFromDb(batch: batch, isSynced: true).whenComplete(() {
            addSelectedBatch(batch);
          });
        } else {
          _updateBatchFromDb(batch: batch, isSynced: false).whenComplete(() {
            addSelectedBatch(batch);
          });
          showSnackBar(context, response.message);
        }
      } catch (e) {
        printLog(e);
        _updateBatchFromDb(batch: batch, isSynced: false).whenComplete(() {
          addSelectedBatch(batch);
        });
      } finally {
        _setEditProjectLoading(false);
      }
    }
  }

  Future<void> _deleteAllBatchesFromDB(String projectId) async {
    final dbBatches = await DatabaseProvider().getBatches(projectId);
    for (var batch in dbBatches) {
      if (batch.isSynced ?? false) {
        await DatabaseProvider().deleteBatch(batch);
      }
    }
  }

  Future<void> _setBatchesFromDB(String projectId) async {
    _batches.clear();
    final dbBatches = await DatabaseProvider().getBatches(projectId);
    _batches.addAll(dbBatches);
    _projectsStreamController.add(getBatch);
  }

  Future<void> addBatch(Batch batch, BuildContext context) async {
    final isConnected = await ConnectionValidator().check(context: context);
    if (!isConnected) {
      await _addNewBatchToDb(batch, false, randomId());
    } else {
      try {
        _setAddProjectLoading(true);
        final bodyMap = {ApiConstants.batchName: batch.batchName, ApiConstants.projectId: batch.projectId, ApiConstants.sorNumber: batch.sorNumber, ApiConstants.jobNumber: batch.jobNumber};

        final response = await _batchRepository.addBatch(bodyMap);
        if (response.status == ApiConstants.successCode) {
          _addNewBatchToDb(batch, true, response.data.batchId.toString());
          _setAddProjectLoading(false);
        } else {
          _setAddProjectLoading(false);
          if (context.mounted) {
            showSnackBar(context, response.message);
          }
        }
      } catch (e) {
        printLog(e);
        await _addNewBatchToDb(batch, false, randomId());
        _setAddProjectLoading(false);
      }
    }
  }

  Future<void> _addNewBatchToDb(Batch batch, bool isSynced, String batchId) async {
    final project = await DatabaseProvider().findProjectById(batch.projectId ?? '0');
    await DatabaseProvider().markProjectAsUnSynced(project!);
    batch.isSynced = isSynced;
    batch.batchId = batchId;
    _batches.add(batch);
    _projectsStreamController.add(getBatch);
    await DatabaseProvider().insertBatch(batch);
  }

  Future<void> _deleteBatchFromDb({required Batch batch, required bool isSynced}) async {
    _setAddProjectLoading(true);
    final project = await DatabaseProvider().findProjectById(batch.projectId ?? '0');
    await DatabaseProvider().markProjectAsUnSynced(project!);
    int startIndex = _batches.indexWhere((existing) => existing.batchId == batch.batchId);
    batch.isSynced = isSynced;
    isSynced ? _batches.removeWhere((data) => data.batchId == batch.batchId) : _batches.replaceRange(startIndex, startIndex + 1, [batch]);
    _projectsStreamController.add(getBatch);
    isSynced
        ? await DatabaseProvider().deleteBatch(batch).then((_) => _setAddProjectLoading(false))
        : await DatabaseProvider().updateBatch(batch).then((_) {
            _setAddProjectLoading(false);
          });
  }

  Future<void> _updateBatchFromDb({required Batch batch, required bool isSynced}) async {
    _setAddProjectLoading(true);
    int startIndex = _batches.indexWhere((existing) => existing.batchId == batch.batchId);
    final project = await DatabaseProvider().findProjectById(batch.projectId ?? '0');
    await DatabaseProvider().markProjectAsUnSynced(project!);
    batch.isSynced = isSynced;
    if (int.tryParse(batch.batchId!) == null) {
      batch.isEdited = false;
    }
    _batches.replaceRange(startIndex, startIndex + 1, [batch]);
    _projectsStreamController.add(getBatch);
    await DatabaseProvider().updateBatch(batch).then((_) {
      _setAddProjectLoading(false);
    });
  }

  void _setAddProjectLoading(bool value) {
    _addBatchLoading = value;
    notifyListeners();
  }

  void _setEditProjectLoading(bool value) {
    _editBatchLoading = value;
    notifyListeners();
  }

  void changeBatchEdited(bool value) {
    _batchEdited = value;
    notifyListeners();
  }
}
