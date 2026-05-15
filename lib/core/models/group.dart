enum GroupType { ics, fsc, med }

class Group {
  final String id;
  final String name;
  final String iconPath;
  final GroupType type;

  const Group({
    required this.id,
    required this.name,
    required this.iconPath,
    required this.type,
  });
}
