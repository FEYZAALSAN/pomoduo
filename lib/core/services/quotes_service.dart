import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/quote.dart';
import 'dart:math';

/// Motivasyon sözleri servisi
class QuotesService {
  static List<Quote>? _dailyQuotes;
  static List<Quote>? _successQuotes;
  static List<Quote>? _encouragementQuotes;
  static bool _initialized = false;

  /// Quotes'ları yükle
  static Future<void> initialize() async {
    if (_initialized) return;

    try {
      final String response = await rootBundle.loadString('assets/quotes.json');
      final Map<String, dynamic> data = json.decode(response);

      _dailyQuotes = (data['daily'] as List)
          .map((json) => Quote.fromJson(json))
          .toList();

      _successQuotes = (data['success'] as List)
          .map((json) => Quote.fromJson(json))
          .toList();

      _encouragementQuotes = (data['encouragement'] as List)
          .map((json) => Quote.fromJson(json))
          .toList();

      _initialized = true;
    } catch (e) {
      // Hata durumunda varsayılan sözler
      _dailyQuotes = [
        Quote(
          text: 'Başarı, küçük çabaların günlük tekrarıdır.',
          author: 'Robert Collier',
          textEn: 'Success is the sum of small efforts repeated day in and day out.',
          authorEn: 'Robert Collier',
        ),
      ];
      _successQuotes = [
        Quote(
          text: 'Harika iş! Bir pomodoro daha tamamlandı! 🎉',
          author: 'Pomoduo',
          textEn: 'Great job! Another pomodoro completed! 🎉',
          authorEn: 'Pomoduo',
        ),
      ];
      _encouragementQuotes = [
        Quote(
          text: 'Pes etme! Bir dahaki sefere daha iyi olacak.',
          author: 'Pomoduo',
          textEn: "Don't give up! Next time will be better.",
          authorEn: 'Pomoduo',
        ),
      ];
      _initialized = true;
    }
  }

  /// Günün rastgele sözünü getir
  static Quote getDailyQuote() {
    if (_dailyQuotes == null || _dailyQuotes!.isEmpty) {
      return Quote(
        text: 'Odaklan, çalış, başar.',
        author: 'Pomoduo',
        textEn: 'Focus, work, succeed.',
        authorEn: 'Pomoduo',
      );
    }
    final random = Random();
    return _dailyQuotes![random.nextInt(_dailyQuotes!.length)];
  }

  /// Başarı sözü getir
  static Quote getSuccessQuote() {
    if (_successQuotes == null || _successQuotes!.isEmpty) {
      return Quote(
        text: 'Harika iş! Bir pomodoro daha tamamlandı! 🎉',
        author: 'Pomoduo',
        textEn: 'Great job! Another pomodoro completed! 🎉',
        authorEn: 'Pomoduo',
      );
    }
    final random = Random();
    return _successQuotes![random.nextInt(_successQuotes!.length)];
  }

  /// Teselli sözü getir
  static Quote getEncouragementQuote() {
    if (_encouragementQuotes == null || _encouragementQuotes!.isEmpty) {
      return Quote(
        text: 'Pes etme! Bir dahaki sefere daha iyi olacak.',
        author: 'Pomoduo',
        textEn: "Don't give up! Next time will be better.",
        authorEn: 'Pomoduo',
      );
    }
    final random = Random();
    return _encouragementQuotes![random.nextInt(_encouragementQuotes!.length)];
  }
}







