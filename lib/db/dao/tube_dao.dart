import 'package:floor/floor.dart';
import 'package:gradko_app/db/model/tube_model.dart';

@dao
abstract class TubeDao {
  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertTube(TubeModel tube);

  @Query(
      'SELECT * FROM tube WHERE batchName = :batchName AND projectId = :projectId')
  Stream<List<TubeModel>> watchTubeByBatch(String batchName, String projectId);

  @Query('SELECT * FROM tube WHERE projectId = :projectId')
  Future<List<TubeModel>> findAllTubes(String projectId);

  @Query('SELECT * FROM tube WHERE projectId = :projectId AND isSynced = 0')
  Future<List<TubeModel>> getAllUnSyncedTubes(String projectId);

  @Query('SELECT * FROM tube WHERE tubeNumber = :tubeNumber')
  Future<TubeModel?> findTubeByNumber(String tubeNumber);

  @Update()
  Future<void> updateTube(TubeModel tube);

  @delete
  Future<void> deleteTube(TubeModel tube);
}
