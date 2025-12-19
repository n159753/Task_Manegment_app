import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tasky/core/colors/colors.dart';
import 'package:tasky/features/data/model/tasks_model.dart';
import 'package:tasky/features/presentation/screens/add_task_screen.dart';
import 'package:tasky/features/presentation/screens/profile_screen.dart';
import 'package:tasky/features/presentation/screens/task_details_screen.dart';
import 'package:tasky/features/presentation/widgets/appbar_widget.dart';
import 'package:tasky/features/presentation/widgets/list_view_widget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tasky/features/presentation/widgets/navbar.widget.dart';
import 'package:tasky/features/presentation/widgets/text_widget.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  //to fetch tasks for a particuler user(who signed in)
  final String userId = FirebaseAuth.instance.currentUser!.uid;
  final box = GetStorage();

  DateTime parseDate(dynamic date) {
    if (date is Timestamp) return date.toDate();
    if (date is String) return DateTime.tryParse(date) ?? DateTime.now();
    return DateTime.now();
  }

  @override
  Widget build(BuildContext context) {
    //to fetch data from firestore
    final Stream<QuerySnapshot> _tasksStream = FirebaseFirestore.instance
        .collection('tasks')
        .where('userId', isEqualTo: userId)
        .snapshots();

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBarWidget(
          title: "Taskly",
          bottom:  TabBar(
            indicatorColor: Theme.of(context).textTheme.bodyLarge?.color,
            indicatorWeight: 3,
            labelColor: Theme.of(context).textTheme.bodyLarge?.color,
            unselectedLabelColor: AppColors.textColor,
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'Completed'),
              Tab(text: 'Pending'),
            ],
          ),
        ),
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 40),
          child: FloatingActionButton(
            backgroundColor: Theme.of(context).primaryColor,
            shape: const CircleBorder(),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AddTaskScreen()),
              );
            },
            child: const Icon(Icons.add, color: Colors.black),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

        body: StreamBuilder<QuerySnapshot>(
          stream: _tasksStream,
          builder: (context, snapshot) {
            List<Tasks> allTasks = [];

            if (snapshot.hasError) {
              return const Center(
                child: TextWidget(text: "Something went wrong"),
              );
            }

            if (snapshot.connectionState == ConnectionState.waiting) {
              //fetch tasks from cach while waiting to download from FireStore
              final cachedTasks = (box.read('cachedTasks') ?? [])
                  .map<Tasks>((t) => Tasks.fromMap(t))
                  .toList();

              if (cachedTasks.isEmpty) {
                return  Center(
                  child: CircularProgressIndicator(
                    color: Theme.of(context).primaryColor,
                  ),
                );
              }

              allTasks = cachedTasks;
            } else if (snapshot.hasData) {
              allTasks = snapshot.data!.docs.map((doc) {
                final data = doc.data()! as Map<String, dynamic>;
                return Tasks(
                  data['title'],
                  data['description'],
                  parseDate(data['date']),
                  data['userId'],
                  data['isDone'] ?? false,
                  data['level'] ?? "Medium",
                  doc.id,
                );
              }).toList();

              if (allTasks.isEmpty) {
                return const Center(child: TextWidget(text: "No tasks exist"));
              }

              //Update cach after fetching data from FireStore
              box.write('cachedTasks', allTasks.map((t) => t.toMap()).toList());
            }

            return TabBarView(
              children: [
                //all tasks
                ListView(
                  children: allTasks.map((task) {
                    return ListViewWidget(
                      title: task.title,
                      description: task.description,
                      date: task.date,
                      docId: task.docId,
                      isDone: task.isDone,
                      level: task.level,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TaskDetailsScreen(task: task),
                          ),
                        );
                      },
                    );
                  }).toList(),
                ),
                // completed tasks
                ListView(
                  children: allTasks.where((task) => task.isDone).map((task) {
                    return ListViewWidget(
                      title: task.title,
                      description: task.description,
                      date: task.date,
                      docId: task.docId,
                      isDone: task.isDone,
                      level: task.level,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TaskDetailsScreen(task: task),
                          ),
                        );
                      },
                    );
                  }).toList(),
                ),
                // pending tasks
                ListView(
                  children: allTasks.where((task) => !task.isDone).map((task) {
                    return ListViewWidget(
                      title: task.title,
                      description: task.description,
                      date: task.date,
                      docId: task.docId,
                      isDone: task.isDone,
                      level: task.level,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TaskDetailsScreen(task: task),
                          ),
                        );
                      },
                    );
                  }).toList(),
                ),
              ],
            );
          },
        ),

        bottomNavigationBar: NavbarWidget(
          currentIndex: 0,
          onTap: (index) {
            if (index == 0) {
            } else if (index == 1) {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => ProfileScreen(),
                ),
                (route) => false,
              );
            }
          },
        ),
      ),
    );
  }
}
