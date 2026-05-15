import 'package:flutter/foundation.dart';
import '../models/board.dart';
import '../models/group.dart';
import '../models/subject.dart';

class SelectionViewModel extends ChangeNotifier {
  Board? _selectedBoard;
  Group? _selectedGroup;
  String? _selectedYear;
  Subject? _selectedSubject;

  Board? get selectedBoard => _selectedBoard;
  Group? get selectedGroup => _selectedGroup;
  String? get selectedYear => _selectedYear;
  Subject? get selectedSubject => _selectedSubject;

  void selectBoard(Board board) {
    _selectedBoard = board;
    notifyListeners();
  }

  void selectGroup(Group group) {
    _selectedGroup = group;
    notifyListeners();
  }

  void selectYear(String year) {
    _selectedYear = year;
    notifyListeners();
  }

  void selectSubject(Subject subject) {
    _selectedSubject = subject;
    notifyListeners();
  }

  String get currentPaperTitle {
    final subject = _selectedSubject?.name ?? '';
    final year = _selectedYear ?? '';
    return '$subject $year';
  }
}
