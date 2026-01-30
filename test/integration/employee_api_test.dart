import 'dart:convert';

import 'package:test/test.dart';
import 'package:shelf/shelf.dart';
import 'package:test_app/main_configure.dart';
import 'package:test_app/routes/routes.dart';

void main() {
  late Handler handler;

  setUpAll(() async {
    final repo = await createEmployeeRepository(inMemory: true);
    handler = createHandler(repo);
  });

  group('POST /employees', () {
    test('creates employee and returns 201 with employee JSON', () async {
      final body = jsonEncode({
        'full_name': 'Jane Doe',
        'job_title': 'Engineer',
        'country': 'India',
        'salary': 50000.0,
      });
      final request = Request(
        'POST',
        Uri.parse('http://localhost/employees'),
        body: body,
        headers: {'Content-Type': 'application/json'},
      );

      final response = await handler(request);

      expect(response.statusCode, 201);
      final responseBody = await response.readAsString();
      final json = jsonDecode(responseBody) as Map<String, dynamic>;
      expect(json, containsPair('id', isA<int>()));
      expect(json['full_name'], 'Jane Doe');
      expect(json['job_title'], 'Engineer');
      expect(json['country'], 'India');
      expect(json['salary'], 50000.0);
    });
  });
}
