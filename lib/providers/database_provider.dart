import 'package:gradko_app/db/app_database.dart';
import 'package:gradko_app/db/model/batch_model.dart';
import 'package:gradko_app/db/model/location_model.dart';
import 'package:gradko_app/db/model/project.dart';
import 'package:gradko_app/db/model/tube_model.dart';

class DatabaseProvider {
  static final DatabaseProvider _instance = DatabaseProvider._internal();
  static AppDatabase? _database;

  DatabaseProvider._internal();

  factory DatabaseProvider() {
    return _instance;
  }

  Future<AppDatabase> getDatabase() async {
    _database ??=
        await $FloorAppDatabase.databaseBuilder("gradko_app.db").build();
    return _database!;
  }

  Future<void> insertProject(Project project) async {
    final database = await getDatabase();
    await database.projectDao.insertProject(project);
  }

  Future<void> updateProject(Project project) async {
    final database = await getDatabase();
    await database.projectDao.updateProject(project);
  }

  Future<void> markProjectAsUnSynced(Project project) async {
    project.isSynced = false;
    final database = await getDatabase();
    await database.projectDao.updateProject(project);
  }

  Future<void> deleteProject(Project project) async {
    final database = await getDatabase();
    await database.projectDao.deleteProject(project);
  }

  Future<List<Project>> getProjects(int userId) async {
    final database = await getDatabase();
    final projects = await database.projectDao.getAllProjects(userId);
    return projects;
  }

  Future<Project?> findProjectById(String projectId) async {
    final database = await getDatabase();
    final project = await database.projectDao.findProjectById(projectId);
    return project;
  }

  Future<Project?> findProjectByName(String projectName) async {
    final database = await getDatabase();
    final project = await database.projectDao.findProjectByName(projectName);
    return project;
  }

  Stream<List<Project>> watchProjects(int userId) async* {
    final database = await getDatabase();
    yield* database.projectDao.findAllProjects(userId);
  }

  Future<List<Project>> getAllUnSyncedProjects(int userId) async {
    final database = await getDatabase();
    final projects = await database.projectDao.getAllUnSyncedProjects(userId);
    return projects;
  }

  Future<void> insertBatch(Batch batch) async {
    final database = await getDatabase();
    await database.batchDao.insertBatch(batch);
  }

  Future<void> deleteBatch(Batch batch) async {
    final database = await getDatabase();
    await database.batchDao.deleteBatch(batch);
  }

  Future<void> updateBatch(Batch batch) async {
    final database = await getDatabase();
    await database.batchDao.updateBatch(batch);
  }

  Stream<List<Batch>> watchBatches(String? projectId) async* {
    final database = await getDatabase();
    yield* database.batchDao.findAllBatches(projectId ?? '0');
  }

  Future<List<Batch>> getBatches(String? projectId) async {
    final database = await getDatabase();
    final batches = await database.batchDao.getAllBatches(projectId ?? '0');
    return batches;
  }

  Future<Batch?> findBatchByName(String batchName,String projectId) async {
    final database = await getDatabase();
    final batch = await database.batchDao.findBatchByName(batchName,projectId);
    return batch;
  }

  Future<List<Batch>> getAllUnSyncedBatches(String? projectId) async {
    final database = await getDatabase();
    final batches =
        await database.batchDao.getAllUnSyncedBatches(projectId ?? '0');
    return batches;
  }

  Future<void> insertLocation(Location location) async {
    final database = await getDatabase();
    await database.locationDao.insertLocation(location);
  }

  Future<void> deleteLocation(Location location) async {
    final database = await getDatabase();
    await database.locationDao.deleteLocation(location);
  }

  Future<void> updateLocation(Location location) async {
    final database = await getDatabase();
    await database.locationDao.updateLocation(location);
  }

  Future<Location?> findLocationByName(String locationName,String projectId) async {
    final database = await getDatabase();
    Location? existingLocation =
        await database.locationDao.findLocationByName(locationName,projectId);
    return existingLocation;
  }

  Future<List<Location>> getLocations(String? projectId) async {
    final database = await getDatabase();
    final locations =
        await database.locationDao.getAllLocations(projectId ?? '0');
    return locations;
  }

  Future<List<Location>> getAllUnSyncedLocations(String? projectId) async {
    final database = await getDatabase();
    final locations =
        await database.locationDao.getAllUnSyncedLocations(projectId ?? '0');
    return locations;
  }

  Stream<List<Location>> watchLocations(String? projectId) async* {
    final database = await getDatabase();
    yield* database.locationDao.findAllLocations(projectId ?? '0');
  }

  Future<void> insertTube(TubeModel tube) async {
    final database = await getDatabase();
    await database.tubeDao.insertTube(tube);
  }

  Future<void> updateTube(TubeModel tube) async {
    final database = await getDatabase();
    await database.tubeDao.updateTube(tube);
  }

  Future<void> deleteTube(TubeModel tube) async {
    final database = await getDatabase();
    await database.tubeDao.deleteTube(tube);
  }

  Stream<List<TubeModel>> watchTubeByBatch(
      String batchName, String projectId) async* {
    final database = await getDatabase();
    yield* database.tubeDao.watchTubeByBatch(batchName, projectId);
  }

  Future<List<TubeModel>> findAllTubes(String batchName) async {
    final database = await getDatabase();
    final tubes = await database.tubeDao.findAllTubes(batchName);
    return tubes;
  }

  Future<List<TubeModel>> getAllUnSyncedTubes(String projectId) async {
    final database = await getDatabase();
    final tubes = await database.tubeDao.getAllUnSyncedTubes(projectId);
    return tubes;
  }

  Future<TubeModel?> findTubeByNumber(String tubeNumber) async {
    final database = await getDatabase();
    final tube = await database.tubeDao.findTubeByNumber(tubeNumber);
    return tube;
  }
}
