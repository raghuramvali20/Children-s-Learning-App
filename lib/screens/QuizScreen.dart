import 'package:flutter/material.dart';
import '../models/CourseData.dart';
import '../services/UserService.dart';

class QuizScreen extends StatefulWidget {
  static const routeName = '/quiz';
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  Quiz? _quiz;
  String? _userEmail;
  int _currentQuestionIndex = 0;
  Map<int, int> _selectedAnswers = {};
  bool _showResults = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments as Quiz;
    _quiz = args;

    final email = UserService.getLastLoggedIn();
    if (email != null) _userEmail = email;
  }

  void _selectAnswer(int index) {
    if (_showResults) return;
    setState(() {
      _selectedAnswers[_currentQuestionIndex] = index;
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < (_quiz!.quiz.length - 1)) {
      setState(() {
        _currentQuestionIndex++;
      });
    } else {
      _showQuizResults();
    }
  }

  void _showQuizResults() async {
    setState(() => _showResults = true);

    int correctCount = 0;
    for (var i = 0; i < _quiz!.quiz.length; i++) {
      if (_selectedAnswers[i] == _quiz!.quiz[i].answer_index) correctCount++;
    }

    final total = _quiz!.quiz.length;
    final percent = (correctCount / total) * 100;
    final isFinalQuiz = _quiz!.id == 'quiz_final';
    final passed = percent >= 60;

    if (_userEmail != null && isFinalQuiz && passed) {
      await UserService.updateProgress(_userEmail!, solarSystemCourse.id, _quiz!.id);
    }

    // Update parent screen
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (_quiz == null) return const Scaffold(body: Center(child: Text("No quiz provided")));

    final question = _quiz!.quiz[_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(_quiz!.title, style: const TextStyle(fontFamily: 'Fredoka', fontSize: 20)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _showResults ? _buildResultSummary() : _buildQuizQuestion(question),
      ),
    );
  }

  Widget _buildQuizQuestion(QuizQuestion question) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Question ${_currentQuestionIndex + 1} / ${_quiz!.quiz.length}",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        const SizedBox(height: 16),
        Text(question.question, style: const TextStyle(fontSize: 18)),
        const SizedBox(height: 16),
        ...List.generate(
          question.options.length,
          (index) => Card(
            color: _selectedAnswers[_currentQuestionIndex] == index ? Colors.lightBlueAccent.withOpacity(0.5) : Colors.white,
            child: ListTile(title: Text(question.options[index]), onTap: () => _selectAnswer(index)),
          ),
        ),
        const Spacer(),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: _selectedAnswers.containsKey(_currentQuestionIndex) ? _nextQuestion : null,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent),
                child: Text(_currentQuestionIndex == _quiz!.quiz.length - 1 ? "Finish Quiz" : "Next Question"),
              ),
            ),
          ],
        )
      ],
    );
  }

  Widget _buildResultSummary() {
    int correctCount = 0;
    for (var i = 0; i < _quiz!.quiz.length; i++) {
      if (_selectedAnswers[i] == _quiz!.quiz[i].answer_index) correctCount++;
    }

    final total = _quiz!.quiz.length;
    final percent = ((correctCount / total) * 100).toStringAsFixed(0);
    final isFinalQuiz = _quiz!.id == 'quiz_final';
    final passed = double.parse(percent) >= 60;

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _quiz!.quiz.length + 1,
            itemBuilder: (ctx, index) {
              if (index == 0) {
                return Column(
                  children: [
                    Text('Quiz Completed!', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text('Score: $correctCount / ${_quiz!.quiz.length}', style: const TextStyle(fontSize: 18)),
                    Text('Percentage: $percent%'),
                    const SizedBox(height: 16),
                    if (isFinalQuiz)
                      Text(
                        passed ? 'Congratulations! You passed the final quiz.' : 'You did not pass. 60% required.',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                  ],
                );
              }

              final question = _quiz!.quiz[index - 1];
              final selected = _selectedAnswers[index - 1];
              final correct = question.answer_index;

              return Card(
                color: selected == correct ? Colors.greenAccent.withOpacity(0.5) : Colors.redAccent.withOpacity(0.5),
                child: ListTile(
                  title: Text(question.question),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your answer: ${selected != null ? question.options[selected] : "Not answered"}'),
                      Text('Correct answer: ${question.options[correct]}'),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).pop(passed),
            child: const Text('OK'),
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple, padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24)),
          ),
        ),
      ],
    );
  }
}
