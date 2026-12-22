
class Task {
  String title;
  String description;
  String priority;
  bool isCompleted;
  DateTime? dueDate;

  Task({
    required this.title,
    required this.description,
    required this.priority,
    this.isCompleted = false,
    this.dueDate,
  });
}
