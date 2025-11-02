import 'package:learner_app_v1/models/CourseData.dart'; // your class definitions file

final List<CourseData> allCourses = [
  solarSystemCourse,
  // other courses
];

CourseData? getCourseById(String id) {
  try {
    return allCourses.firstWhere((course) => course.id == id);
  } catch (_) {
    return null;
  }
}
