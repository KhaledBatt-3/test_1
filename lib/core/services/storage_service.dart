import 'dart:convert';
import 'package:flutter/material.dart'; // For Color, IconData
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/chat/models/chat_message.dart'; // If needed
import '../providers/session_provider.dart';
import '../providers/goals_provider.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Keys
  static const String _keyOnboarding = 'onboarding_complete';
  static const String _keyUserName = 'user_name';
  static const String _keySessions = 'sessions_data';
  static const String _keyGoals = 'goals_data';
  static const String _keyLanguage = 'app_language_code';
  static const String _keyPoints = 'user_points';

  // --- Language ---
  String? getLanguage() => _prefs?.getString(_keyLanguage);

  Future<void> setLanguage(String languageCode) async {
    await _prefs?.setString(_keyLanguage, languageCode);
  }

  // --- Onboarding ---
  bool isOnboardingComplete() => _prefs?.getBool(_keyOnboarding) ?? false;

  Future<void> setOnboardingComplete(bool complete) async {
    await _prefs?.setBool(_keyOnboarding, complete);
  }

  String? getUserName() => _prefs?.getString(_keyUserName);

  Future<void> setUserName(String name) async {
    await _prefs?.setString(_keyUserName, name);
  }

  // --- Sessions ---
  List<SessionEntry> loadSessions() {
    final String? jsonString = _prefs?.getString(_keySessions);
    if (jsonString == null) return [];

    try {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((json) => SessionEntry.fromJson(json)).toList();
    } catch (e) {
      print("Error loading sessions: $e");
      return [];
    }
  }

  Future<void> saveSessions(List<SessionEntry> sessions) async {
    final String jsonString = jsonEncode(sessions.map((s) => s.toJson()).toList());
    await _prefs?.setString(_keySessions, jsonString);
  }

  // --- Goals ---
  List<Goal> loadGoals() {
    final String? jsonString = _prefs?.getString(_keyGoals);
    if (jsonString == null) return [];

    try {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((json) => Goal.fromJson(json)).toList();
    } catch (e) {
      print("Error loading goals: $e");
      return [];
    }
  }

  Future<void> saveGoals(List<Goal> goals) async {
    final String jsonString = jsonEncode(goals.map((g) => g.toJson()).toList());
    await _prefs?.setString(_keyGoals, jsonString);
  }

  // --- Points ---
  int loadPoints() => _prefs?.getInt(_keyPoints) ?? 0;

  Future<void> savePoints(int points) async {
    await _prefs?.setInt(_keyPoints, points);
  }
}
