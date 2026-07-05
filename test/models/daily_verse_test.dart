import 'package:flutter_test/flutter_test.dart';

import 'package:app_satu_ayat/models/daily_verse.dart';

void main() {
  test('should create DailyVerse from json', () {
    final json = {
      'id': 1,
      'devotion_date': '2026-06-23',
      'book': 'John',
      'chapter': 3,
      'verse_start': 16,
      'verse_end': null,
      'verse_text_en': 'For God so loved the world',
      'verse_text_id': 'Karena begitu besar kasih Allah',
      'devotion_title': 'God Loves You',
      'devotion_text': 'Reflection',
      'theme': 'Love',
    };

    final verse = DailyVerse.fromJson(json);

    expect(
      verse.id,
      '1',
    );

    expect(
      verse.book,
      'John',
    );

    expect(
      verse.chapter,
      3,
    );

    expect(
      verse.reference,
      'John 3:16',
    );
  });

  test('should create verse range reference', () {
    final verse = DailyVerse(
      id: '1',
      devotionDate: DateTime(2026, 6, 23),
      book: 'Romans',
      chapter: 8,
      verseStart: 38,
      verseEnd: 39,
      verseTextEn: '',
      verseTextId: '',
      devotionTitle: '',
      devotionText: '',
      theme: '',
    );

    expect(
      verse.reference,
      'Romans 8:38-39',
    );
  });
}
