import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import '../main.dart';
import '../screens/home_page.dart';
import 'device_service.dart';

class FcmService {
  FcmService._internal();

  static final FcmService _instance = FcmService._internal();

  factory FcmService() => _instance;

  final FirebaseMessaging messaging = FirebaseMessaging.instance;

  bool initialized = false;

  Future<void> initFCM() async {
    if (initialized) {
      debugPrint(
        'FCM already initialized',
      );

      return;
    }

    final permission = await messaging.requestPermission();

    if (permission.authorizationStatus != AuthorizationStatus.authorized) {
      debugPrint(
        'Notification permission denied',
      );

      return;
    }

    await registerToken();

    messaging.onTokenRefresh.listen(
      (token) {
        debugPrint(
          'FCM TOKEN REFRESH',
        );

        DeviceService().registerOrUpdate(token);
      },
    );

    FirebaseMessaging.onMessage.listen(
      (message) {
        debugPrint(
          message.notification?.title ?? '',
        );
      },
    );

    FirebaseMessaging.onMessageOpenedApp.listen(
      handleMessage,
    );

    initialized = true;

    debugPrint(
      'FCM READY',
    );
  }

  Future<void> registerToken() async {
    final token = await messaging.getToken();

    if (token == null) {
      debugPrint(
        'FCM TOKEN NULL',
      );

      return;
    }

    debugPrint(
      'FCM TOKEN REGISTER',
    );

    await DeviceService().registerOrUpdate(token);
  }

  void handleMessage(
    RemoteMessage message,
  ) {
    navigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (_) => const HomePage(),
      ),
    );
  }
}
