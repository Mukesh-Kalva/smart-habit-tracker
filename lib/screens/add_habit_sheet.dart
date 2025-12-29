import 'package:flutter/material.dart';
import '../models/habit.dart';

class AddHabitSheet extends StatefulWidget {
  const AddHabitSheet({super.key});

  @override
  State<AddHabitSheet> createState() => _AddHabitSheetState();
}

class _AddHabitSheetState extends State<AddHabitSheet> {
  final TextEditingController _titleCtrl = TextEditingController();
  String emoji = '🔥';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Add Habit',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _titleCtrl,
            decoration: const InputDecoration(
              hintText: 'Habit name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          DropdownButton<String>(
            value: emoji,
            items: ['🔥', '💧', '📚', '🏋️', '🧘']
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (v) => setState(() => emoji = v!),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              if (_titleCtrl.text.trim().isEmpty) return;
              Navigator.pop(
                context,
                Habit(title: _titleCtrl.text, emoji: emoji),
              );
            },
            child: const Text('Add'),
          )
        ],
      ),
    );
  }
}
