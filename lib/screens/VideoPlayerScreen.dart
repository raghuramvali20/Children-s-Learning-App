import 'package:flutter/material.dart';
import 'package:learner_app_v1/models/CourseData.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../services/UserService.dart';

class VideoPlayerScreen extends StatefulWidget {
  static const routeName = '/video';
  const VideoPlayerScreen({super.key});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  YoutubePlayerController? _controller;
  Lesson? _currentLesson;
  CourseItem? _nextItem;

  String? _userEmail;
  Set<String> _completedLessons = {};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final lesson = ModalRoute.of(context)!.settings.arguments as Lesson;
    _currentLesson = lesson;

    final index = solarSystemCourse.lessons.indexOf(lesson);
    if (index != -1 && index + 1 < solarSystemCourse.lessons.length) {
      _nextItem = solarSystemCourse.lessons[index + 1];
    } else {
      _nextItem = null;
    }

    final lastEmail = UserService.getLastLoggedIn();
    if (lastEmail != null) {
      _userEmail = lastEmail;
      final user = UserService.getUser(_userEmail!);
      _completedLessons = Set<String>.from(user?.progress[solarSystemCourse.id]?.keys ?? {});
    }

    final videoId = YoutubePlayer.convertUrlToId(lesson.lesson_video ?? '');
    if (videoId != null) {
      _controller = YoutubePlayerController(
        initialVideoId: videoId,
        flags: const YoutubePlayerFlags(autoPlay: true, mute: false),
      );
    }
  }

  Future<void> _persistMarkCompleted(String lessonId) async {
    if (_userEmail == null) return;
    if (_completedLessons.contains(lessonId)) return;

    await UserService.updateProgress(_userEmail!, solarSystemCourse.id, lessonId);
    setState(() {
      _completedLessons.add(lessonId);
    });
  }

  Future<void> _markCompleteAndExit() async {
    final lesson = _currentLesson;
    if (lesson == null) return;
    await _persistMarkCompleted(lesson.id);
    if (mounted) Navigator.pop(context, true);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lesson = _currentLesson;

    if (lesson == null) {
      return const Scaffold(
        body: Center(child: Text("No lesson provided")),
      );
    }

    final nextAvailable = _nextItem != null;
    final isNextQuiz = _nextItem is Quiz;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text(
          "Video Player",
          style: TextStyle(fontFamily: 'Fredoka', color: Colors.white, fontSize: 24),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context, false),
        ),
      ),
      body: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_controller != null)
              YoutubePlayer(controller: _controller!, showVideoProgressIndicator: true)
            else
              const Center(
                  child: Text("No video available",
                      style: TextStyle(fontFamily: "Fredoka", fontSize: 18, color: Colors.black54))),
            const SizedBox(height: 16),
            Text(lesson.title,
                style: const TextStyle(fontFamily: 'Fredoka', fontWeight: FontWeight.w700, fontSize: 20)),
            const SizedBox(height: 8),
            const Text("Watch this lesson to learn about the topic!", style: TextStyle(fontFamily: "Fredoka")),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.12), blurRadius: 6, offset: const Offset(0, 3))],
              ),
              child: Row(
                children: [
                  Icon(
                    nextAvailable ? (isNextQuiz ? Icons.quiz : Icons.play_circle) : Icons.lock,
                    color: nextAvailable ? (isNextQuiz ? Colors.blue : Colors.orange) : Colors.grey,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      nextAvailable ? (isNextQuiz ? "Next: Quiz" : "Next: Video") : "No next item",
                      style: const TextStyle(fontFamily: "Fredoka", fontWeight: FontWeight.w500),
                    ),
                  ),
                  if (_nextItem != null && _completedLessons.contains(_nextItem!.id))
                    const Icon(Icons.check_circle, color: Colors.green),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _markCompleteAndExit,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pinkAccent,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    child: const Text("Mark Complete", style: TextStyle(fontFamily: "Fredoka", fontSize: 16, color: Colors.white)),
                  ),
                ),
               
              ],
            )
          ],
        ),
      ),
    );
  }
}
