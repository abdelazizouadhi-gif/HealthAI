import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend2/core/database/dbBaseTable.dart';
import 'package:frontend2/features/medicines/data/dbMedicines.dart';

class HomeState {
  const HomeState({
    this.weeklyMeasurementCount = 0,
    this.missedMedicines = const [],
    this.lastMeasurements = const {},
  });

  final int weeklyMeasurementCount;
  final List<Map<String, dynamic>> missedMedicines;
  final Map<String, Map<String, dynamic>> lastMeasurements;
}

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState());

  Future<int> getMeasurementsCountThisWeek() async {
    final now = DateTime.now();
    final startDate = DateTime(now.year, now.month, now.day - 6);
    final endDate = DateTime(now.year, now.month, now.day + 1);
    final records = await MeasurementsTable.instance.getRecordsBetweenDates(
      _dateString(startDate),
      _dateString(endDate),
    );
    return records.length;
  }

  Future<List<Map<String, dynamic>>> getMissedMedicines() {
    return MedicinesTimeTable.instance.getMedicinesByDateAndStatus(
      _dateString(DateTime.now()),
      'missed',
    );
  }

  Future<Map<String, Map<String, dynamic>>> getLastMeasurements() {
    return MeasurementsTable.instance.getLatestRecordsByType();
  }

  Future<void> loadHomeData() async {
    final weeklyMeasurementCount = await getMeasurementsCountThisWeek();
    final missedMedicines = await getMissedMedicines();
    final lastMeasurements = await getLastMeasurements();

    emit(
      HomeState(
        weeklyMeasurementCount: weeklyMeasurementCount,
        missedMedicines: missedMedicines,
        lastMeasurements: lastMeasurements,
      ),
    );
  }

  String _dateString(DateTime date) {
    return '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }
}
