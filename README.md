# 🛒 Listify

Listify is a modern grocery and shopping list management application built with Flutter. It helps users organize shopping items, track purchase progress, and manage grocery lists efficiently through a clean and intuitive user interface.

## ✨ Features

### Profile Management

* Create and manage user profile
* Profile image selection from Camera or Gallery
* Edit profile information
* Local data persistence using Hive

### Shopping List Management

* Add new shopping items
* Edit existing items
* Delete items with confirmation dialog
* Mark items as purchased
* Restore purchased items back to pending
* Categorize items
* Set item priority levels
* Add notes to items

### Progress Tracking

* Grocery progress dashboard
* Total item count
* Pending item count
* Completed item count
* Real-time progress updates

### Data Management

* Local storage using Hive
* Persistent user profile
* Persistent shopping lists
* Clear all application data
* First-time setup flow

## 🏗️ Architecture

This project follows a clean architecture approach using:

* Flutter
* Riverpod (State Management)
* Hive (Local Database)
* Go Router (Navigation)

### Project Structure

lib/
├── common/
├── core/
├── features/
│ ├── splash/
│ ├── profile/
│ ├── shopping/
│ ├── home/
│ ├── settings/
│ └── main/
└── main.dart

## 📦 Dependencies

* flutter_riverpod
* hive
* hive_flutter
* go_router
* image_picker

## 🚀 Getting Started

### Prerequisites

* Flutter SDK
* Android Studio or VS Code
* Android Emulator or Physical Device



## 📱 Screens

* Splash Screen
* Profile Setup Screen
* Home Screen
* Shopping Form Screen
* Settings Screen

## 💾 Local Storage

All data is stored locally using Hive:

* User Profile
* Shopping Items
* App Preferences

## 🛠️ Future Improvements

* Search functionality
* Dark mode support
* Cloud backup & sync
* Item reminders
* Shopping analytics
* Export & import lists

## 👨‍💻 Developer

Developed using Flutter and Riverpod.
