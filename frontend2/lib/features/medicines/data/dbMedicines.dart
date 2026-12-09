import 'package:frontend2/core/database/dbHelper.dart';
import 'package:frontend2/core/database/dbBaseTable.dart';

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


  Future<List<Map<String,dynamic>>> getRecordsByName(String name) async{
      final db = await DbHelper.getDatabase();
      List<Map<String,dynamic>> data = await db.query(table_name,where:'med_name LIKE ?',whereArgs : [name]);
      return data;
  }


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
                                  status TEXT,
                                  FOREIGN KEY (med_id) REFERENCES medicines(id) ON DELETE CASCADE)
                            ''';

  
  Future<bool> updatRecord(int id,String status) async{
         try{
          final db = await DbHelper.getDatabase();
          await db.update(table_name,{'status':status},where:'id = ?',whereArgs : [id]);
          return true;
         }
         catch(e,stacktrace){
           print('$e --> $stacktrace');
           return false;
         }
  }

  Future<List<Map<String,dynamic>>> getRecordsByMedId(int med_id) async{
      final db = await DbHelper.getDatabase();
      List<Map<String,dynamic>> data = await db.query(table_name,where:'med_id = ?',whereArgs : [med_id]);
      return data;
  }

}
