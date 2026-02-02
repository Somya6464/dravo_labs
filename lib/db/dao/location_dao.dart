import 'package:floor/floor.dart';
import 'package:gradko_app/db/model/location_model.dart';

@dao
abstract class LocationDao {
  @Query('SELECT * FROM location WHERE projectId = :projectId ORDER BY locationName ASC')
  Stream<List<Location>> findAllLocations(String projectId);

  @Query('SELECT * FROM location WHERE projectId = :projectId ORDER BY locationName ASC')
  Future<List<Location>> getAllLocations(String projectId);

  @Query('SELECT * FROM location WHERE projectId = :projectId AND isSynced = 0')
  Future<List<Location>> getAllUnSyncedLocations(String projectId);

  @insert
  Future<void> insertLocation(Location location);

  @delete
  Future<void> deleteLocation(Location location);

  @update
  Future<void> updateLocation(Location location);

  @Query(('SELECT * FROM location WHERE locationName = :locationName AND projectId = :projectId'))
  Future<Location?> findLocationByName(String locationName,String projectId);
}
