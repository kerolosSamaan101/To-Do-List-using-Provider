import 'package:flutter/material.dart';

class Taskslist extends ChangeNotifier {
  List<String> tasks = [];
  void addTask(String x) {
    tasks.add(x);
    notifyListeners();
  }

  void removeTask(String x) {
    tasks.remove(x);
    notifyListeners();
  }
}
