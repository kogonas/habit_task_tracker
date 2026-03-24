// Task model representing a single habit/task item
class TaskModel {
  int? id;
  String title;
  String description;
  int isCompleted;

// Improved layout structure for Add Task screen
  TaskModel({
    this.id,
    required this.title,
    required this.description,
    this.isCompleted = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
    };
  }

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      isCompleted: map['isCompleted'],
    );
  }
}