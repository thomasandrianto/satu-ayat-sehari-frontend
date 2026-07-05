import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../constants/api_url.dart';

class DeviceService {
  final http.Client client;

  DeviceService({
    http.Client? client,
  }) : client = client ?? http.Client();

  Future<void> registerOrUpdate(
    String pushToken,
  ) async {
    try {
      final deviceId = await _getDeviceId();

      final payload = {
        'device_id': deviceId,
        'push_token': pushToken,
        'platform': 'android',
      };

      debugPrint(
        'DEVICE PAYLOAD: $payload',
      );

      final response = await client
          .post(
            Uri.parse(
              ApiUrl.registerDevice,
            ),
            headers: {
              'Accept': 'application/json',
              'Content-Type': 'application/json',
              'User-Agent': 'SatuAyatSehari/1.0',
            },
            body: jsonEncode(payload),
          )
          .timeout(
            const Duration(
              seconds: 15,
            ),
          );

      debugPrint(
        'DEVICE STATUS: ${response.statusCode}',
      );

      debugPrint(
        response.body,
      );
    } catch (e) {
      debugPrint(
        'DEVICE REGISTER ERROR: $e',
      );
    }
  }

  Future<String> _getDeviceId() async {
    final prefs = await SharedPreferences.getInstance();

    final saved = prefs.getString(
      'device_id',
    );

    if (saved != null) {
      return saved;
    }

    final newId = const Uuid().v4();

    await prefs.setString(
      'device_id',
      newId,
    );

    return newId;
  }
}
