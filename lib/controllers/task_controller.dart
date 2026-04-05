

import '../models/task_models.dart';

/// Controller class responsible for handling
/// all business logic related to tasks.
class TaskController {

  /// Internal list storing all tasks
  final List<Task> tasks = [];

  /// Adds a new task to the list
  void addTask(String title) {
    tasks.add(Task(title: title));
  }

  /// Removes a task from the list using its index
  void deleteTask(int index) {
    tasks.removeAt(index);
  }

  /// Updates the title of an existing task
  void editTask(int index, String newTitle) {
    tasks[index].title = newTitle;
  }

  /// Toggles the completion status of a task
  void toggleTask(int index) {
    tasks[index].isCompleted = !tasks[index].isCompleted;
  }
}