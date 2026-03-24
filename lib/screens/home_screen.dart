import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/task_model.dart';
import 'add_item_screen.dart';
import 'details_screen.dart';
import 'settings_screen.dart';

// Base UI layout for Home Screen
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<TaskModel> tasks = [];

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  // Loads and displays the list of tasks from the database
  Future loadTasks() async {
    tasks = await DatabaseHelper.instance.getTasks();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Habit & Task Tracker"),
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SettingsScreen()),
              );
            },
          )
        ],
      // ListView displays all tasks from the database
      ),
      body: tasks.isEmpty
          ? Center(child: Text("No tasks yet. Tap + to add one."))
          // Builds the task list UI
          : ListView.builder(
              itemCount: tasks.length,
              // List item widget displaying a single task
              itemBuilder: (context, index) {
                final t = tasks[index];
                return ListTile(
                  title: Text(t.title),
                  subtitle: Text(t.description),
                  trailing: Icon(
                    t.isCompleted == 1
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: t.isCompleted == 1 ? Colors.green : Colors.grey,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailsScreen(task: t),
                      ),
                    ).then((_) => loadTasks());
                  },
                );
              },
            ),
      // FloatingActionButton used to navigate to Add Task screen
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        // Opens screen to add a new task
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddItemScreen()),
          ).then((_) => loadTasks());
        },
      ),
    );
  }
}