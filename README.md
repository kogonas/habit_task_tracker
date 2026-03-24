# Habit & Task Tracker App

This is my Habit & Task Tracker mobile application built with Flutter. The app allows users to create, view, and delete tasks, and it includes a dark mode setting that saves the user’s preference. The project uses SQLite for local data storage and SharedPreferences for theme persistence.

---

## Features

- View all tasks on the Home Screen  
- Add new tasks using a validated form  
- View task details  
- Mark tasks as completed  
- Delete tasks  
- Switch between light and dark mode  
- Theme preference is saved using SharedPreferences  
- All tasks are stored locally using SQLite  

---

## Project Structure

lib/
├── db/
│     └── database_helper.dart
├── models/
│     └── task_model.dart
├── screens/
│     ├── home_screen.dart
│     ├── add_task_screen.dart
│     ├── details_screen.dart
│     └── settings_screen.dart
├── services/
│     └── preferences_service.dart
└── main.dart


- **DatabaseHelper** handles all SQLite operations  
- **TaskModel** defines the structure of each task  
- **PreferencesService** manages theme persistence  
- **Screens** handle UI and user interaction  

---

## Technologies Used

- Flutter  
- Dart  
- SQLite (sqflite package)  
- SharedPreferences  
- ValueNotifier for theme updates  

---

## APK Download

The release APK is located in:
build/app/outputs/flutter-apk/app-release.apk


This is the file used for installation and submission.

---

##  How to Run the App

1. Clone the repository  
2. Run `flutter pub get`  
3. Connect a device or start an emulator  
4. Run `flutter run`  

---

## Presentation

My presentation includes:
- App walkthrough  
- Code explanation  
- Q&A responses  
- Final APK demonstration  

---

## License

This project is for educational purposes as part of my course submission.


