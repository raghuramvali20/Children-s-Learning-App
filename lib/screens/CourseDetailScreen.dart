import 'package:flutter/material.dart';
import 'package:learner_app_v1/services/CourseService.dart';
import 'package:learner_app_v1/screens/VideoPlayerScreen.dart';
import 'package:learner_app_v1/screens/QuizScreen.dart';
import 'package:learner_app_v1/screens/CertificatesScreen.dart';
import 'package:learner_app_v1/models/CourseData.dart';
import '../services/UserService.dart';

// Assume this helper is defined somewhere accessible

class CourseDetailScreen extends StatefulWidget {
  static const routeName = '/course';
  const CourseDetailScreen({super.key});

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  String? _userEmail;
  String? _courseId;
  CourseData? _course;
  Map<String, bool> _completedLessons = {};
  bool _finalQuizPassed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_courseId == null) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is String) {
        _courseId = args;
        _course = getCourseById(_courseId!);
        _initUserData();
      }
    }
  }

  Future<void> _initUserData() async {
    final email = UserService.getLastLoggedIn();
    if (email == null || _courseId == null) return;

    final user = UserService.getUser(email);
    if (user == null) return;

    final progress = Map<String, bool>.from(user.progress[_courseId!] ?? {});
    final finalQuizPassed = progress['quiz_final'] == true;

    setState(() {
      _userEmail = email;
      _completedLessons = progress;
      _finalQuizPassed = finalQuizPassed;
    });
  }

  Future<void> _markLessonCompleted(String lessonId) async {
    if (_userEmail == null || _courseId == null) return;
    await UserService.updateProgress(_userEmail!, _courseId!, lessonId);
    setState(() {
      _completedLessons[lessonId] = true;
      if (lessonId == 'quiz_final') _finalQuizPassed = true;
    });
  }

  bool _isLessonUnlocked(int index) {
    if (index == 0) return true;
    final prevLessonId = _course?.lessons[index - 1].id;
    return prevLessonId != null && _completedLessons[prevLessonId] == true;
  }

  @override
  Widget build(BuildContext context) {
    if (_course == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Course Details')),
        body: const Center(child: Text('Course not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Course Details',
          style: TextStyle(fontFamily: 'Fredoka', fontSize: 32)
        ),
        backgroundColor: Colors.pink,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.asset(
                _course!.imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                height: 200,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _course!.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: "Fredoka"),
            ),
            const SizedBox(height: 8),
            Text(
              _course!.description,
              style: const TextStyle(fontFamily: 'Fredoka', fontWeight: FontWeight.w400, fontSize: 20),
            ),
            const SizedBox(height: 10),
            const Text(
              "Lessons",
              style: TextStyle(fontFamily: "Fredoka", fontWeight: FontWeight.w700, fontSize: 16),
            ),
            const SizedBox(height: 10),
            Column(
              children: _course!.lessons.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final completed = _completedLessons[item.id] == true;
                final unlocked = _isLessonUnlocked(index);
                final isQuiz = item is Quiz;

                final gradientColors = unlocked
                    ? (isQuiz
                        ? [Colors.lightBlueAccent, Colors.blue, Colors.teal]
                        : [Colors.pink, Colors.purple, Colors.deepPurple])
                    : [Colors.grey.shade400, Colors.grey.shade300];

                final icon = unlocked ? (isQuiz ? Icons.quiz : Icons.play_circle) : Icons.lock;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: GestureDetector(
                    onTap: unlocked
                        ? () async {
                            bool? result;
                            if (item is Lesson && item.lesson_video != null) {
                              result = await Navigator.of(context).pushNamed(VideoPlayerScreen.routeName, arguments: item) as bool?;
                            } else if (item is Quiz) {
                              result = await Navigator.of(context).pushNamed(QuizScreen.routeName, arguments: item) as bool?;
                            }
                            if (result == true) await _markLessonCompleted(item.id);
                            setState(() {}); // refresh UI anyway
                          }
                        : null,
                    child: Container(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: LinearGradient(colors: gradientColors)),
                      width: double.infinity,
                      height: 100,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Icon(icon, size: 36, color: unlocked ? Colors.white : Colors.grey.shade700),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                item.title,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontFamily: 'Fredoka',
                                  color: unlocked ? Colors.white : Colors.grey.shade700,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Icon(completed ? Icons.check_circle : Icons.radio_button_unchecked,
                                color: completed ? Colors.greenAccent : Colors.white),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: _finalQuizPassed
                  ? () {
                      Navigator.of(context).pushNamed(CertificatesScreen.routeName);
                    }
                  : null,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: _finalQuizPassed
                      ? const LinearGradient(colors: [Colors.orange, Colors.deepOrange])
                      : LinearGradient(colors: [Colors.grey.shade400, Colors.grey.shade300]),
                ),
                width: double.infinity,
                height: 100,
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.card_membership, color: _finalQuizPassed ? Colors.white : Colors.grey.shade700, size: 36),
                      const SizedBox(width: 10),
                      Text(
                        'Certificate',
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: 'Fredoka',
                          color: _finalQuizPassed ? Colors.white : Colors.grey.shade700,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
