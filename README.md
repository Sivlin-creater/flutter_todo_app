# 📱 Flutter Todo App

A modern Todo List mobile application built with **Flutter**, using **Riverpod** for state management and **Sqflite (SQLite)** for permanent local data storage.

<h2 align="center">📸 App Preview</h2>

<p align="center">
  <img src="todo_app.jpg" alt="Flutter Todo App" width="800">
</p>

## ✨ Features

- 📝 Create and manage todos
- ✅ Mark todos as completed
- ✏️ Edit existing todos
- 🗑️ Delete todos
- 💾 Persistent local storage with SQLite
- ⚡ Reactive state management with Riverpod
- 🎨 Modern and customizable UI
- 🧭 Navigation with GoRouter
- 🔔 Local notifications
- 📱 Android & iOS support
- 🔥 Firebase integration

## 🛠️ Technologies

- **Flutter & Dart**
- **Riverpod** — State management
- **Sqflite** — SQLite local database
- **GoRouter** — Navigation
- **Equatable** — Object comparison
- **Flex Color Scheme** — Theme management
- **Font Awesome Flutter** — Icons
- **Google Fonts** — Typography
- **Gap** — UI spacing
- **Intl** — Date and time formatting
- **Path** — File and database paths
- **Flutter Local Notifications** — Notifications
- **Firebase** — Backend services

## 🧠 Riverpod

Riverpod is a state management library that uses **providers as data containers**.

### Flow

```text
Provider
   ↓
UI watches Provider
   ↓
Data changes
   ↓
UI rebuilds automatically
```

This allows the application to manage state efficiently while keeping the UI reactive.

## 💾 Sqflite

**Sqflite** is a Flutter plugin that provides access to a **SQLite database**.

It allows Todo data to be stored permanently on the user's device.

```text
Flutter UI
    ↓
Riverpod
    ↓
Todo State
    ↓
Sqflite
    ↓
SQLite Database
    ↓
Device Storage
```

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/Sivlin-creater/flutter_todo_app.git
cd flutter_todo_app
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Run the Application

```bash
flutter run
```

## 📱 Supported Platforms

- Android
- iOS

The project was created using:

```bash
flutter create -e todoflutter --platforms=android,ios --org=com.bersyte
```

## 📦 Dependencies

```yaml
equatable
flex_color_scheme
flutter_riverpod
font_awesome_flutter
gap
go_router
google_fonts
intl
path
sqflite
flutter_local_notifications
```

## 🔥 Firebase Setup

### Install Firebase CLI

```bash
npm install -g firebase-tools
```

### Check Firebase Version

```bash
firebase --version
```

### Login to Firebase

```bash
firebase login
```

### Configure Firebase

```bash
dart pub global run flutterfire_cli:flutterfire configure --project=todo-app-1ee6f
```

## 📂 Project Structure

```text
todoflutter/
├── android/
├── ios/
├── lib/
│   ├── models/
│   ├── providers/
│   ├── screens/
│   ├── widgets/
│   ├── database/
│   ├── routes/
│   ├── services/
│   └── main.dart
├── test/
├── pubspec.yaml
└── README.md
```

## 🔄 Application Architecture

```text
              ┌─────────────────┐
              │       UI        │
              │ Flutter Widgets │
              └────────┬────────┘
                       ↓
              ┌─────────────────┐
              │     Riverpod    │
              │    Providers    │
              └────────┬────────┘
                       ↓
              ┌─────────────────┐
              │     Sqflite     │
              │ SQLite Database │
              └────────┬────────┘
                       ↓
              ┌─────────────────┐
              │ Device Storage  │
              └─────────────────┘
```

## 🎯 Project Goals

This project was created to practice:

- Flutter mobile development
- Riverpod state management
- SQLite database integration
- CRUD operations
- Local data persistence
- Mobile UI design
- Application navigation
- Local notifications
- Firebase integration

## 🔮 Future Improvements

- 🔐 User authentication
- ☁️ Cloud synchronization
- 🔄 Multi-device synchronization
- 🏷️ Todo categories and tags
- 🔎 Search and filtering
- 📅 Calendar integration
- ⏰ Advanced reminders
- 📊 Todo statistics
- 🌙 Dark and light themes
- 🔥 Firebase Cloud integration

## 👨‍💻 Author

**Sivlin Chhay**

GitHub: [@Sivlin-creater](https://github.com/Sivlin-creater)

## 📄 License

This project is created for **learning and educational purposes**.
