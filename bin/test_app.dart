import 'dart:io';

import 'package:shelf/shelf_io.dart';
import 'package:test_app/main_configure.dart';
import 'package:test_app/routes/routes.dart';

void main(List<String> args) async {
  final repo = await createEmployeeRepository();
  final handler = createHandler(repo);
  final port = int.fromEnvironment('PORT', defaultValue: 8080);
  final server = await serve(handler, InternetAddress.anyIPv4, port);
  print('Listening on ${server.address.host}:${server.port}');
}
