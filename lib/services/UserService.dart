import 'package:hive_flutter/hive_flutter.dart';
import '../models/User.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

String hashPassword(String password) {
  final bytes = utf8.encode(password);
  return sha256.convert(bytes).toString();
}

class UserService {
  static Box get _userBox => Hive.box('users');
  static Box get _sessionBox => Hive.box('session');

  static Future<bool> registerUser(String username, String mail, String password) async {
    if (!Hive.isBoxOpen('users')) await Hive.openBox('users');
    if (_userBox.containsKey(mail)) return false;

    final user = User(
      username: username,
      mail: mail,
      passwordHash: hashPassword(password),
    );

    await _userBox.put(mail, user.toJson());
    return true;
  }

  static Future<User?> loginUser(String mail, String password) async {
    if (!Hive.isBoxOpen('users')) await Hive.openBox('users');

    final raw = _userBox.get(mail);
    if (raw == null) return null;

    final user = User.fromJson(Map<dynamic, dynamic>.from(raw));
    if (user.passwordHash == hashPassword(password)) {
      await setLastLoggedIn(mail);
      return user;
    }
    return null;
  }

  static Future<void> setLastLoggedIn(String mail) async {
    if (!Hive.isBoxOpen('session')) await Hive.openBox('session');
    await _sessionBox.put('lastLoggedIn', mail);
  }

  static String? getLastLoggedIn() {
    if (!Hive.isBoxOpen('session')) Hive.openBox('session');
    final value = _sessionBox.get('lastLoggedIn');
    return value is String && value.isNotEmpty ? value : null;
  }

  static Future<void> clearSession() async {
    if (!Hive.isBoxOpen('session')) await Hive.openBox('session');
    await _sessionBox.delete('lastLoggedIn');
  }

  static Future<void> updateProgress(String mail, String courseId, String lessonId) async {
    if (!Hive.isBoxOpen('users')) await Hive.openBox('users');
    final raw = _userBox.get(mail);
    if (raw == null) return;

    final user = User.fromJson(Map<dynamic, dynamic>.from(raw));
    user.progress[courseId] ??= {};
    user.progress[courseId]![lessonId] = true;
    await _userBox.put(mail, user.toJson());
  }

  static User? getUser(String mail) {
    if (!Hive.isBoxOpen('users')) Hive.openBox('users');
    final raw = _userBox.get(mail);
    if (raw == null) return null;
    return User.fromJson(Map<dynamic, dynamic>.from(raw));
  }

  static Future<bool> updatePassword(String mail, String currentPassword, String newPassword) async {
    if (!Hive.isBoxOpen('users')) await Hive.openBox('users');
    final raw = _userBox.get(mail);
    if (raw == null) return false;

    final user = User.fromJson(Map<dynamic, dynamic>.from(raw));
    if (user.passwordHash != hashPassword(currentPassword)) return false;

    user.passwordHash = hashPassword(newPassword);
    await _userBox.put(mail, user.toJson());
    return true;
  }

  static Future<void> clearAll() async {
    if (!Hive.isBoxOpen('users')) await Hive.openBox('users');
    await _userBox.clear();
  }
}
