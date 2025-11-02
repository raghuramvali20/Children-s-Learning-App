import 'package:flutter/material.dart';
import 'package:learner_app_v1/screens/HomeScreen.dart';
import 'package:learner_app_v1/screens/ProgressTrackerScreen.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart';
import 'dart:io';
import '../services/UserService.dart';
import '../services/CourseService.dart';
import '../models/CourseData.dart';

class CertificatesScreen extends StatefulWidget {
  static const routeName = '/certificates';
  const CertificatesScreen({super.key});

  @override
  State<CertificatesScreen> createState() => _CertificatesScreenState();
}

class _CertificatesScreenState extends State<CertificatesScreen> {
  String? _userEmail;
  int _selectedIndex = 2;

  CourseData? _course;
  bool _courseCompleted = false;

  @override
  void initState() {
    super.initState();
    _loadUserAndProgress();
  }

  Future<void> _loadUserAndProgress() async {
    final email = UserService.getLastLoggedIn();
    if (email == null) return;

    final user = UserService.getUser(email);
    if (user == null) return;

    final course = getCourseById(solarSystemCourse.id); // For example, use real course ID logic here

    final progress = user.progress[course!.id] ?? {};
    final completedLessonsCount = progress.values.where((v) => v).length;
    final isCompleted = completedLessonsCount >= course.lessons.length;

    setState(() {
      _userEmail = email;
      _course = course;
      _courseCompleted = isCompleted;
    });
  }

  Future<void> _generateAndOpenCertificate() async {
    if (_userEmail == null || _course == null) return;

    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) {
          return pw.Container(
            padding: const pw.EdgeInsets.all(30),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColor.fromHex('#673AB7'), width: 4),
              borderRadius: const pw.BorderRadius.all(pw.Radius.circular(20)),
            ),
            child: pw.Column(
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                pw.Text('Certificate of Completion',
                    style: pw.TextStyle(fontSize: 32, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#512DA8'))),
                pw.SizedBox(height: 25),
                pw.Text('This certifies that',
                    style: pw.TextStyle(fontSize: 20)),
                pw.SizedBox(height: 15),
                pw.Text(_userEmail!,
                    style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 15),
                pw.Text('has successfully completed the course',
                    style: pw.TextStyle(fontSize: 20)),
                pw.SizedBox(height: 12),
                pw.Text('"${_course!.title}"',
                    style: pw.TextStyle(fontSize: 22, fontStyle: pw.FontStyle.italic)),
                pw.SizedBox(height: 40),
                pw.Text('Date: ${DateTime.now().toLocal().toString().split(' ')[0]}',
                    style: pw.TextStyle(fontSize: 16))
              ],
            ),
          );
        },
      ),
    );

    final appDir = await getApplicationDocumentsDirectory();
    final file = File('${appDir.path}/certificate_${_userEmail!}.pdf');
    await file.writeAsBytes(await pdf.save());

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Certificate generated at ${file.path}')),
    );

    await OpenFile.open(file.path);
  }

  @override
  Widget build(BuildContext context) {
    if (_userEmail == null || _course == null) {
      return const Scaffold(
          body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Certificates'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: _courseCompleted
            ? SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.deepPurple, width: 2),
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.deepPurple.shade50,
                      ),
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Certificate of Completion',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.deepPurple.shade700,
                              )),
                          const SizedBox(height: 20),
                          Text('This certifies that',
                              style: TextStyle(fontSize: 18)),
                          const SizedBox(height: 12),
                          Text(_userEmail!,
                              style: const TextStyle(
                                  fontSize: 22, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 12),
                          Text('has successfully completed the course',
                              style: TextStyle(fontSize: 18)),
                          const SizedBox(height: 10),
                          Text(
                            '"${_course!.title}"',
                            style: const TextStyle(
                                fontSize: 20,
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 30),
                          Text(
                              'Date: ${DateTime.now().toLocal().toString().split(' ')[0]}',
                              style: const TextStyle(fontSize: 16)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.download),
                      label: const Text('Download Certificate'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 24),
                        textStyle: const TextStyle(
                            fontSize: 18, fontFamily: 'Fredoka'),
                      ),
                      onPressed: _generateAndOpenCertificate,
                    ),
                  ],
                ),
              )
            : const Center(
                child: Text(
                  'Complete any Course to unlock your certificate.',
                  style: TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ),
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
