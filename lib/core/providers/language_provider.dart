import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/storage_service.dart';

final languageProvider = NotifierProvider<LanguageNotifier, Locale>(() {
  return LanguageNotifier();
});

class LanguageNotifier extends Notifier<Locale> {
  final StorageService _storage = StorageService();

  @override
  Locale build() {
    final savedLang = _storage.getLanguage();
    if (savedLang != null) {
      return Locale(savedLang);
    }
    return const Locale('ar');
  }

  Future<void> setLanguage(Locale locale) async {
    state = locale;
    await _storage.setLanguage(locale.languageCode);
  }

  Future<void> toggleLanguage() async {
    if (state.languageCode == 'en') {
      await setLanguage(const Locale('ar'));
    } else {
      await setLanguage(const Locale('en'));
    }
  }
}
