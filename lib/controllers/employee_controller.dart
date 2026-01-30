import 'dart:convert';

import 'package:shelf/shelf.dart';

import '../services/employee_service.dart';

/// Request handlers for employee endpoints.
class EmployeeController {
  EmployeeController(this._service);

  final EmployeeService _service;

  Future<Response> create(Request request) async {
    final body = await request.readAsString();
    final json = jsonDecode(body) as Map<String, dynamic>? ?? {};
    final fullName = json['full_name'] as String? ?? '';
    final jobTitle = json['job_title'] as String? ?? '';
    final country = json['country'] as String? ?? '';
    final salary = (json['salary'] is num) ? (json['salary'] as num).toDouble() : 0.0;

    final employee = await _service.create(
      fullName: fullName,
      jobTitle: jobTitle,
      country: country,
      salary: salary,
    );

    return Response(201,
        body: jsonEncode(employee.toJson()),
        headers: {'Content-Type': 'application/json'});
  }

  Future<Response> list(Request request) async {
    final employees = await _service.list();
    return Response(200,
        body: jsonEncode(employees.map((e) => e.toJson()).toList()),
        headers: {'Content-Type': 'application/json'});
  }

  Future<Response> getById(Request request, int id) async {
    final employee = await _service.getById(id);
    if (employee == null) {
      return Response(404, body: 'Not Found');
    }
    return Response(200,
        body: jsonEncode(employee.toJson()),
        headers: {'Content-Type': 'application/json'});
  }
}
