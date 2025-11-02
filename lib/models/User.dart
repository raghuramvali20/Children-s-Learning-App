class User {
  final String username;
  String passwordHash;
  final String mail;
  final Map<String, Map<String, bool>> progress;

  User({
    required this.username,
    required this.mail,
    required this.passwordHash,
    Map<String, Map<String, bool>>? progress,
  }) : progress = progress ?? {};

  Map<String, dynamic> toJson() {
    // Convert nested maps to JSON-safe maps
    final Map<String, dynamic> progressJson = {};
    progress.forEach((courseId, lessons) {
      final Map<String, dynamic> lessonsJson = {};
      lessons.forEach((lessonId, completed) {
        lessonsJson[lessonId] = completed;
      });
      progressJson[courseId] = lessonsJson;
    });

    return {
      'username': username,
      'passwordHash': passwordHash,
      'mail': mail,
      'progress': progressJson,
    };
  }

  factory User.fromJson(Map<dynamic, dynamic> json) {
    final rawProgress = json['progress'] as Map<dynamic, dynamic>? ?? {};
    final Map<String, Map<String, bool>> progress = {};

    rawProgress.forEach((courseKey, lessonsRaw) {
      final courseId = courseKey.toString();
      final lessonsMap = <String, bool>{};
      if (lessonsRaw is Map) {
        lessonsRaw.forEach((lessonKey, val) {
          final lessonId = lessonKey.toString();
          final bool completed = (val == true) || (val == 'true') || (val == 1);
          lessonsMap[lessonId] = completed;
        });
      }
      progress[courseId] = lessonsMap;
    });

    return User(
      username: json['username']?.toString() ?? '',
      mail: json['mail']?.toString() ?? '',
      passwordHash: json['passwordHash']?.toString() ?? '',
      progress: progress,
    );
  }
}