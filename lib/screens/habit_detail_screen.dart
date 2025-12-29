import 'package:flutter/material.dart';
import '../models/habit.dart';

class HabitDetailScreen extends StatelessWidget {
  final Habit habit;
  const HabitDetailScreen({super.key, required this.habit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(habit.title)),
      body: Center(
        child: Hero(
          tag: habit.title,
          child: Text(
            habit.emoji,
            style: const TextStyle(fontSize: 120),
          ),
        ),
      ),
    );
  }
}
