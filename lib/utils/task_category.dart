import 'package:flutter/material.dart';

enum TaskCategory {
  education(Icons.school, Colors.blue),
  health(Icons.favorite, Colors.red),
  home(Icons.home, Colors.green),
  others(Icons.calendar_month, Colors.purple),
  personal(Icons.person, Colors.teal),
  shopping(Icons.shopping_bag, Colors.pink),
  social(Icons.people, Colors.deepOrange),
  travel(Icons.flight, Colors.brown),
  work(Icons.work, Colors.amberAccent);

  static TaskCategory stringToTaskCategory(String name) {
    try {
      return TaskCategory.values.firstWhere(
        (category) => category.name == name,
      );
    } catch (e) {
      return TaskCategory.others;
    }
  }

  final IconData icon;
  final Color color;
  const TaskCategory(this.icon, this.color);
}