import 'package:flutter/material.dart';
import 'LoginScreen.dart';
import 'HomeScreen.dart';
import '../services/UserService.dart';

class SplashScreen extends StatefulWidget {
  static const routeName = '/splash';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Delay to show splash screen
    Future.delayed(const Duration(seconds: 2), () async {
      if (!mounted) return;

      // ✅ Use session box to get last logged-in email
      final lastLoggedInMail = UserService.getLastLoggedIn();

      // Check if the user exists in Hive
      if (lastLoggedInMail != null && lastLoggedInMail.isNotEmpty) {
        final user = UserService.getUser(lastLoggedInMail);
        if (user != null) {
          Navigator.of(context).pushReplacementNamed(
            HomeScreen.routeName,
            arguments: lastLoggedInMail,
          );
          return;
        }
      }

      // If no valid session, go to login
      Navigator.of(context).pushReplacementNamed(LoginScreen.routeName);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleStyle = theme.textTheme.titleLarge ??
        theme.textTheme.headlineSmall ??
        const TextStyle(fontSize: 24, fontWeight: FontWeight.bold);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 255, 100, 152),
              Color.fromARGB(255, 157, 100, 255),
              Color.fromARGB(255, 100, 208, 255),
              Color.fromARGB(255, 100, 185, 255),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  'assets/images/icon_transparent.png',
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Learner App',
                style: titleStyle.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 12),
              const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
