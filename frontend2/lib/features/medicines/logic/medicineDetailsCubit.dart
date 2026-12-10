import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend2/features/medicines/data/dbMedicines.dart';

class MedicineDetailsState {
  const MedicineDetailsState({
    this.medicineDetails,
    this.history = const [],
    this.weeklyTakingPercentage = 0,
    this.weeklyStatus = 'upcoming',
  });

  final Map<String, dynamic>? medicineDetails;
  final List<Map<String, dynamic>> history;
  final double weeklyTakingPercentage;
  final String weeklyStatus;
}

class MedicineDetailsCubit extends Cubit<MedicineDetailsState> {
  MedicineDetailsCubit() : super(const MedicineDetailsState());

  Future<void> loadMedicineDetails(int medicineId) async {
    final medicine = await MedicinesTable.instance.getRecord(medicineId);
    final history = await MedicinesTimeTable.instance.getRecordsByMedId(
      medicineId,
    );
    history.sort((a, b) {
      final dateComparison = (b['date'] ?? '').toString().compareTo(
        (a['date'] ?? '').toString(),
      );
      if (dateComparison != 0) {
        return dateComparison;
      }
      return (b['id'] as int? ?? 0).compareTo(a['id'] as int? ?? 0);
    });

    final weekRecords = _getRecordsThisWeek(history);
    emit(
      MedicineDetailsState(
        medicineDetails: medicine,
        history: history,
        weeklyTakingPercentage: _getTakingPercentage(weekRecords),
        weeklyStatus: _getWeeklyStatus(weekRecords),
      ),
    );
  }

  List<Map<String, dynamic>> _getRecordsThisWeek(
    List<Map<String, dynamic>> records,
  ) {
    final now = DateTime.now();
    final startDate = DateTime(now.year, now.month, now.day - 6);
    final endDate = DateTime(now.year, now.month, now.day + 1);
    final start = _dateString(startDate);
    final end = _dateString(endDate);

    return records.where((record) {
      final date = record['date']?.toString();
      return date != null &&
          date.compareTo(start) >= 0 &&
          date.compareTo(end) < 0;
    }).toList();
  }

  double _getTakingPercentage(List<Map<String, dynamic>> records) {
    final dueRecords = records.where((record) {
      final status = record['status']?.toString().toLowerCase();
      return status == 'taken' || status == 'missed';
    });
    final dueCount = dueRecords.length;
    if (dueCount == 0) {
      return 0;
    }

    final takenCount = dueRecords
        .where(
          (record) => record['status']?.toString().toLowerCase() == 'taken',
        )
        .length;
    return takenCount / dueCount * 100;
  }

  String _getWeeklyStatus(List<Map<String, dynamic>> records) {
    if (records.isEmpty) {
      return 'upcoming';
    }

    final statuses = records
        .map((record) => record['status']?.toString().toLowerCase())
        .toSet();
    if (statuses.contains('missed')) {
      return 'missed';
    }
    if (statuses.contains('upcoming')) {
      return 'upcoming';
    }
    if (statuses.every((status) => status == 'taken')) {
      return 'taken';
    }
    return 'upcoming';
  }

  String _dateString(DateTime date) {
    return '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }
}
