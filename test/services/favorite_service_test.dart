import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:app_satu_ayat/models/daily_verse.dart';
import 'package:app_satu_ayat/services/favorite_service.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();

    databaseFactory = databaseFactoryFfi;
  });

  late FavoriteService service;

  setUp(() async {
    service = FavoriteService();

    final db = await service.database;

    await db.delete(
      'favorites',
    );
  });

  DailyVerse dummyVerse() {
    return DailyVerse(
      id: '1',
      devotionDate: DateTime(2026, 6, 23),
      book: 'John',
      chapter: 3,
      verseStart: 16,
      verseEnd: null,
      verseTextEn: 'For God so loved the world',
      verseTextId: 'Karena begitu besar kasih Allah',
      devotionTitle: 'Love',
      devotionText: 'Reflection',
      theme: 'Love',
    );
  }

  test(
    'should add favorite',
    () async {
      final verse = dummyVerse();

      await service.addFavorite(
        verse,
      );

      final result = await service.isFavorite(
        '1',
      );

      expect(
        result,
        true,
      );
    },
  );

  test(
    'should remove favorite',
    () async {
      final verse = dummyVerse();

      await service.addFavorite(
        verse,
      );

      await service.removeFavorite(
        '1',
      );

      final result = await service.isFavorite(
        '1',
      );

      expect(
        result,
        false,
      );
    },
  );

  test(
    'should get all favorites',
    () async {
      await service.addFavorite(
        dummyVerse(),
      );

      final result = await service.getAllFavorites();

      expect(
        result.length,
        1,
      );

      expect(
        result.first.book,
        'John',
      );
    },
  );
}
