import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/task_model.dart';

class AddItemScreen extends StatefulWidget {
  @override
  _AddItemScreenState createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Task / Habit")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Input field for task title
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: "Title"),
            ),

            // Input field for task description
            TextField(
              controller: descController,
              decoration: InputDecoration(labelText: "Description"),
            ),
            SizedBox(height: 20),

            // Saves the new task to the database
            ElevatedButton(
              child: Text("Save"),
              onPressed: () async {
                if (titleController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Title is required")),
                  );
                  return;
                }

                await DatabaseHelper.instance.insertTask(
                  TaskModel(
                    title: titleController.text,
                    description: descController.text,
                  ),
                );

                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
}
