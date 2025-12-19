import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tasky/core/colors/colors.dart';
import 'package:tasky/features/data/model/tasks_model.dart';
import 'package:tasky/features/data/repositories/services/task_service.dart';
import 'package:tasky/features/presentation/widgets/appbar_widget.dart';
import 'package:tasky/features/presentation/widgets/button_widget.dart';
import 'package:tasky/features/presentation/widgets/level_button.dart';
import 'package:tasky/features/presentation/widgets/text_form_field_widget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tasky/features/presentation/widgets/text_widget.dart';

class AddTaskScreen extends StatefulWidget {
  //fetch data from TaskDetailsScreen to be edited
  final Tasks? task;

  AddTaskScreen({super.key, this.task});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _dateController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  DateTime? selectedDate;
  String selectedLevel = "Medium";

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  //Loading data to textformfields to be edited
  @override
  void initState() {
    super.initState();

    if (widget.task != null) {
      _titleController.text = widget.task!.title;
      _descriptionController.text = widget.task!.description;
      selectedDate = widget.task!.date;
      selectedLevel = widget.task!.level;

      _dateController.text =
          "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}";
    }
  }
  @override
void dispose() {
  _titleController.dispose();
  _descriptionController.dispose();
  _dateController.dispose();
  
  super.dispose();
}



  @override
  Widget build(BuildContext context) {
    final TaskService _taskService = TaskService();
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBarWidget(
        title: widget.task == null ? "Add Task" : "Edit Task",
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 20,
                children: [
                  TextFormFieldWidget(
                    controler: _titleController,
                    hintText: "Task Title",
                  ),

                  TextFormFieldWidget(
                    controler: _descriptionController,
                    hintText: "Description",
                    isDescription: true,
                  ),

                  TextFormFieldWidget(
                    controler: _dateController,
                    hintText: "Due Date",
                    readOnly: true,
                    onTap: () async {
                      selectedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2025),
                        lastDate: DateTime(2100),
                        builder: (context, child) {
                          return Theme(
                            data: Theme.of(context).copyWith(
                              colorScheme: ColorScheme.dark(
                                primary: AppColors.primaryColor,
                                onPrimary: Colors.white,
                                onSurface: Colors.white,
                              ),
                              dialogTheme: DialogThemeData(
                                backgroundColor: AppColors.secondaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    16,
                                  ),
                                ),
                              ),
                            ),
                            child: child!,
                          );
                        },
                      );

                      if (selectedDate != null) {
                        _dateController.text =
                            "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}";
                      }
                    },
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      LevelButton(
                        leveltxt: "High",
                        isSelected: selectedLevel == "High",
                        onTap: () {
                          setState(() => selectedLevel = "High");
                        },
                      ),
                      LevelButton(
                        leveltxt: "Medium",
                        isSelected: selectedLevel == "Medium",
                        onTap: () {
                          setState(() => selectedLevel = "Medium");
                        },
                      ),
                      LevelButton(
                        leveltxt: "Low",
                        isSelected: selectedLevel == "Low",
                        onTap: () {
                          setState(() => selectedLevel = "Low");
                        },
                      ),
                      Spacer(),
                    ],
                  ),

                  Row(
                    children: [
                      ButtonWidget(
                        btntxt: "Cancel",
                        backgroundColor: AppColors.secondaryColor,
                        textColor: Colors.white,
                        size: const Size(100, 48),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),

                      Spacer(),

                      ButtonWidget(
                        btntxt: "Save",
                        size: const Size(95, 48),
                        onPressed: () async {
                          if (!_formKey.currentState!.validate()) return;
                          if (_titleController.text.isEmpty ||
                              _descriptionController.text.isEmpty ||
                              selectedDate == null)
                            return;

                          final user = FirebaseAuth.instance.currentUser;
                          if (user == null) return;

                          final TaskService _taskService = TaskService();

                          try {
                            if (widget.task == null) {
                              await _taskService.addTask(
                                title: _titleController.text,
                                description: _descriptionController.text,
                                date: selectedDate!,
                                userId: user.uid,
                                level: selectedLevel,
                              );

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: TextWidget(
                                    text: "Task added successfully",
                                  ),
                                  backgroundColor:Colors.green,
                                ),
                              );
                            } else {
                              await _taskService.updateTask(
                                docId: widget.task!.docId!,
                                title: _titleController.text,
                                description: _descriptionController.text,
                                date: selectedDate!,
                                level: selectedLevel,
                              );

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: TextWidget(
                                    text: "Task updated successfully",
                                  ),
                                  backgroundColor:Colors.green,
                                ),
                              );
                            }

                            Navigator.popUntil(
                              context,
                              (route) => route.isFirst,
                            );
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: TextWidget(
                                  text: "Failed to save task: $e",
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
