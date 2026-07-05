import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants/api_url.dart';
import '../models/daily_verse.dart';

class DevotionService {
  final http.Client client;

  DevotionService({
    http.Client? client,
  }) : client = client ?? http.Client();

  Future<DailyVerse?> getTodayDevotion() async {
    final response = await client.get(
      Uri.parse(
        ApiUrl.todayDevotion,
      ),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(
        response.body,
      );

      if (body['success'] == true) {
        return DailyVerse.fromJson(
          body['data'],
        );
      }
    }

    return null;
  }

  Future<DailyVerse?> getDevotionByDate(
    DateTime date,
  ) async {
    final dateStr = date.toIso8601String().substring(0, 10);

    final response = await client.get(
      Uri.parse(
        ApiUrl.devotionByDate(
          dateStr,
        ),
      ),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(
        response.body,
      );

      if (body['success'] == true) {
        return DailyVerse.fromJson(
          body['data'],
        );
      }
    }

    return null;
  }

  Future<List<DailyVerse>> getArchive() async {
    final response = await client.get(
      Uri.parse(
        ApiUrl.devotions,
      ),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(
        response.body,
      );

      if (body['success'] == true) {
        final List data = body['data'];

        return data
            .map(
              (item) => DailyVerse.fromJson(item),
            )
            .toList();
      }
    }

    return [];
  }

  Future<Map<DateTime, DailyVerse>> getArchiveMap() async {
    final verses = await getArchive();

    final map = <DateTime, DailyVerse>{};

    for (final verse in verses) {
      final key = DateTime(
        verse.devotionDate.year,
        verse.devotionDate.month,
        verse.devotionDate.day,
      );

      map[key] = verse;
    }

    return map;
  }
}
