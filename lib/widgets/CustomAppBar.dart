import 'package:flutter/material.dart';
import '../services/UserService.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  // ✅ Fetch the name of the last logged-in user using email as the key
  Future<String> _getUserName() async {
    final lastLoggedInMail = UserService.getLastLoggedIn();
    if (lastLoggedInMail == null) return 'User';

    final user = UserService.getUser(lastLoggedInMail);
    if (user == null || user.username.isEmpty) return 'User';

    return user.username; // ✅ Display user's name, not email
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: _getUserName(),
      builder: (context, snapshot) {
        final name = snapshot.data ?? 'User';
        return Container(
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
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
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Greeting Text with username
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hi, $name! 👋',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontFamily: 'Fredoka',
                          fontWeight: FontWeight.w100,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Ready to learn today?',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),

                  // Profile + Settings Icons
                  Row(
                    children: [
                      _circleIcon(Icons.person, () {
                        Navigator.of(context).pushNamed('/profile');
                      }),
                      const SizedBox(width: 12),
                      _circleIcon(Icons.settings, () {
                        Navigator.of(context).pushNamed('/settings');
                      }),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  static Widget _circleIcon(IconData icon, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white24,
        ),
        padding: const EdgeInsets.all(8),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(150);
}
