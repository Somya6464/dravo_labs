// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $AppDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $AppDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<AppDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorAppDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract databaseBuilder(String name) =>
      _$AppDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$AppDatabaseBuilder(null);
}

class _$AppDatabaseBuilder implements $AppDatabaseBuilderContract {
  _$AppDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $AppDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<AppDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$AppDatabase();
    database.database = await database.open(
      path,
      _migrations,
      _callback,
    );
    return database;
  }
}

class _$AppDatabase extends AppDatabase {
  _$AppDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  BatchDao? _batchDaoInstance;

  LocationDao? _locationDaoInstance;

  ProjectDao? _projectDaoInstance;

  TubeDao? _tubeDaoInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 1,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON');
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        await MigrationAdapter.runMigrations(
            database, startVersion, endVersion, migrations);

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `location` (`locationId` TEXT, `projectId` TEXT, `locationName` TEXT NOT NULL, `status` INTEGER, `createdAt` TEXT, `updatedAt` TEXT, `isSynced` INTEGER NOT NULL, `isEdited` INTEGER, `isDeleted` INTEGER, PRIMARY KEY (`locationId`))');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `batch` (`batchId` TEXT, `projectId` TEXT, `batchName` TEXT NOT NULL, `sorNumber` TEXT NOT NULL, `jobNumber` TEXT, `createdAt` TEXT, `updatedAt` TEXT, `isSynced` INTEGER, `isEdited` INTEGER, `isDeleted` INTEGER, PRIMARY KEY (`batchId`))');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `project` (`projectId` TEXT, `userId` INTEGER, `projectName` TEXT, `contactName` TEXT, `emailForReports` TEXT, `emailForQueries` TEXT, `createdAt` TEXT, `updatedAt` TEXT, `projectAccessId` TEXT, `isSynced` INTEGER, `isEdited` INTEGER, `isDeleted` INTEGER, PRIMARY KEY (`projectId`))');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `tube` (`tubeId` TEXT, `tubeType` TEXT, `tubeNumber` TEXT, `dateOn` TEXT, `timeOn` TEXT, `dateOff` TEXT, `timeOff` TEXT, `onNotes` TEXT, `offNotes` TEXT, `tubeStatus` TEXT, `missingNotes` TEXT, `isSynced` INTEGER, `projectId` TEXT, `batchName` TEXT, `locationName` TEXT, `createdAt` TEXT, `updatedAt` TEXT, `isEdited` INTEGER, `isDeleted` INTEGER, PRIMARY KEY (`tubeId`))');

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  BatchDao get batchDao {
    return _batchDaoInstance ??= _$BatchDao(database, changeListener);
  }

  @override
  LocationDao get locationDao {
    return _locationDaoInstance ??= _$LocationDao(database, changeListener);
  }

  @override
  ProjectDao get projectDao {
    return _projectDaoInstance ??= _$ProjectDao(database, changeListener);
  }

  @override
  TubeDao get tubeDao {
    return _tubeDaoInstance ??= _$TubeDao(database, changeListener);
  }
}

class _$BatchDao extends BatchDao {
  _$BatchDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database, changeListener),
        _batchInsertionAdapter = InsertionAdapter(
            database,
            'batch',
            (Batch item) => <String, Object?>{
                  'batchId': item.batchId,
                  'projectId': item.projectId,
                  'batchName': item.batchName,
                  'sorNumber': item.sorNumber,
                  'jobNumber': item.jobNumber,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt,
                  'isSynced':
                      item.isSynced == null ? null : (item.isSynced! ? 1 : 0),
                  'isEdited':
                      item.isEdited == null ? null : (item.isEdited! ? 1 : 0),
                  'isDeleted':
                      item.isDeleted == null ? null : (item.isDeleted! ? 1 : 0)
                },
            changeListener),
        _batchUpdateAdapter = UpdateAdapter(
            database,
            'batch',
            ['batchId'],
            (Batch item) => <String, Object?>{
                  'batchId': item.batchId,
                  'projectId': item.projectId,
                  'batchName': item.batchName,
                  'sorNumber': item.sorNumber,
                  'jobNumber': item.jobNumber,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt,
                  'isSynced':
                      item.isSynced == null ? null : (item.isSynced! ? 1 : 0),
                  'isEdited':
                      item.isEdited == null ? null : (item.isEdited! ? 1 : 0),
                  'isDeleted':
                      item.isDeleted == null ? null : (item.isDeleted! ? 1 : 0)
                },
            changeListener),
        _batchDeletionAdapter = DeletionAdapter(
            database,
            'batch',
            ['batchId'],
            (Batch item) => <String, Object?>{
                  'batchId': item.batchId,
                  'projectId': item.projectId,
                  'batchName': item.batchName,
                  'sorNumber': item.sorNumber,
                  'jobNumber': item.jobNumber,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt,
                  'isSynced':
                      item.isSynced == null ? null : (item.isSynced! ? 1 : 0),
                  'isEdited':
                      item.isEdited == null ? null : (item.isEdited! ? 1 : 0),
                  'isDeleted':
                      item.isDeleted == null ? null : (item.isDeleted! ? 1 : 0)
                },
            changeListener);

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Batch> _batchInsertionAdapter;

  final UpdateAdapter<Batch> _batchUpdateAdapter;

  final DeletionAdapter<Batch> _batchDeletionAdapter;

  @override
  Stream<List<Batch>> findAllBatches(String projectId) {
    return _queryAdapter.queryListStream(
        'SELECT * FROM batch WHERE projectId = ?1',
        mapper: (Map<String, Object?> row) => Batch(
            batchId: row['batchId'] as String?,
            projectId: row['projectId'] as String?,
            batchName: row['batchName'] as String,
            sorNumber: row['sorNumber'] as String,
            jobNumber: row['jobNumber'] as String?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?,
            isSynced:
                row['isSynced'] == null ? null : (row['isSynced'] as int) != 0,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0),
        arguments: [projectId],
        queryableName: 'batch',
        isView: false);
  }

  @override
  Future<List<Batch>> getAllBatches(String projectId) async {
    return _queryAdapter.queryList('SELECT * FROM batch WHERE projectId = ?1',
        mapper: (Map<String, Object?> row) => Batch(
            batchId: row['batchId'] as String?,
            projectId: row['projectId'] as String?,
            batchName: row['batchName'] as String,
            sorNumber: row['sorNumber'] as String,
            jobNumber: row['jobNumber'] as String?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?,
            isSynced:
                row['isSynced'] == null ? null : (row['isSynced'] as int) != 0,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0),
        arguments: [projectId]);
  }

  @override
  Future<List<Batch>> getAllUnSyncedBatches(String projectId) async {
    return _queryAdapter.queryList(
        'SELECT * FROM batch WHERE projectId = ?1 AND isSynced = 0',
        mapper: (Map<String, Object?> row) => Batch(
            batchId: row['batchId'] as String?,
            projectId: row['projectId'] as String?,
            batchName: row['batchName'] as String,
            sorNumber: row['sorNumber'] as String,
            jobNumber: row['jobNumber'] as String?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?,
            isSynced:
                row['isSynced'] == null ? null : (row['isSynced'] as int) != 0,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0),
        arguments: [projectId]);
  }

  @override
  Future<Batch?> findBatchByName(
    String batchName,
    String projectId,
  ) async {
    return _queryAdapter.query(
        'SELECT * FROM batch WHERE batchName = ?1 AND projectId = ?2',
        mapper: (Map<String, Object?> row) => Batch(
            batchId: row['batchId'] as String?,
            projectId: row['projectId'] as String?,
            batchName: row['batchName'] as String,
            sorNumber: row['sorNumber'] as String,
            jobNumber: row['jobNumber'] as String?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?,
            isSynced:
                row['isSynced'] == null ? null : (row['isSynced'] as int) != 0,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0),
        arguments: [batchName, projectId]);
  }

  @override
  Future<void> insertBatch(Batch batch) async {
    await _batchInsertionAdapter.insert(batch, OnConflictStrategy.replace);
  }

  @override
  Future<void> updateBatch(Batch batch) async {
    await _batchUpdateAdapter.update(batch, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteBatch(Batch batch) async {
    await _batchDeletionAdapter.delete(batch);
  }
}

class _$LocationDao extends LocationDao {
  _$LocationDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database, changeListener),
        _locationInsertionAdapter = InsertionAdapter(
            database,
            'location',
            (Location item) => <String, Object?>{
                  'locationId': item.locationId,
                  'projectId': item.projectId,
                  'locationName': item.locationName,
                  'status': item.status,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt,
                  'isSynced': item.isSynced ? 1 : 0,
                  'isEdited':
                      item.isEdited == null ? null : (item.isEdited! ? 1 : 0),
                  'isDeleted':
                      item.isDeleted == null ? null : (item.isDeleted! ? 1 : 0)
                },
            changeListener),
        _locationUpdateAdapter = UpdateAdapter(
            database,
            'location',
            ['locationId'],
            (Location item) => <String, Object?>{
                  'locationId': item.locationId,
                  'projectId': item.projectId,
                  'locationName': item.locationName,
                  'status': item.status,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt,
                  'isSynced': item.isSynced ? 1 : 0,
                  'isEdited':
                      item.isEdited == null ? null : (item.isEdited! ? 1 : 0),
                  'isDeleted':
                      item.isDeleted == null ? null : (item.isDeleted! ? 1 : 0)
                },
            changeListener),
        _locationDeletionAdapter = DeletionAdapter(
            database,
            'location',
            ['locationId'],
            (Location item) => <String, Object?>{
                  'locationId': item.locationId,
                  'projectId': item.projectId,
                  'locationName': item.locationName,
                  'status': item.status,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt,
                  'isSynced': item.isSynced ? 1 : 0,
                  'isEdited':
                      item.isEdited == null ? null : (item.isEdited! ? 1 : 0),
                  'isDeleted':
                      item.isDeleted == null ? null : (item.isDeleted! ? 1 : 0)
                },
            changeListener);

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Location> _locationInsertionAdapter;

  final UpdateAdapter<Location> _locationUpdateAdapter;

  final DeletionAdapter<Location> _locationDeletionAdapter;

  @override
  Stream<List<Location>> findAllLocations(String projectId) {
    return _queryAdapter.queryListStream(
        'SELECT * FROM location WHERE projectId = ?1 ORDER BY locationName ASC',
        mapper: (Map<String, Object?> row) => Location(
            locationId: row['locationId'] as String?,
            projectId: row['projectId'] as String?,
            locationName: row['locationName'] as String,
            status: row['status'] as int?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0,
            isSynced: (row['isSynced'] as int) != 0),
        arguments: [projectId],
        queryableName: 'location',
        isView: false);
  }

  @override
  Future<List<Location>> getAllLocations(String projectId) async {
    return _queryAdapter.queryList(
        'SELECT * FROM location WHERE projectId = ?1 ORDER BY locationName ASC',
        mapper: (Map<String, Object?> row) => Location(
            locationId: row['locationId'] as String?,
            projectId: row['projectId'] as String?,
            locationName: row['locationName'] as String,
            status: row['status'] as int?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0,
            isSynced: (row['isSynced'] as int) != 0),
        arguments: [projectId]);
  }

  @override
  Future<List<Location>> getAllUnSyncedLocations(String projectId) async {
    return _queryAdapter.queryList(
        'SELECT * FROM location WHERE projectId = ?1 AND isSynced = 0',
        mapper: (Map<String, Object?> row) => Location(
            locationId: row['locationId'] as String?,
            projectId: row['projectId'] as String?,
            locationName: row['locationName'] as String,
            status: row['status'] as int?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0,
            isSynced: (row['isSynced'] as int) != 0),
        arguments: [projectId]);
  }

  @override
  Future<Location?> findLocationByName(
    String locationName,
    String projectId,
  ) async {
    return _queryAdapter.query(
        'SELECT * FROM location WHERE locationName = ?1 AND projectId = ?2',
        mapper: (Map<String, Object?> row) => Location(
            locationId: row['locationId'] as String?,
            projectId: row['projectId'] as String?,
            locationName: row['locationName'] as String,
            status: row['status'] as int?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0,
            isSynced: (row['isSynced'] as int) != 0),
        arguments: [locationName, projectId]);
  }

  @override
  Future<void> insertLocation(Location location) async {
    await _locationInsertionAdapter.insert(location, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateLocation(Location location) async {
    await _locationUpdateAdapter.update(location, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteLocation(Location location) async {
    await _locationDeletionAdapter.delete(location);
  }
}

class _$ProjectDao extends ProjectDao {
  _$ProjectDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database, changeListener),
        _projectInsertionAdapter = InsertionAdapter(
            database,
            'project',
            (Project item) => <String, Object?>{
                  'projectId': item.projectId,
                  'userId': item.userId,
                  'projectName': item.projectName,
                  'contactName': item.contactName,
                  'emailForReports': item.emailForReports,
                  'emailForQueries': item.emailForQueries,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt,
                  'projectAccessId': item.projectAccessId,
                  'isSynced':
                      item.isSynced == null ? null : (item.isSynced! ? 1 : 0),
                  'isEdited':
                      item.isEdited == null ? null : (item.isEdited! ? 1 : 0),
                  'isDeleted':
                      item.isDeleted == null ? null : (item.isDeleted! ? 1 : 0)
                },
            changeListener),
        _projectUpdateAdapter = UpdateAdapter(
            database,
            'project',
            ['projectId'],
            (Project item) => <String, Object?>{
                  'projectId': item.projectId,
                  'userId': item.userId,
                  'projectName': item.projectName,
                  'contactName': item.contactName,
                  'emailForReports': item.emailForReports,
                  'emailForQueries': item.emailForQueries,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt,
                  'projectAccessId': item.projectAccessId,
                  'isSynced':
                      item.isSynced == null ? null : (item.isSynced! ? 1 : 0),
                  'isEdited':
                      item.isEdited == null ? null : (item.isEdited! ? 1 : 0),
                  'isDeleted':
                      item.isDeleted == null ? null : (item.isDeleted! ? 1 : 0)
                },
            changeListener),
        _projectDeletionAdapter = DeletionAdapter(
            database,
            'project',
            ['projectId'],
            (Project item) => <String, Object?>{
                  'projectId': item.projectId,
                  'userId': item.userId,
                  'projectName': item.projectName,
                  'contactName': item.contactName,
                  'emailForReports': item.emailForReports,
                  'emailForQueries': item.emailForQueries,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt,
                  'projectAccessId': item.projectAccessId,
                  'isSynced':
                      item.isSynced == null ? null : (item.isSynced! ? 1 : 0),
                  'isEdited':
                      item.isEdited == null ? null : (item.isEdited! ? 1 : 0),
                  'isDeleted':
                      item.isDeleted == null ? null : (item.isDeleted! ? 1 : 0)
                },
            changeListener);

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Project> _projectInsertionAdapter;

  final UpdateAdapter<Project> _projectUpdateAdapter;

  final DeletionAdapter<Project> _projectDeletionAdapter;

  @override
  Stream<List<Project>> findAllProjects(int userId) {
    return _queryAdapter.queryListStream(
        'SELECT * FROM project WHERE userId = ?1 ORDER BY createdAt ACS',
        mapper: (Map<String, Object?> row) => Project(
            projectId: row['projectId'] as String?,
            userId: row['userId'] as int?,
            projectName: row['projectName'] as String?,
            contactName: row['contactName'] as String?,
            emailForReports: row['emailForReports'] as String?,
            emailForQueries: row['emailForQueries'] as String?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?,
            projectAccessId: row['projectAccessId'] as String?,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isSynced:
                row['isSynced'] == null ? null : (row['isSynced'] as int) != 0),
        arguments: [userId],
        queryableName: 'project',
        isView: false);
  }

  @override
  Future<List<Project>> getAllProjects(int userId) async {
    return _queryAdapter.queryList(
        'SELECT * FROM project WHERE userId = ?1 ORDER BY createdAt DESC',
        mapper: (Map<String, Object?> row) => Project(
            projectId: row['projectId'] as String?,
            userId: row['userId'] as int?,
            projectName: row['projectName'] as String?,
            contactName: row['contactName'] as String?,
            emailForReports: row['emailForReports'] as String?,
            emailForQueries: row['emailForQueries'] as String?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?,
            projectAccessId: row['projectAccessId'] as String?,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isSynced:
                row['isSynced'] == null ? null : (row['isSynced'] as int) != 0),
        arguments: [userId]);
  }

  @override
  Future<Project?> findProjectById(String projectId) async {
    return _queryAdapter.query('SELECT * FROM project WHERE projectId = ?1',
        mapper: (Map<String, Object?> row) => Project(
            projectId: row['projectId'] as String?,
            userId: row['userId'] as int?,
            projectName: row['projectName'] as String?,
            contactName: row['contactName'] as String?,
            emailForReports: row['emailForReports'] as String?,
            emailForQueries: row['emailForQueries'] as String?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?,
            projectAccessId: row['projectAccessId'] as String?,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isSynced:
                row['isSynced'] == null ? null : (row['isSynced'] as int) != 0),
        arguments: [projectId]);
  }

  @override
  Future<Project?> findProjectByName(String projectName) async {
    return _queryAdapter.query('SELECT * FROM project WHERE projectName = ?1',
        mapper: (Map<String, Object?> row) => Project(
            projectId: row['projectId'] as String?,
            userId: row['userId'] as int?,
            projectName: row['projectName'] as String?,
            contactName: row['contactName'] as String?,
            emailForReports: row['emailForReports'] as String?,
            emailForQueries: row['emailForQueries'] as String?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?,
            projectAccessId: row['projectAccessId'] as String?,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isSynced:
                row['isSynced'] == null ? null : (row['isSynced'] as int) != 0),
        arguments: [projectName]);
  }

  @override
  Future<List<Project>> getAllUnSyncedProjects(int userId) async {
    return _queryAdapter.queryList(
        'SELECT * FROM project WHERE userId = ?1 AND isSynced = 0',
        mapper: (Map<String, Object?> row) => Project(
            projectId: row['projectId'] as String?,
            userId: row['userId'] as int?,
            projectName: row['projectName'] as String?,
            contactName: row['contactName'] as String?,
            emailForReports: row['emailForReports'] as String?,
            emailForQueries: row['emailForQueries'] as String?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?,
            projectAccessId: row['projectAccessId'] as String?,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isSynced:
                row['isSynced'] == null ? null : (row['isSynced'] as int) != 0),
        arguments: [userId]);
  }

  @override
  Future<void> insertProject(Project project) async {
    await _projectInsertionAdapter.insert(project, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateProject(Project project) async {
    await _projectUpdateAdapter.update(project, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteProject(Project project) async {
    await _projectDeletionAdapter.delete(project);
  }
}

class _$TubeDao extends TubeDao {
  _$TubeDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database, changeListener),
        _tubeModelInsertionAdapter = InsertionAdapter(
            database,
            'tube',
            (TubeModel item) => <String, Object?>{
                  'tubeId': item.tubeId,
                  'tubeType': item.tubeType,
                  'tubeNumber': item.tubeNumber,
                  'dateOn': item.dateOn,
                  'timeOn': item.timeOn,
                  'dateOff': item.dateOff,
                  'timeOff': item.timeOff,
                  'onNotes': item.onNotes,
                  'offNotes': item.offNotes,
                  'tubeStatus': item.tubeStatus,
                  'missingNotes': item.missingNotes,
                  'isSynced':
                      item.isSynced == null ? null : (item.isSynced! ? 1 : 0),
                  'projectId': item.projectId,
                  'batchName': item.batchName,
                  'locationName': item.locationName,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt,
                  'isEdited':
                      item.isEdited == null ? null : (item.isEdited! ? 1 : 0),
                  'isDeleted':
                      item.isDeleted == null ? null : (item.isDeleted! ? 1 : 0)
                },
            changeListener),
        _tubeModelUpdateAdapter = UpdateAdapter(
            database,
            'tube',
            ['tubeId'],
            (TubeModel item) => <String, Object?>{
                  'tubeId': item.tubeId,
                  'tubeType': item.tubeType,
                  'tubeNumber': item.tubeNumber,
                  'dateOn': item.dateOn,
                  'timeOn': item.timeOn,
                  'dateOff': item.dateOff,
                  'timeOff': item.timeOff,
                  'onNotes': item.onNotes,
                  'offNotes': item.offNotes,
                  'tubeStatus': item.tubeStatus,
                  'missingNotes': item.missingNotes,
                  'isSynced':
                      item.isSynced == null ? null : (item.isSynced! ? 1 : 0),
                  'projectId': item.projectId,
                  'batchName': item.batchName,
                  'locationName': item.locationName,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt,
                  'isEdited':
                      item.isEdited == null ? null : (item.isEdited! ? 1 : 0),
                  'isDeleted':
                      item.isDeleted == null ? null : (item.isDeleted! ? 1 : 0)
                },
            changeListener),
        _tubeModelDeletionAdapter = DeletionAdapter(
            database,
            'tube',
            ['tubeId'],
            (TubeModel item) => <String, Object?>{
                  'tubeId': item.tubeId,
                  'tubeType': item.tubeType,
                  'tubeNumber': item.tubeNumber,
                  'dateOn': item.dateOn,
                  'timeOn': item.timeOn,
                  'dateOff': item.dateOff,
                  'timeOff': item.timeOff,
                  'onNotes': item.onNotes,
                  'offNotes': item.offNotes,
                  'tubeStatus': item.tubeStatus,
                  'missingNotes': item.missingNotes,
                  'isSynced':
                      item.isSynced == null ? null : (item.isSynced! ? 1 : 0),
                  'projectId': item.projectId,
                  'batchName': item.batchName,
                  'locationName': item.locationName,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt,
                  'isEdited':
                      item.isEdited == null ? null : (item.isEdited! ? 1 : 0),
                  'isDeleted':
                      item.isDeleted == null ? null : (item.isDeleted! ? 1 : 0)
                },
            changeListener);

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<TubeModel> _tubeModelInsertionAdapter;

  final UpdateAdapter<TubeModel> _tubeModelUpdateAdapter;

  final DeletionAdapter<TubeModel> _tubeModelDeletionAdapter;

  @override
  Stream<List<TubeModel>> watchTubeByBatch(
    String batchName,
    String projectId,
  ) {
    return _queryAdapter.queryListStream(
        'SELECT * FROM tube WHERE batchName = ?1 AND projectId = ?2',
        mapper: (Map<String, Object?> row) => TubeModel(
            tubeId: row['tubeId'] as String?,
            tubeType: row['tubeType'] as String?,
            tubeNumber: row['tubeNumber'] as String?,
            dateOn: row['dateOn'] as String?,
            timeOn: row['timeOn'] as String?,
            dateOff: row['dateOff'] as String?,
            timeOff: row['timeOff'] as String?,
            onNotes: row['onNotes'] as String?,
            offNotes: row['offNotes'] as String?,
            tubeStatus: row['tubeStatus'] as String?,
            missingNotes: row['missingNotes'] as String?,
            isSynced:
                row['isSynced'] == null ? null : (row['isSynced'] as int) != 0,
            projectId: row['projectId'] as String?,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0,
            batchName: row['batchName'] as String?,
            locationName: row['locationName'] as String?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?),
        arguments: [batchName, projectId],
        queryableName: 'tube',
        isView: false);
  }

  @override
  Future<List<TubeModel>> findAllTubes(String projectId) async {
    return _queryAdapter.queryList('SELECT * FROM tube WHERE projectId = ?1',
        mapper: (Map<String, Object?> row) => TubeModel(
            tubeId: row['tubeId'] as String?,
            tubeType: row['tubeType'] as String?,
            tubeNumber: row['tubeNumber'] as String?,
            dateOn: row['dateOn'] as String?,
            timeOn: row['timeOn'] as String?,
            dateOff: row['dateOff'] as String?,
            timeOff: row['timeOff'] as String?,
            onNotes: row['onNotes'] as String?,
            offNotes: row['offNotes'] as String?,
            tubeStatus: row['tubeStatus'] as String?,
            missingNotes: row['missingNotes'] as String?,
            isSynced:
                row['isSynced'] == null ? null : (row['isSynced'] as int) != 0,
            projectId: row['projectId'] as String?,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0,
            batchName: row['batchName'] as String?,
            locationName: row['locationName'] as String?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?),
        arguments: [projectId]);
  }

  @override
  Future<List<TubeModel>> getAllUnSyncedTubes(String projectId) async {
    return _queryAdapter.queryList(
        'SELECT * FROM tube WHERE projectId = ?1 AND isSynced = 0',
        mapper: (Map<String, Object?> row) => TubeModel(
            tubeId: row['tubeId'] as String?,
            tubeType: row['tubeType'] as String?,
            tubeNumber: row['tubeNumber'] as String?,
            dateOn: row['dateOn'] as String?,
            timeOn: row['timeOn'] as String?,
            dateOff: row['dateOff'] as String?,
            timeOff: row['timeOff'] as String?,
            onNotes: row['onNotes'] as String?,
            offNotes: row['offNotes'] as String?,
            tubeStatus: row['tubeStatus'] as String?,
            missingNotes: row['missingNotes'] as String?,
            isSynced:
                row['isSynced'] == null ? null : (row['isSynced'] as int) != 0,
            projectId: row['projectId'] as String?,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0,
            batchName: row['batchName'] as String?,
            locationName: row['locationName'] as String?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?),
        arguments: [projectId]);
  }

  @override
  Future<TubeModel?> findTubeByNumber(String tubeNumber) async {
    return _queryAdapter.query('SELECT * FROM tube WHERE tubeNumber = ?1',
        mapper: (Map<String, Object?> row) => TubeModel(
            tubeId: row['tubeId'] as String?,
            tubeType: row['tubeType'] as String?,
            tubeNumber: row['tubeNumber'] as String?,
            dateOn: row['dateOn'] as String?,
            timeOn: row['timeOn'] as String?,
            dateOff: row['dateOff'] as String?,
            timeOff: row['timeOff'] as String?,
            onNotes: row['onNotes'] as String?,
            offNotes: row['offNotes'] as String?,
            tubeStatus: row['tubeStatus'] as String?,
            missingNotes: row['missingNotes'] as String?,
            isSynced:
                row['isSynced'] == null ? null : (row['isSynced'] as int) != 0,
            projectId: row['projectId'] as String?,
            isDeleted: row['isDeleted'] == null
                ? null
                : (row['isDeleted'] as int) != 0,
            isEdited:
                row['isEdited'] == null ? null : (row['isEdited'] as int) != 0,
            batchName: row['batchName'] as String?,
            locationName: row['locationName'] as String?,
            createdAt: row['createdAt'] as String?,
            updatedAt: row['updatedAt'] as String?),
        arguments: [tubeNumber]);
  }

  @override
  Future<void> insertTube(TubeModel tube) async {
    await _tubeModelInsertionAdapter.insert(tube, OnConflictStrategy.replace);
  }

  @override
  Future<void> updateTube(TubeModel tube) async {
    await _tubeModelUpdateAdapter.update(tube, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteTube(TubeModel tube) async {
    await _tubeModelDeletionAdapter.delete(tube);
  }
}
