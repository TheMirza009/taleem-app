import '../constants/app_assets.dart';
import '../models/board.dart';
import '../models/group.dart';
import '../models/question.dart';
import '../models/subject.dart';

class AppData {
  static const List<Board> boards = [
    Board(id: 'federal', name: 'Federal Board', imagePath: AppAssets.boardFederal),
    Board(id: 'punjab', name: 'Punjab Board', imagePath: AppAssets.boardPunjab),
    Board(id: 'sindh', name: 'Sindh Board', imagePath: AppAssets.boardSindh),
    Board(id: 'balochistan', name: 'Balochistan Board', imagePath: AppAssets.boardBalochistan),
  ];

  static const List<Group> groups = [
    Group(id: 'ics', name: 'ICS', iconPath: AppAssets.groupIconIcs, type: GroupType.ics),
    Group(id: 'fsc', name: 'FSC', iconPath: AppAssets.groupIconFsc, type: GroupType.fsc),
    Group(id: 'med', name: 'MED', iconPath: AppAssets.groupIconMed, type: GroupType.med),
  ];

  static const List<String> years = ['I', 'II'];

  static const List<Subject> subjects = [
    Subject(id: 'ics_phy', name: 'Physics', groupType: GroupType.ics),
    Subject(id: 'ics_comp', name: 'Computer Science', groupType: GroupType.ics),
    Subject(id: 'ics_chem', name: 'Chemistry', groupType: GroupType.ics),
    Subject(id: 'fsc_phy', name: 'Physics', groupType: GroupType.fsc),
    Subject(id: 'fsc_maths', name: 'Mathematics', groupType: GroupType.fsc),
    Subject(id: 'fsc_chem', name: 'Chemistry', groupType: GroupType.fsc),
    Subject(id: 'med_phy', name: 'Physics', groupType: GroupType.med),
    Subject(id: 'med_bio', name: 'Biology', groupType: GroupType.med),
    Subject(id: 'med_chem', name: 'Chemistry', groupType: GroupType.med),
  ];

  static List<Subject> subjectsForGroup(GroupType type) =>
      subjects.where((s) => s.groupType == type).toList();

  static const List<Question> sampleQuestions = [
    Question(
      id: 'q1',
      text: 'Q1: How many Types of RAM?',
      options: ['2 Types', '3 Types'],
      correctOptionIndex: 0,
    ),
    Question(
      id: 'q2',
      text: 'Q2: Which type of RAM is non-Volatile?',
      options: ['SRAM', 'ROM'],
      correctOptionIndex: 1,
    ),
    Question(
      id: 'q3',
      text: 'Q3: What is the Speed of Light?',
      options: ['3×10⁸ m/s', '3×10⁶ m/s'],
      correctOptionIndex: 0,
    ),
    Question(
      id: 'q4',
      text: 'Q4: Who was the first Man on Moon?',
      options: ['Neil Armstrong', 'Buzz Aldrin'],
      correctOptionIndex: 0,
    ),
    Question(
      id: 'q5',
      text: 'Q5: What does CPU stand for?',
      options: ['Central Process Unit', 'Central Processing Unit'],
      correctOptionIndex: 1,
    ),
  ];
}
