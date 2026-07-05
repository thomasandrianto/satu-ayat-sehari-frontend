import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:http/http.dart' as http;

import 'package:app_satu_ayat/services/devotion_service.dart';
import 'package:app_satu_ayat/constants/api_url.dart';

class MockClient extends Mock implements http.Client {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      Uri.parse(
        ApiUrl.todayDevotion,
      ),
    );
  });

  late MockClient client;

  late DevotionService service;

  setUp(() {
    client = MockClient();

    service = DevotionService(
      client: client,
    );
  });

  test(
    'should get today devotion',
    () async {
      when(
        () => client.get(
          any(),
        ),
      ).thenAnswer(
        (_) async => http.Response(
          '''
          {
            "success": true,
            "data": {

              "id": 1,
              "devotion_date": "2026-06-23",

              "book": "John",
              "chapter": 3,

              "verse_start": 16,
              "verse_end": null,

              "verse_text_en": "For God so loved the world",
              "verse_text_id": "Karena begitu besar kasih Allah",

              "devotion_title": "Love",
              "devotion_text": "Reflection",

              "theme": "Love"

            }
          }
          ''',
          200,
        ),
      );

      final result = await service.getTodayDevotion();

      expect(
        result,
        isNotNull,
      );

      expect(
        result!.book,
        'John',
      );

      expect(
        result.reference,
        'John 3:16',
      );
    },
  );

  test(
    'should return null when API failed',
    () async {
      when(
        () => client.get(any()),
      ).thenAnswer(
        (_) async => http.Response(
          '{}',
          500,
        ),
      );

      final result = await service.getTodayDevotion();

      expect(
        result,
        null,
      );
    },
  );

  test(
    'should get devotion by date',
    () async {
      when(
        () => client.get(any()),
      ).thenAnswer(
        (_) async => http.Response(
          '''
        {
          "success": true,
          "data": {

            "id": 1,
            "devotion_date": "2026-06-23",

            "book": "Psalm",
            "chapter": 23,

            "verse_start": 1,
            "verse_end": null,

            "verse_text_en": "The Lord is my shepherd",
            "verse_text_id": "Tuhan adalah gembalaku",

            "devotion_title": "Trust",
            "devotion_text": "Reflection",

            "theme": "Faith"

          }
        }
        ''',
          200,
        ),
      );

      final result = await service.getDevotionByDate(
        DateTime(2026, 6, 23),
      );

      expect(
        result,
        isNotNull,
      );

      expect(
        result!.book,
        'Psalm',
      );
    },
  );

  test(
    'should get archive list',
    () async {
      when(
        () => client.get(any()),
      ).thenAnswer(
        (_) async => http.Response(
          '''
        {
          "success": true,
          "data": [

            {

              "id": 1,
              "devotion_date": "2026-06-23",

              "book": "John",
              "chapter": 3,

              "verse_start": 16,
              "verse_end": null,

              "verse_text_en": "Love",
              "verse_text_id": "Kasih",

              "devotion_title": "Love",
              "devotion_text": "Text",

              "theme": "Love"

            }

          ]
        }
        ''',
          200,
        ),
      );

      final result = await service.getArchive();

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

  test(
    'should convert archive to map',
    () async {
      when(
        () => client.get(any()),
      ).thenAnswer(
        (_) async => http.Response(
          '''
        {
          "success": true,
          "data": [

            {

              "id": 1,
              "devotion_date": "2026-06-23",

              "book": "Matthew",
              "chapter": 5,

              "verse_start": 1,
              "verse_end": null,

              "verse_text_en": "Blessed",
              "verse_text_id": "Berbahagia",

              "devotion_title": "Blessing",
              "devotion_text": "Text",

              "theme": "Faith"

            }

          ]
        }
        ''',
          200,
        ),
      );

      final result = await service.getArchiveMap();

      expect(
        result.length,
        1,
      );

      expect(
        result.containsKey(
          DateTime(2026, 6, 23),
        ),
        true,
      );
    },
  );
}
