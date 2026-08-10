
Study Assistant is a study and productivity app designed to help students organize their subjects, focus during study sessions, and track their progress.

Tech Stack & Key Concepts

Flutter & Dart

- Built the application using Flutter and Dart
- Reusable and responsive UI components
- Custom widgets and clean UI structure

State Management

- BLoC / Cubit for managing application state
- Separation of UI and business logic
- Handling loading, success, and error states

Architecture

- MVVM architecture
- Repository Pattern
- Separation of presentation, domain, and data responsibilities
- Dependency Injection using GetIt

Local Storage

- Hive for local data persistence
- Storing subjects, Pomodoro sessions, and cached data
- Offline-first approach to allow the app to work without an internet connection

Firebase

- Firebase Authentication
- Cloud Firestore for storing and synchronizing data
- Real-time data updates

Offline Data Synchronization
One of the most challenging parts of the project was implementing synchronization between Hive and Firestore.

The app stores changes locally first and synchronizes them with Firestore when an internet connection becomes available, including adding, updating, and deleting data.

Pomodoro & Statistics

- Pomodoro study sessions and breaks
- Tracking completed sessions
- Calculating total study time
- Weekly and daily study statistics
- Visualizing study progress with charts

Working on this project helped me gain practical experience in Flutter beyond UI development, especially in architecture, state management, local databases, Firebase, offline-first applications, synchronization, and handling real-world edge cases.

There are still more features and improvements I want to add, but I’m happy with how the project has evolved so far.

Built with Flutter and Dart.

#Flutter #Dart #FlutterDeveloper #Firebase #Firestore #Hive #BLoC #Cubit #MVVM #MobileDevelopment #SoftwareArchitecture #StudentDeveloper
