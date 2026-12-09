import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend2/features/medicines/data/dbMedicines.dart';


class MedicineCubit extends Cubit<List<Map<String,dynamic>>>{
  MedicineCubit() : super([]);

  Future<void> loadMedicines() async {
    emit(await MedicinesTable.instance.getRecords());
  }

  Future<void> modifyMedicineStatus(int id,String status) async{
    List<String> statusList = ['missed','upcoming','taken'];
     if(!statusList.contains(status)){
      return ;
     }
     if(await MedicinesTimeTable.instance.updatRecord(id, status)){
      await loadMedicines();
     }
     return;

  }

  Future<void> addMedicine(Map<String,dynamic> data,Map<String,dynamic> medTimeData ) async{
     int medId = await MedicinesTable.instance.insertRecordAndGetId(data);
     if(medId == -1){
      return ;
     }
      DateTime start = DateTime.parse(data['start_date']);
      DateTime? end = data['end_date'] == null ? null : DateTime.tryParse(data['end_date']);
      if(end != null){
            for (var d = start; !d.isAfter(end); d = DateTime(d.year, d.month, d.day + 1)) {
                await MedicinesTimeTable.instance.insertRecord({
                  'status' : 'upcoming',
                  ...medTimeData,
                  'med_id' : medId,
                  'date'   : d.toIso8601String().substring(0,10),   
                });
             }
      }
      await  loadMedicines();
  }


  Future<void> removeMedicine(int id) async{
     if(await MedicinesTable.instance.deleteRecord(id)){
      await loadMedicines();
     }
     return;
  }


  Future<void> getMedicineByName(String name) async{
     if(name.trim().isEmpty){
      await loadMedicines();
      return ;
     }
     emit(await MedicinesTable.instance.getRecordsByName(name.trim()));
  }


  Future<List<Map<String,dynamic>>> getMedicinesOfToday() async{
     String today = DateTime.now().toIso8601String().substring(0,10);
     List<Map<String,dynamic>> times = await MedicinesTimeTable.instance.getRecords();
     List<Map<String,dynamic>> result = [];
     for (var time in times) {
         if(time['date'] != today){
          continue;
         }
         Map<String,dynamic>? medicine = await MedicinesTable.instance.getRecord(time['med_id']);
         if(medicine == null){
          continue;
         }
         result.add({
           ...medicine,
           'time_id'  : time['id'],
           'date'     : time['date'],
           'hour'     : time['hour'],
           'am_or_pm' : time['am_or_pm'],
           'status'   : time['status'],
         });
     }
     return result;
  }

}