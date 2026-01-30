import '../models/employee.dart';
import '../repositories/employee_repository.dart';

/// Business logic for employees.
class EmployeeService {
  EmployeeService(this._repository);

  final EmployeeRepository _repository;

  Future<Employee> create({
    required String fullName,
    required String jobTitle,
    required String country,
    required double salary,
  }) =>
      _repository.create(
        fullName: fullName,
        jobTitle: jobTitle,
        country: country,
        salary: salary,
      );

  Future<List<Employee>> list() => _repository.findAll();

  Future<Employee?> getById(int id) => _repository.findById(id);
}
