import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _localePrefKey = 'tixolve_locale';

class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier() : super(const Locale('en')) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_localePrefKey);
    if (saved != null) state = Locale(saved);
  }

  Future<void> setLocale(Locale locale) async {
    state = locale;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localePrefKey, locale.languageCode);
  }
}

final localeProvider =
    StateNotifierProvider<LocaleNotifier, Locale>((ref) => LocaleNotifier());

/// Very lightweight in-app string lookup (English / Amharic) that avoids
/// requiring the flutter gen-l10n build step. Swap this for full ARB-based
/// `flutter_localizations` codegen if the project needs deeper translation
/// coverage later.
class AppText {
  static const Map<String, Map<String, String>> _strings = {
    'home': {'en': 'Home', 'am': 'መነሻ'},
    'services': {'en': 'Services', 'am': 'አገልግሎቶች'},
    'portfolio': {'en': 'Portfolio', 'am': 'ስራዎቻችን'},
    'blog': {'en': 'Blog', 'am': 'ብሎግ'},
    'contact': {'en': 'Contact', 'am': 'አግኙን'},
    'requestProject': {'en': 'Request a Project', 'am': 'ፕሮጀክት ይጠይቁ'},
    'exploreServices': {'en': 'Explore Services', 'am': 'አገልግሎቶችን ይመልከቱ'},
    'tagline': {'en': 'Turning Ideas Into Digital Solutions', 'am': 'ሀሳቦችን ወደ ዲጂታል መፍትሄዎች መቀየር'},
  };

  static String t(String key, Locale locale) {
    final entry = _strings[key];
    if (entry == null) return key;
    return entry[locale.languageCode] ?? entry['en']!;
  }
}
