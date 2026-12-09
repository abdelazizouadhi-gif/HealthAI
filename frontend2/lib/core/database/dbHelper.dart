import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:frontend2/features/medicines/data/dbMedicines.dart';
import 'package:frontend2/core/database/dbBaseTable.dart';

class DbHelper {
  static const _db_name  = "Health_db";
  static const _db_version = 1;
  static var database;
  static List<String> sql_tables = [MedicinesTable.sql_table,MedicinesTimeTable.sql_table,MeasurementsTable.sql_table];
  
  static Future getDatabase() async {
    if(database != null) {
      return database;
    }
    database = openDatabase(
      join(await getDatabasesPath(), _db_name),
      onCreate: (database,version){
        for (var item in sql_tables) {
            database.execute(item);
        }
      },
      version: _db_version,
      onConfigure: (db) async => await db.execute('PRAGMA foreign_keys = ON'),
      onUpgrade: (database,old_version,new_version) {}
    );
    return database;
  }
}