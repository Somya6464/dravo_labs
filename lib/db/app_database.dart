import 'dart:async';
import 'package:floor/floor.dart';
import 'package:gradko_app/db/dao/batch_dao.dart';
import 'package:gradko_app/db/dao/location_dao.dart';
import 'package:gradko_app/db/dao/project_dao.dart';
import 'package:gradko_app/db/dao/tube_dao.dart';
import 'model/batch_model.dart';
import 'model/location_model.dart';
import 'package:sqflite/sqflite.dart' as sqflite;

import 'model/project.dart';
import 'model/tube_model.dart';
part 'app_database.g.dart';


@Database(version: 1, entities: [Location, Batch, Project,TubeModel])
abstract class AppDatabase extends FloorDatabase {
  BatchDao get batchDao;

  LocationDao get locationDao;

  ProjectDao get projectDao;

  TubeDao get tubeDao;
}