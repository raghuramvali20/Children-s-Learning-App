# 📘 Learner App (Flutter)

**Learner App** is an interactive and comprehensive e-learning platform developed using **Flutter** to deliver an engaging and accessible educational experience across multiple devices. The application integrates essential learning features such as user authentication, course browsing, progress tracking, quizzes, and certificate generation — all within a clean and user-friendly interface.

---

## 🚀 Project Overview

Learner App provides a modern, modular, and performance-optimized environment for interactive learning. With dedicated screens for login, course details, profiles, quizzes, and settings, it offers a structured and intuitive learning journey to users.

Built with **Flutter’s cross-platform capabilities**, the app runs seamlessly on both **Android** and **iOS**. It uses **Hive** for local data storage, ensuring offline access and persistent sessions.  

---

## 🎯 Project Objectives

- To build a **cross-platform** learning application using Flutter.
- To provide **interactive and self-paced** learning experiences.
- To implement **user authentication, quizzes, and certification** workflows.
- To ensure **offline access** and **persistent user sessions** with Hive.
- To deliver a **responsive and adaptive UI** supporting both light and dark themes.
- To enhance engagement through **multimedia and progress tracking**.

---

## 🧠 Key Features

- 🔐 **User Authentication** (login, signup, logout)
- 📚 **Course Browsing** with lessons, videos, and resources
- 🧾 **Progress Tracking** and lesson unlocking system
- 🧩 **Quiz System** with scoring and result evaluation
- 🏆 **Certificate Generation (PDF)** upon course completion
- 🌓 **Theme Switching (Light/Dark Mode)**
- 💾 **Offline Storage** using Hive for users and preferences
- 🎥 **Embedded Video Lessons** for interactive learning
- ⚡ **Smooth Navigation** and state management
- 📱 **Responsive Design** for mobile and tablet screens

---

## 🧩 Key Requirements

| Category | Requirement |
|-----------|-------------|
| Framework | Flutter (>=3.0.0) |
| Language | Dart |
| Local Storage | Hive |
| PDF Generation | pdf (Flutter package) |
| Video Playback | video_player |
| UI Framework | Material Design |
| IDE | Android Studio / VS Code |
| SDK | Android SDK, iOS SDK (optional) |

---

## ⚙️ Installation & Setup

Follow these steps to set up the project locally:

### 1️⃣ Clone the repository
```bash
git clone https://github.com/your-username/learner_app.git
```

### 2️⃣ Navigate to the project directory
```bash
cd learner_app
```

### 3️⃣ Get all dependencies
```bash
flutter pub get
```

### 4️⃣ Run the project
```bash
flutter run
```

> 💡 You can run it on an Android emulator, iOS simulator, or connected device.

---

## 📂 Project Folder Structure

```
d:/programs/projects/learner_app_v1/
├─] .dart_tool/ (ignored)
├─] .flutter-plugins-dependencies (ignored)
├── .gitignore
├─] .idea/ (ignored)
├── .metadata
├── .vscode/
│   └── settings.json
├── analysis_options.yaml
├── android/
│   ├── .gitignore
│   ├─] .gradle/ (ignored)
│   ├── .kotlin/
│   │   ├── errors/
│   │   │   ├── errors-1760711085757.log
│   │   │   └── errors-1760951514005.log
│   │   └── sessions/
│   ├── app/
│   │   ├── build.gradle.kts
│   │   └── src/
│   │       ├── debug/
│   │       │   └── AndroidManifest.xml
│   │       ├── main/
│   │       │   ├── AndroidManifest.xml
│   │       │   ├── java/
│   │       │   │   └── io/
│   │       │   │       └── flutter/
│   │       │   │           └── plugins/
│   │       │   │               └── GeneratedPluginRegistrant.java
│   │       │   ├── kotlin/
│   │       │   │   └── com/
│   │       │   │       └── example/
│   │       │   │           └── learner_app_v1/
│   │       │   │               └── MainActivity.kt
│   │       │   └── res/
│   │       │       ├── drawable/
│   │       │       │   └── launch_background.xml
│   │       │       ├── drawable-v21/
│   │       │       │   └── launch_background.xml
│   │       │       ├── mipmap-hdpi/
│   │       │       │   └── ic_launcher.png
│   │       │       ├── mipmap-mdpi/
│   │       │       │   └── ic_launcher.png
│   │       │       ├── mipmap-xhdpi/
│   │       │       │   └── ic_launcher.png
│   │       │       ├── mipmap-xxhdpi/
│   │       │       │   └── ic_launcher.png
│   │       │       ├── mipmap-xxxhdpi/
│   │       │       │   └── ic_launcher.png
│   │       │       ├── values/
│   │       │       │   └── styles.xml
│   │       │       └── values-night/
│   │       │           └── styles.xml
│   │       └── profile/
│   │           └── AndroidManifest.xml
│   ├── build/
│   │   └── reports/
│   │       └── problems/
│   │           └── problems-report.html
│   ├── build.gradle.kts
│   ├── gradle/
│   │   └── wrapper/
│   │       ├── gradle-wrapper.jar
│   │       └── gradle-wrapper.properties
│   ├── gradle.properties
│   ├─] gradlew (ignored)
│   ├─] gradlew.bat (ignored)
│   ├── learner_app_v1_android.iml
│   ├─] local.properties (ignored)
│   └── settings.gradle.kts
├── assets/
│   ├── fonts/
│   │   ├── Fredoka-Bold.ttf
│   │   └── Fredoka-Regular.ttf
│   └── images/
│       ├── icon_transparent.png
│       ├── learner_app.png
│       └── solar-system.png
├─] build/ (ignored)
├── ios/
│   ├── .gitignore
│   ├── Flutter/
│   │   ├── AppFrameworkInfo.plist
│   │   ├── Debug.xcconfig
│   │   ├─] ephemeral/ (ignored)
│   │   ├─] flutter_export_environment.sh (ignored)
│   │   ├─] Generated.xcconfig (ignored)
│   │   └── Release.xcconfig
│   ├── Runner/
│   │   ├── AppDelegate.swift
│   │   ├── Assets.xcassets/
│   │   │   ├── AppIcon.appiconset/
│   │   │   │   ├── Contents.json
│   │   │   │   ├── Icon-App-1024x1024@1x.png
│   │   │   │   ├── Icon-App-20x20@1x.png
│   │   │   │   ├── Icon-App-20x20@2x.png
│   │   │   │   ├── Icon-App-20x20@3x.png
│   │   │   │   ├── Icon-App-29x29@1x.png
│   │   │   │   ├── Icon-App-29x29@2x.png
│   │   │   │   ├── Icon-App-29x29@3x.png
│   │   │   │   ├── Icon-App-40x40@1x.png
│   │   │   │   ├── Icon-App-40x40@2x.png
│   │   │   │   ├── Icon-App-40x40@3x.png
│   │   │   │   ├── Icon-App-50x50@1x.png
│   │   │   │   ├── Icon-App-50x50@2x.png
│   │   │   │   ├── Icon-App-57x57@1x.png
│   │   │   │   ├── Icon-App-57x57@2x.png
│   │   │   │   ├── Icon-App-60x60@2x.png
│   │   │   │   ├── Icon-App-60x60@3x.png
│   │   │   │   ├── Icon-App-72x72@1x.png
│   │   │   │   ├── Icon-App-72x72@2x.png
│   │   │   │   ├── Icon-App-76x76@1x.png
│   │   │   │   ├── Icon-App-76x76@2x.png
│   │   │   │   └── Icon-App-83.5x83.5@2x.png
│   │   │   └── LaunchImage.imageset/
│   │   │       ├── Contents.json
│   │   │       ├── LaunchImage.png
│   │   │       ├── LaunchImage@2x.png
│   │   │       ├── LaunchImage@3x.png
│   │   │       └── README.md
│   │   ├── Base.lproj/
│   │   │   ├── LaunchScreen.storyboard
│   │   │   └── Main.storyboard
│   │   ├─] GeneratedPluginRegistrant.h (ignored)
│   │   ├─] GeneratedPluginRegistrant.m (ignored)
│   │   ├── Info.plist
│   │   └── Runner-Bridging-Header.h
│   ├── Runner.xcodeproj/
│   │   ├── project.pbxproj
│   │   ├── project.xcworkspace/
│   │   │   ├── contents.xcworkspacedata
│   │   │   └── xcshareddata/
│   │   │       ├── IDEWorkspaceChecks.plist
│   │   │       └── WorkspaceSettings.xcsettings
│   │   └── xcshareddata/
│   │       └── xcschemes/
│   │           └── Runner.xcscheme
│   ├── Runner.xcworkspace/
│   │   ├── contents.xcworkspacedata
│   │   └── xcshareddata/
│   │       ├── IDEWorkspaceChecks.plist
│   │       └── WorkspaceSettings.xcsettings
│   └── RunnerTests/
│       └── RunnerTests.swift
├─] learner_app_v1.iml (ignored)
├── lib/
│   ├── main.dart
│   ├── models/
│   │   ├── CourseData.dart
│   │   └── User.dart
│   ├── screens/
│   │   ├── CertificatesScreen.dart
│   │   ├── CourseDetailScreen.dart
│   │   ├── HomeScreen.dart
│   │   ├── html.html
│   │   ├── LoginScreen.dart
│   │   ├── ProfileScreen.dart
│   │   ├── ProgressTrackerScreen.dart
│   │   ├── QuizScreen.dart
│   │   ├── SettingsScreen.dart
│   │   ├── SignupScreen.dart
│   │   ├── SplashScreen.dart
│   │   └── VideoPlayerScreen.dart
│   ├── services/
│   │   ├── CourseService.dart
│   │   └── UserService.dart
│   ├── themes/
│   │   ├── base_text_theme.dart
│   │   ├── dark_theme.dart
│   │   └── light_theme.dart
│   └── widgets/
│       └── CustomAppBar.dart
├── linux/
│   ├── .gitignore
│   ├── CMakeLists.txt
│   ├── flutter/
│   │   ├── CMakeLists.txt
│   │   ├─] ephemeral/ (ignored)
│   │   ├── generated_plugins.cmake
│   │   ├── generated_plugin_registrant.cc
│   │   └── generated_plugin_registrant.h
│   └── runner/
│       ├── CMakeLists.txt
│       ├── main.cc
│       ├── my_application.cc
│       └── my_application.h
├── macos/
│   ├── .gitignore
│   ├── Flutter/
│   │   ├─] ephemeral/ (ignored)
│   │   ├── Flutter-Debug.xcconfig
│   │   ├── Flutter-Release.xcconfig
│   │   └── GeneratedPluginRegistrant.swift
│   ├── Runner/
│   │   ├── AppDelegate.swift
│   │   ├── Assets.xcassets/
│   │   │   └── AppIcon.appiconset/
│   │   │       ├── app_icon_1024.png
│   │   │       ├── app_icon_128.png
│   │   │       ├── app_icon_16.png
│   │   │       ├── app_icon_256.png
│   │   │       ├── app_icon_32.png
│   │   │       ├── app_icon_512.png
│   │   │       ├── app_icon_64.png
│   │   │       └── Contents.json
│   │   ├── Base.lproj/
│   │   │   └── MainMenu.xib
│   │   ├── Configs/
│   │   │   ├── AppInfo.xcconfig
│   │   │   ├── Debug.xcconfig
│   │   │   ├── Release.xcconfig
│   │   │   └── Warnings.xcconfig
│   │   ├── DebugProfile.entitlements
│   │   ├── Info.plist
│   │   ├── MainFlutterWindow.swift
│   │   └── Release.entitlements
│   ├── Runner.xcodeproj/
│   │   ├── project.pbxproj
│   │   ├── project.xcworkspace/
│   │   │   └── xcshareddata/
│   │   │       └── IDEWorkspaceChecks.plist
│   │   └── xcshareddata/
│   │       └── xcschemes/
│   │           └── Runner.xcscheme
│   ├── Runner.xcworkspace/
│   │   ├── contents.xcworkspacedata
│   │   └── xcshareddata/
│   │       └── IDEWorkspaceChecks.plist
│   └── RunnerTests/
│       └── RunnerTests.swift
├── pubspec.lock
├── pubspec.yaml
├── README.md
├── test/
│   └── widget_test.dart
├── web/
│   ├── favicon.png
│   ├── icons/
│   │   ├── Icon-192.png
│   │   ├── Icon-512.png
│   │   ├── Icon-maskable-192.png
│   │   └── Icon-maskable-512.png
│   ├── index.html
│   └── manifest.json
└── windows/
    ├── .gitignore
    ├── CMakeLists.txt
    ├── flutter/
    │   ├── CMakeLists.txt
    │   ├─] ephemeral/ (ignored)
    │   ├── generated_plugins.cmake
    │   ├── generated_plugin_registrant.cc
    │   └── generated_plugin_registrant.h
    └── runner/
        ├── CMakeLists.txt
        ├── flutter_window.cpp
        ├── flutter_window.h
        ├── main.cpp
        ├── resource.h
        ├── resources/
        │   └── app_icon.ico
        ├── runner.exe.manifest
        ├── Runner.rc
        ├── utils.cpp
        ├── utils.h
        ├── win32_window.cpp
        └── win32_window.h
```

---

## 💡 Technical Highlights

- **State Management:** Flutter’s reactive widgets with setState and structured routing.
- **Local Storage:** Hive database for offline mode and persistent sessions.
- **PDF Certificates:** Auto-generated certificates using the `pdf` package.
- **Responsive UI:** MediaQuery and LayoutBuilder for device adaptability.
- **Theme Management:** Dynamic light/dark theme toggling.
- **Performance:** Lazy loading, efficient caching, and optimized builds.

---

## 🧩 Challenges Solved

- Maintaining **state consistency** across multiple screens.
- Handling **data persistence** using Hive for offline sessions.
- Ensuring **cross-device compatibility** with responsive layouts.
- Implementing **smooth video playback** and embedded multimedia lessons.

---

## 🚧 Future Enhancements

- ☁️ Cloud synchronization and online backup  
- 🤖 AI-based course recommendations  
- 🕹️ Gamification and badges for learner engagement  
- 🌍 Multilingual support  
- 💬 Social learning features (community, discussions)  
- 📊 Advanced analytics and progress reports  
- 📺 Offline video access  

---

## 🧑‍💻 Author

**Mohana Raghu Rami Reddy**  
Btech Student | Flutter Enthusiast  
📍 Guntur, India  
📧 raghuramvali4.com  
🔗 LinkedIn:www.linkedin.com/in/mohana-raghu-rami-reddy-vali | GitHub: https://github.com/raghuramvali20

---

## 📄 License

This project is licensed under the **MIT License** — feel free to use and modify it for educational or personal use.

---

⭐ **If you like this project, consider giving it a star on GitHub!**  
Together, let’s make learning more accessible and engaging 🚀
