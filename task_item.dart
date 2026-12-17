enum TaskPriority { low, medium, high }

class TaskItem {
  const TaskItem({
    required this.id,
    required this.title,
    required this.subject,
    required this.due,
    required this.priority,
    this.done = false,
    this.notes = '',
  });

  final String id;
  final String title;
  final String subject;
  final String due;
  final TaskPriority priority;
  final bool done;
  final String notes;
}
