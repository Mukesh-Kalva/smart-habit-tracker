import 'package:flutter/material.dart';

class Habit {
  final String title;
  final IconData icon;
  bool isCompleted;

  Habit({
    required this.title,
    required this.icon,
    this.isCompleted = false,
  });
}
