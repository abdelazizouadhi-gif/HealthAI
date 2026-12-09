
import 'package:sqflite/sqflite.dart';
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

  
  Future<int> insertRecordAndGetId(Map<String,dynamic> data) async {
        try {
           final db = await DbHelper.getDatabase();
           int id = await db.insert(table_name,data,conflictAlgorithm:ConflictAlgorithm.replace);
           return id;
        }
        catch(e, stacktrace){
          print('$e --> $stacktrace');
          return -1;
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

  Future<List<Map<String,dynamic>>> getRecords() async{
      final db = await DbHelper.getDatabase();
      List<Map<String,dynamic>> data = await db.query(table_name);
      return data;
  }

   Future<Map<String,dynamic>?> getRecord(int id) async{
      final db = await DbHelper.getDatabase();
      List<Map<String,dynamic>> data = await db.query(table_name,where:'id = ?',whereArgs : [id]);
      if(data.isEmpty){
        return null;
      }
      return data.first;
  }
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

