import 'package:flutter/foundation.dart';
import '../models/sar_case.dart';
import '../services/database_service.dart';

class SARCaseProvider extends ChangeNotifier {
  final _dbService = DatabaseService();
  List<SARCase> _cases = [];

  List<SARCase> get cases => _cases;

  Future<void> loadCases() async {
    try {
      _cases = await _dbService.getAllCases();
      notifyListeners();
    } catch (e) {
      print('Error loading cases: $e');
    }
  }

  Future<void> addCase(SARCase sarCase) async {
    try {
      await _dbService.insertCase(sarCase);
      _cases.add(sarCase);
      notifyListeners();
    } catch (e) {
      print('Error adding case: $e');
    }
  }

  Future<void> addVolunteer(String caseId, Map<String, dynamic> volunteerData) async {
    try {
      await _dbService.addVolunteerToCase(caseId, volunteerData);
      final caseIndex = _cases.indexWhere((c) => c.id == caseId);
      if (caseIndex != -1) {
        _cases[caseIndex].volunteers.add(volunteerData);
        notifyListeners();
      }
    } catch (e) {
      print('Error adding volunteer: $e');
    }
  }

  Future<void> updateCaseStatus(String caseId, String status) async {
    try {
      await _dbService.updateCaseStatus(caseId, status);
      final caseIndex = _cases.indexWhere((c) => c.id == caseId);
      if (caseIndex != -1) {
        notifyListeners();
      }
    } catch (e) {
      print('Error updating case: $e');
    }
  }
}
