class Task {
  final String id;
  String title;
  String description;
  bool isCompleted;
  bool isPinned;

  Task({
    required this.id,
    required this.title,
    required this.description,
    this.isCompleted = false,
    this.isPinned = false,
  });
}
