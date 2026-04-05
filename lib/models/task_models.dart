/// Model class representing a Task entity.
/// This class defines the structure of task data.
class Task {

  /// Title of the task
  String title;

  /// Indicates whether the task is completed or not
  bool isCompleted;

  /// Constructor to initialize task properties
  Task({
    required this.title,
    this.isCompleted = false,
  });
}