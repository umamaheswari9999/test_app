import '../models/employee.dart';

/// Database layer for employee persistence.
abstract class EmployeeRepository {
  Future<Employee> create({
    required String fullName,
    required String jobTitle,
    required String country,
    required double salary,
  });

  Future<List<Employee>> findAll();

  Future<Employee?> findById(int id);

  Future<Employee?> update(int id, {
    String? fullName,
    String? jobTitle,
    String? country,
    double? salary,
  });

  Future<bool> delete(int id);
}
