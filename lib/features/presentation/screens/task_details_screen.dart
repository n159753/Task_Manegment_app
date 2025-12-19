import 'package:flutter/material.dart';
import 'package:tasky/core/colors/colors.dart';
import 'package:tasky/features/data/model/tasks_model.dart';
import 'package:tasky/features/data/repositories/services/task_service.dart';
import 'package:tasky/features/presentation/screens/add_task_screen.dart';
import 'package:tasky/features/presentation/screens/login/login_form.dart';
import 'package:tasky/features/presentation/screens/registeration/register_screen.dart';
import 'package:tasky/features/presentation/widgets/appbar_widget.dart';
import 'package:tasky/features/presentation/widgets/button_widget.dart';
import 'package:tasky/features/presentation/widgets/text_widget.dart';

class TaskDetailsScreen extends StatelessWidget {
  final Tasks task;

  const TaskDetailsScreen({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final TaskService _taskService = TaskService();
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBarWidget(title: "Task details"),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            spacing: 30,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget(
                text: task.title,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),

              Row(
                children: [
                  TextWidget(
                    text: "Completed",
                    fontSize: 16,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),

                  Spacer(),
                  task.isDone == true
                      ? Icon(
                          Icons.check_circle_outline,
                          color: Theme.of(context).primaryColor,
                          size: 24,
                        )
                      : Icon(
                          Icons.cancel_outlined,
                          color: Colors.red,
                          size: 24,
                        ),
                ],
              ),

              TextWidget(
                text: task.description,
                fontSize: 16,
                color: Theme.of(context).textTheme.bodyLarge?.color,
              ),

              Row(
                children: [
                  TextWidget(
                    text: "Due Date:",
                    fontSize: 16,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                  Spacer(),
                  TextWidget(
                    text:
                        "${task.date.day}/${task.date.month}/${task.date.year}",
                    fontSize: 16,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                ],
              ),

              Row(
                children: [
                  TextWidget(
                    text: "Priority",
                    fontSize: 16,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                  Spacer(),
                  Icon(
                    Icons.circle,
                    color: task.level == 'High'
                        ? Colors.greenAccent.shade400
                        : task.level == 'Medium'
                        ? Colors.amber.shade400
                        : Colors.redAccent.shade400,
                    size: 14,
                  ),
                ],
              ),

              Row(
                children: [
                  ButtonWidget(
                    btntxt: "Edit",
                    backgroundColor: Theme.of(context).secondaryHeaderColor,
                    textColor: Colors.white,
                    size: const Size(95, 48),
                    onPressed: () async {
                      final updatedTask = await Navigator.push<Tasks>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddTaskScreen(task: task),
                        ),
                      );

                      if (updatedTask != null) {
                        try {
                          await _taskService.updateTask(
                            docId: updatedTask.docId!,
                            title: updatedTask.title,
                            description: updatedTask.description,
                            date: updatedTask.date,
                            level: updatedTask.level,
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: TextWidget(
                                text: "Task updated successfully",
                              ),
                              backgroundColor: AppColors.primaryColor,
                            ),
                          );
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: TextWidget(
                                text: "Failed to update task: $e",
                              ),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      }
                    },
                  ),

                  Spacer(),

                  ButtonWidget(
                    btntxt: "Delete",
                    size: const Size(95, 48),
                    backgroundColor: AppColors.primaryColor,
                    textColor: Colors.black,
                    onPressed: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          backgroundColor: AppColors.secondaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          title: const TextWidget(
                            text: "Confirm Delete",
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                          content: const TextWidget(
                            text: "Are you sure you want to delete this task?",
                            fontWeight: FontWeight.w500,
                            fontSize: 18,
                          ),
                          actions: [
                            ButtonWidget(
                              onPressed: () => Navigator.pop(context, false),
                              btntxt: 'Cancle',
                              backgroundColor: AppColors.secondaryColor,
                              textColor: Colors.white,
                            ),
                            ButtonWidget(
                              onPressed: () => Navigator.pop(context, true),
                              btntxt: "Delete",
                              backgroundColor: AppColors.primaryColor,
                              textColor: Colors.black,
                            ),
                          ],
                        ),
                      );

                      if (confirm != true) return;

                      await _taskService.deleteTask(task.docId!);

                      Navigator.pop(context);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: TextWidget(
                            text: "Task deleted successfully",
                          ),
                          backgroundColor: AppColors.primaryColor,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
