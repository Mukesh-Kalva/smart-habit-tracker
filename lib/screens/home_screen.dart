import 'package:flutter/material.dart';
//import '../models/habit.dart';
//import '../widgets/habit_card.dart';
import 'package:smart_habit_tracker/widgets/habit_card.dart';
import 'package:smart_habit_tracker/models/habit.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Habit> habits = [
    Habit(title: 'Drink Water', icon: Icons.water_drop),
    Habit(title: 'Read Book', icon: Icons.menu_book),
    Habit(title: 'Workout', icon: Icons.fitness_center),
    Habit(title: 'Yoga', icon: Icons.self_improvement),
  ];

  void _showHabitSheet(Habit habit) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(habit.icon, size: 32),
                  const SizedBox(width: 12),
                  Text(
                    habit.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                habit.isCompleted ? 'Completed today' : 'Not completed yet',
                style: TextStyle(
                  color: habit.isCompleted
                      ? Colors.green
                      : Colors.grey,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      habit.isCompleted = !habit.isCompleted;
                    });
                    Navigator.pop(context);
                  },
                  child: Text(
                    habit.isCompleted
                        ? 'Mark as Incomplete'
                        : 'Mark as Complete',
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Habits'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: habits.length,
          itemBuilder: (context, index) {
            return HabitCard(
              habit: habits[index],
              onToggle: () => _showHabitSheet(habits[index]),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
