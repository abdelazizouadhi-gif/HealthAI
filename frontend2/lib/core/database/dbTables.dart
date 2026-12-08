import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:flutter/material.dart';
import 'package:frontend2/core/database/dbHelper.dart';


class DbBaseTable {
  String table_name = 'table_name';
  
  Future<bool> insertRecord(Map<String,dynamic> data) async {
        try {
           final db = await DbHelper.getDatabase();
           await db.insert(table_name,data,conflictAlgorithm:ConflictAlgorithm.replace);
           return true;
        }
        catch(e, stacktrace){
          print('$e --> $stacktrace');
          return false;
        }
  }

  Future<bool> deleteRecord(int id) async{
         try{
          final db = await DbHelper.getDatabase();
          await db.delete(table_name,where:'id = ?',whereArgs : [id]);
          return true;
         }
         catch(e,stacktrace){
           print('$e --> $stacktrace');
           return false;
         }
  }

  Future<List> getRecords() async{
      final db = await DbHelper.getDatabase();
      List<Map<String,dynamic>> data = await db.query(table_name);
      return data;
  }
}



class MedicinesTable extends DbBaseTable {
  MedicinesTable._internal();
  static final MedicinesTable _instance = MedicinesTable._internal();
  factory MedicinesTable() => _instance;
  static MedicinesTable get instance => _instance;


  @override 
  String get table_name => 'medicines';
  static const sql_table = ''' 
                              CREATE TABLE IF NOT EXISTS medicines (
                                id INTEGER PRIMARY KEY AUTOINCREMENT,
                                med_name TEXT NOT NULL,
                                dosage REAL,
                                unit TEXT,
                                form TEXT,
                                daily_freq INTEGER,
                                start_date TEXT,
                                end_date TEXT,
                                instructions TEXT
                              )
                             ''';
  

}


class MedicinesTimeTable extends DbBaseTable {
  MedicinesTimeTable._internal();
  static final MedicinesTimeTable _instance = MedicinesTimeTable._internal();
  factory MedicinesTimeTable() => _instance;
  static MedicinesTimeTable get instance => _instance;

  
  @override 
  String get table_name => 'medicines_time';
  static const sql_table = ''' 
                               CREATE TABLE IF NOT EXISTS medicines_time (
                                  id INTEGER PRIMARY KEY AUTOINCREMENT,
                                  med_id INTEGER NOT NULL,
                                  date TEXT,
                                  hour TEXT,
                                  am_or_pm TEXT,
                                  FOREIGN KEY (med_id) REFERENCES medicines(id) ON DELETE CASCADE)
                            ''';
  

}


class MeasurementsTable extends DbBaseTable {
  MeasurementsTable._internal();
  static final MeasurementsTable _instance = MeasurementsTable._internal();
  factory MeasurementsTable() => _instance;
  static MeasurementsTable get instance => _instance;

  
  @override 
  String get table_name => 'measurements';
  static const sql_table = ''' 
                             create table measurements (
                                id integer primary key autoincrement,
                                mea_type text,
                                first_value real,
                                second_value real,
                                date text,
                                hour text,
                                am_or_pm text,
                                note text)
                            ''';
  

}

