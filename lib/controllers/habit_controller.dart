import '../models/habit.dart';

class HabitController {
  final List<Habit> _habits = [];

  List<Habit> get habits => List.unmodifiable(_habits);

  void loadInitialHabits() {
    _habits.addAll([
      Habit(title: 'Drink Water', emoji: '💧'),
      Habit(title: 'Read Book', emoji: '📚'),
      Habit(title: 'Workout', emoji: '🏋️'),
    ]);
  }

  void toggleHabit(int index) {
    _habits[index].isCompleted = !_habits[index].isCompleted;
  }

  bool exists(String title) {
    return _habits.any(
      (h) => h.title.toLowerCase() == title.toLowerCase(),
    );
  }

  void addHabit(Habit habit) {
    _habits.add(habit);
  }
}
