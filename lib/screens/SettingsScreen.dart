import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../services/UserService.dart';
import 'LoginScreen.dart';

class SettingsScreen extends StatefulWidget {
  static const routeName = '/settings';
  final Function(bool)? onThemeToggle; // Callback to MyApp

  const SettingsScreen({super.key, this.onThemeToggle});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _username = 'User';
  String _email = 'user@example.com';
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadThemePreference();
  }

  Future<void> _loadUserData() async {
    final lastEmail = UserService.getLastLoggedIn();
    if (lastEmail != null && lastEmail.isNotEmpty) {
      final user = UserService.getUser(lastEmail);
      if (!mounted) return;
      setState(() {
        _username = user?.username ?? 'User';
        _email = user?.mail ?? lastEmail;
      });
    }
  }

  void _loadThemePreference() {
    final box = Hive.box('settings');
    setState(() {
      _isDarkMode = box.get('isDarkMode', defaultValue: false);
    });
  }

  void _toggleDarkMode(bool value) {
    final box = Hive.box('settings');
    box.put('isDarkMode', value);
    setState(() => _isDarkMode = value);
    widget.onThemeToggle?.call(value); // Notify MyApp
  }

  void _confirmLogout() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              _logout();
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Future<void> _logout() async {
    await UserService.clearSession(); // ✅ clear last logged-in session
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Logged out successfully')),
    );

    Navigator.of(context).pushReplacementNamed(LoginScreen.routeName);
  }

  void _showAbout() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('About'),
        content: const Text(
          'Learner App v1.0\n\n'
          'Learn interactively with videos and quizzes.\n'
          'Developed with Flutter & Hive.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.lightBlue,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 255, 100, 152),
                  Color.fromARGB(255, 157, 100, 255),
                  Color.fromARGB(255, 100, 208, 255),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.person, size: 40, color: Colors.white),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _username,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Fredoka',
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _email,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                const SizedBox(height: 12),
                SwitchListTile(
                  title: const Text('Dark Mode'),
                  value: _isDarkMode,
                  onChanged: _toggleDarkMode,
                  secondary: const Icon(Icons.dark_mode),
                ),
                ListTile(
                  title: const Text('Notifications'),
                  leading: const Icon(Icons.notifications),
                  onTap: () {},
                ),
                ListTile(
                  title: const Text('About'),
                  leading: const Icon(Icons.info),
                  onTap: _showAbout,
                ),
                const Divider(thickness: 1),
                ListTile(
                  title: const Text('Logout'),
                  leading: const Icon(Icons.logout, color: Colors.red),
                  onTap: _confirmLogout,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
