import 'package:cloud_firestore/cloud_firestore.dart';

class TaskService {
  final CollectionReference tasks = FirebaseFirestore.instance.collection(
    'tasks',
  );

  Future<void> deleteTask(String docId) async {
    await tasks.doc(docId).delete();
  }

  Future<void> addTask({
    required String title,
    required String description,
    required DateTime date,
    required String userId,
    required String level,
  }) async {
    await tasks.add({
      'title': title,
      'description': description,
      'date': date,
      'userId': userId,
      'isDone': false,
      'level': level,
    });
  }

  Future<void> updateIsDone(String docId, bool value) async {
    await tasks.doc(docId).update({'isDone': value});
  }

  Future<void> updateTask({
    required String docId,
    required String title,
    required String description,
    required DateTime date,
    required String level,
  }) async {
    await tasks.doc(docId).update({
      'title': title,
      'description': description,
      'date': date,
      'level': level,
    });
  }
}
