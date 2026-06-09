import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskProvider with ChangeNotifier {

  List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  // ADD TASK
  void addTask(String title) {
    _tasks.add(Task(title: title));
    notifyListeners();
  }

  // DELETE TASK
  void deleteTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }

  // TOGGLE COMPLETE
  void toggleTask(int index) {
    _tasks[index].isDone = !_tasks[index].isDone;
    notifyListeners();
  }
}