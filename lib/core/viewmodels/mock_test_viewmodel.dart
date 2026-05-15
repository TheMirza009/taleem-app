import 'package:flutter/foundation.dart';
import '../data/app_data.dart';
import '../models/question.dart';

class MockTestViewModel extends ChangeNotifier {
  final List<Question> _questions = List.from(AppData.sampleQuestions);
  final Map<String, int> _answers = {};

  List<Question> get questions => _questions;
  Map<String, int> get answers => _answers;

  int get score {
    int count = 0;
    for (final q in _questions) {
      if (_answers[q.id] == q.correctOptionIndex) count++;
    }
    return count;
  }

  int get total => _questions.length;

  String get scoreDisplay => '$score/$total';

  bool isSelected(String questionId, int optionIndex) =>
      _answers[questionId] == optionIndex;

  void selectAnswer(String questionId, int optionIndex) {
    _answers[questionId] = optionIndex;
    notifyListeners();
  }

  void reset() {
    _answers.clear();
    notifyListeners();
  }
}
