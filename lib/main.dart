import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:learner_app_v1/themes/dark_theme.dart';
import 'package:learner_app_v1/themes/light_theme.dart';
import 'screens/SplashScreen.dart';
import 'screens/LoginScreen.dart';
import 'screens/SignupScreen.dart';
import 'screens/HomeScreen.dart';
import 'screens/CourseDetailScreen.dart';
import 'screens/ProfileScreen.dart';
import 'screens/ProgressTrackerScreen.dart';
import 'screens/QuizScreen.dart';
import 'screens/SettingsScreen.dart';
import 'screens/CertificatesScreen.dart';
import 'screens/VideoPlayerScreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  await Hive.openBox('users');    // Stores user accounts
  await Hive.openBox('settings'); // Stores theme preference
  await Hive.openBox('session');  // Stores last logged-in session

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    final box = Hive.box('settings');
    _isDarkMode = box.get('isDarkMode', defaultValue: false);
  }

  void _toggleTheme(bool value) {
    final box = Hive.box('settings');
    box.put('isDarkMode', value);
    setState(() {
      _isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: Hive.box('settings').listenable(),
      builder: (context, box, _) {
        final isDark = box.get('isDarkMode', defaultValue: false);
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Learner App',
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          initialRoute: SplashScreen.routeName,
          routes: {
            SplashScreen.routeName: (ctx) => const SplashScreen(),
            LoginScreen.routeName: (ctx) => const LoginScreen(),
            SignupScreen.routeName: (ctx) => const SignupScreen(),
            HomeScreen.routeName: (ctx) => const HomeScreen(),
            CourseDetailScreen.routeName: (ctx) => const CourseDetailScreen(),
            ProfileScreen.routeName: (ctx) => const ProfileScreen(),
            ProgressTrackerScreen.routeName: (ctx) => const ProgressTrackerScreen(),
            QuizScreen.routeName: (ctx) => const QuizScreen(),
            SettingsScreen.routeName: (ctx) => SettingsScreen(onThemeToggle: _toggleTheme),
            CertificatesScreen.routeName: (ctx) => const CertificatesScreen(),
            VideoPlayerScreen.routeName: (ctx) => const VideoPlayerScreen(),
          },
        );
      },
    );
  }
}
