import 'package:flutter/material.dart';
import 'package:learner_app_v1/screens/CertificatesScreen.dart';
import 'package:learner_app_v1/screens/CourseDetailScreen.dart';
import 'package:learner_app_v1/screens/HomeScreen.dart';
import 'package:learner_app_v1/services/CourseService.dart';
import '../services/UserService.dart';

class ProgressTrackerScreen extends StatefulWidget {
  static const routeName = '/progress';
  const ProgressTrackerScreen({super.key});

  @override
  State<ProgressTrackerScreen> createState() => _ProgressTrackerScreenState();
}

class _ProgressTrackerScreenState extends State<ProgressTrackerScreen> {
  int _selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    final mail = UserService.getLastLoggedIn();
    final user = mail != null ? UserService.getUser(mail) : null;
    final progress = user?.progress ?? {};

    return Scaffold(
      appBar: AppBar(
        title: const Text('Progress Tracker'),
        backgroundColor: Colors.deepPurple,
      ),
      body: progress.isEmpty
          ? const Center(
              child: Text(
                'No progress data available.',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: progress.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final courseId = progress.keys.elementAt(index);
                final lessonsProgress = progress[courseId] ?? {};
                final courseData = getCourseById(courseId);
                final totalLessons = courseData?.lessons.length ?? 0;
                final completedCount = lessonsProgress.values.where((c) => c).length;

                // Calculate progress percentage
                final double progressPercent =
                    totalLessons > 0 ? completedCount / totalLessons : 0.0;

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  child: ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    title: Text(
                      courseData?.title ?? courseId,
                      style:
                          const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),
                        LinearProgressIndicator(
                          value: progressPercent,
                          minHeight: 8,
                          backgroundColor: Colors.grey.shade300,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.deepPurple),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${(progressPercent * 100).toStringAsFixed(0)}% completed',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                    trailing: const Icon(Icons.chevron_right, color: Colors.deepPurple),
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => CourseDetailScreen(),
                        settings: RouteSettings(arguments: courseId),
                      ));
                    },
                  ),
                );
              },
            ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'Progress'),
          BottomNavigationBarItem(icon: Icon(Icons.card_membership), label: 'Certificate'),
        ],
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, HomeScreen.routeName);
              break;
            case 1:
              Navigator.pushReplacementNamed(context, ProgressTrackerScreen.routeName);
              break;
            case 2:
              Navigator.pushReplacementNamed(context, CertificatesScreen.routeName);
              break;
          }
        },
      ),
    );
  }
}
