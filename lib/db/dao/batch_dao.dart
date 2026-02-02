import 'package:floor/floor.dart';
import 'package:gradko_app/db/model/batch_model.dart';

@dao
abstract class BatchDao {
  @Query('SELECT * FROM batch WHERE projectId = :projectId')
  Stream<List<Batch>> findAllBatches(String projectId);

  @Query('SELECT * FROM batch WHERE projectId = :projectId')
  Future<List<Batch>> getAllBatches(String projectId);

  @Query('SELECT * FROM batch WHERE projectId = :projectId AND isSynced = 0')
  Future<List<Batch>> getAllUnSyncedBatches(String projectId);

  @Query('SELECT * FROM batch WHERE batchName = :batchName AND projectId = :projectId')
  Future<Batch?> findBatchByName(String batchName,String projectId);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertBatch(Batch batch);

  @delete
  Future<void> deleteBatch(Batch batch);

  @update
  Future<void> updateBatch(Batch batch);

}
