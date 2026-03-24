import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/task_model.dart';

class DetailsScreen extends StatefulWidget {
  final TaskModel task;

  const DetailsScreen({super.key, required this.task});

  @override
  _DetailsScreenState createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task.title),
        actions: [
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: () async {
              await DatabaseHelper.instance.deleteTask(widget.task.id!);
              Navigator.pop(context);
            },
          )
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Displays full details for the selected task
            Text(widget.task.description, style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text(widget.task.isCompleted == 1
                  ? "Mark Incomplete"
                  : "Mark Complete"),
              onPressed: () async {
                widget.task.isCompleted =
                    widget.task.isCompleted == 1 ? 0 : 1;

                await DatabaseHelper.instance.updateTask(widget.task);
                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
}