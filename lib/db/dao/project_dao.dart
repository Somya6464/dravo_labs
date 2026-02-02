import 'package:floor/floor.dart';
import 'package:gradko_app/db/model/project.dart';

@dao
abstract class ProjectDao {
  @insert
  Future<void> insertProject(Project project);

  @Query('SELECT * FROM project WHERE userId = :userId ORDER BY createdAt ACS')
  Stream<List<Project>> findAllProjects(int userId);

  @Query('SELECT * FROM project WHERE userId = :userId ORDER BY createdAt DESC')
  Future<List<Project>> getAllProjects(int userId);

  @Query('SELECT * FROM project WHERE projectId = :projectId')
  Future<Project?> findProjectById(String projectId);

  @Query('SELECT * FROM project WHERE projectName = :projectName')
  Future<Project?> findProjectByName(String projectName);

  @Query('SELECT * FROM project WHERE userId = :userId AND isSynced = 0')
  Future<List<Project>> getAllUnSyncedProjects(int userId);

  @update
  Future<void> updateProject(Project project);

  @delete
  Future<void> deleteProject(Project project);
}
