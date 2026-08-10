<img width="540" height="1170" alt="WhatsApp Image 2026-08-10 at 10 34 31 PM" src="https://github.com/user-attachments/assets/98c957d7-d396-4298-88cc-2cbf253cd730" />
<img width="540" height="1170" alt="WhatsApp Image 2026-08-10 at 10 34 31 PM (1)" src="https://github.com/user-attachments/assets/9b3a84b8-e049-409d-b098-2aff5108a325" />
<img width="540" height="1170" alt="WhatsApp Image 2026-08-10 at 10 34 31 PM (2)" src="https://github.com/user-attachments/assets/80a37321-6465-4218-8689-a2f017939820" />
<img width="540" height="1170" alt="WhatsApp Image 2026-08-10 at 10 34 32 PM" src="https://github.com/user-attachments/assets/018ade6d-91d2-49f7-bcf1-49df6b015648" />
<img width="540" height="1170" alt="WhatsApp Image 2026-08-10 at 10 34 32 PM (1)" src="https://github.com/user-attachments/assets/a4d5625f-4741-42d7-acb5-8c8a36975765" />
<img width="540" height="1170" alt="WhatsApp Image 2026-08-10 at 10 34 32 PM (2)" src="https://github.com/user-attachments/assets/f6412d0f-a694-4973-b73b-769b7c9015cc" />


https://github.com/user-attachments/assets/5b756072-2afd-4378-b3f9-1cf5dbbca136


# 📚 Study Assistant

A Flutter-based study productivity app designed to help students organize their subjects, manage study sessions, and track their learning progress.

## ✨ Features

* 📖 **Subject Management**

  * Create, edit, and delete subjects.
  * Add emojis and custom colors to subjects.
  * Track progress for each subject.

* ⏱️ **Pomodoro Timer**

  * 25-minute focused study sessions.
  * Short breaks between sessions.
  * Start, pause, and reset the timer.
  * Automatically save completed study sessions.

* 📊 **Statistics**

  * Track total study time.
  * View weekly study progress.
  * Visualize daily study sessions using charts.
  * Monitor your consistency throughout the week.

* 💾 **Offline-First**

  * Study data is stored locally using Hive.
  * Data can be synchronized with Firebase Firestore when an internet connection is available.

* 🔐 **Authentication**

  * User authentication using Firebase Authentication.
  * Personal study data for each user.

* 🎨 **Clean & Simple UI**

  * Student-focused interface.
  * Responsive Flutter UI.
  * Light/Dark theme support.

## 🛠️ Tech Stack

* **Flutter**
* **Dart**
* **Firebase Authentication**
* **Cloud Firestore**
* **Hive**
* **Flutter BLoC / Cubit**
* **GetIt**
* **Dio**
* **fl_chart**

## 🏗️ Architecture

The project follows a clean and scalable architecture based on:

* MVVM
* Repository Pattern
* Service Locator
* Offline-First Architecture
* BLoC/Cubit for State Management

## 📱 Main Screens

* Home
* Subjects
* Pomodoro Timer
* Statistics
* Tips

## 🔄 Offline Synchronization

The application follows an offline-first approach.

Study data is first stored locally using Hive, allowing the application to work without an internet connection.

When an internet connection becomes available, pending changes are synchronized with Cloud Firestore.

This makes the app more reliable when the user has an unstable or unavailable internet connection.

## 🚀 Getting Started

### Prerequisites

Make sure you have:

* Flutter SDK
* Dart SDK
* Android Studio
* Firebase project

### Installation

Clone the repository:

```bash
git clone https://github.com/your-username/study_assistant.git
```

Navigate to the project:

```bash
cd study_assistant
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

## 📦 Build APK

To generate a release APK:

```bash
flutter build apk --release
```

The APK will be generated inside:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## 🎯 Future Improvements

* Push notifications for study reminders.
* More detailed statistics.
* Subject-specific study analytics.
* Customizable Pomodoro durations.
* Study goals and achievements.
* Cloud backup and improved synchronization.
* More productivity features.

## 👩‍💻 Author

**Hoor Mahmoud**

Computer Science Student | Flutter Developer

---

⭐ If you find this project useful, consider giving it a star!
