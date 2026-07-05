import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'package:app_satu_ayat/services/device_service.dart';
import 'package:app_satu_ayat/constants/api_url.dart';

class MockClient extends Mock implements http.Client {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      Uri.parse(ApiUrl.registerDevice),
    );
  });

  late MockClient client;
  late DeviceService service;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});

    client = MockClient();

    service = DeviceService(
      client: client,
    );
  });

  test('should call register API once', () async {
    when(() => client.post(
          any(),
          headers: any(named: 'headers'),
          body: any(named: 'body'),
        )).thenAnswer((_) async {
      return http.Response(
        '{"success":true}',
        200,
      );
    });

    await service.registerOrUpdate(
      'test-token',
    );

    verify(() => client.post(
          Uri.parse(ApiUrl.registerDevice),
          headers: any(named: 'headers'),
          body: any(named: 'body'),
        )).called(1);
  });
}
