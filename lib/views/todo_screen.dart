import 'package:flutter/material.dart';
import '../controllers/task_controller.dart';

/// Main screen displaying the To-Do list UI.
/// Responsible only for UI rendering and user interaction.
class TodoScreen extends StatefulWidget {
  const TodoScreen({Key? key}) : super(key: key);

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {

  /// Instance of TaskController to manage task operations
  final TaskController controller = TaskController();

  /// Text editing controller to capture user input
  final TextEditingController textController = TextEditingController();

  /// Handles adding a new task
  void handleAddTask() {
    if (textController.text.isNotEmpty) {
      setState(() {
        controller.addTask(textController.text);
        textController.clear();
      });
    }
  }

  /// Handles editing an existing task
  void handleEditTask(int index) {
    textController.text = controller.tasks[index].title;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Task"),
        content: TextField(
          controller: textController,
          decoration: const InputDecoration(
            hintText: "Update task title",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                controller.editTask(index, textController.text);
                textController.clear();
              });
              Navigator.pop(context);
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }

  /// Builds the main UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Professional Task Manager"),
        centerTitle: true,
      ),

      body: Column(
        children: [

          /// Input section for adding tasks
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: textController,
                    decoration: const InputDecoration(
                      hintText: "Enter task",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: handleAddTask,
                  child: const Text("Add"),
                )
              ],
            ),
          ),

          /// List section displaying all tasks
          Expanded(
            child: ListView.builder(
              itemCount: controller.tasks.length,
              itemBuilder: (context, index) {

                final task = controller.tasks[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  elevation: 4,
                  child: ListTile(
                    leading: Checkbox(
                      value: task.isCompleted,
                      onChanged: (_) {
                        setState(() {
                          controller.toggleTask(index);
                        });
                      },
                    ),
                    title: Text(
                      task.title,
                      style: TextStyle(
                        decoration: task.isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        /// Edit button
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => handleEditTask(index),
                        ),

                        /// Delete button
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              controller.deleteTask(index);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}