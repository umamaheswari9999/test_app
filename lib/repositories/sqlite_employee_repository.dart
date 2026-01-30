import 'package:sqlite3/sqlite3.dart';

import '../models/employee.dart';
import 'employee_repository.dart';

/// SQLite implementation of [EmployeeRepository].
class SqliteEmployeeRepository implements EmployeeRepository {
  SqliteEmployeeRepository(this._db) {
    _init();
  }

  final Database _db;

  void _init() {
    _db.execute('''
      CREATE TABLE IF NOT EXISTS employees (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        full_name TEXT NOT NULL,
        job_title TEXT NOT NULL,
        country TEXT NOT NULL,
        salary REAL NOT NULL
      )
    ''');
  }

  @override
  Future<Employee> create({
    required String fullName,
    required String jobTitle,
    required String country,
    required double salary,
  }) async {
    _db.execute(
      'INSERT INTO employees (full_name, job_title, country, salary) VALUES (?, ?, ?, ?)',
      [fullName, jobTitle, country, salary],
    );
    final id = _db.lastInsertRowId;
    return Employee(
      id: id,
      fullName: fullName,
      jobTitle: jobTitle,
      country: country,
      salary: salary,
    );
  }

  @override
  Future<List<Employee>> findAll() async {
    final result = _db.select('SELECT id, full_name, job_title, country, salary FROM employees');
    return result.toList().map((row) => Employee(
              id: row['id'] as int,
              fullName: row['full_name'] as String,
              jobTitle: row['job_title'] as String,
              country: row['country'] as String,
              salary: (row['salary'] as num).toDouble(),
            ))
        .toList();
  }

  @override
  Future<Employee?> findById(int id) async {
    final result = _db.select(
      'SELECT id, full_name, job_title, country, salary FROM employees WHERE id = ?',
      [id],
    ).toList();
    if (result.isEmpty) return null;
    final row = result.first;
    return Employee(
      id: row['id'] as int,
      fullName: row['full_name'] as String,
      jobTitle: row['job_title'] as String,
      country: row['country'] as String,
      salary: (row['salary'] as num).toDouble(),
    );
  }

  @override
  Future<Employee?> update(int id, {
    String? fullName,
    String? jobTitle,
    String? country,
    double? salary,
  }) async {
    final existing = await findById(id);
    if (existing == null) return null;
    _db.execute(
      'UPDATE employees SET full_name = ?, job_title = ?, country = ?, salary = ? WHERE id = ?',
      [
        fullName ?? existing.fullName,
        jobTitle ?? existing.jobTitle,
        country ?? existing.country,
        salary ?? existing.salary,
        id,
      ],
    );
    return findById(id);
  }

  @override
  Future<bool> delete(int id) async {
    _db.execute('DELETE FROM employees WHERE id = ?', [id]);
    return _db.getUpdatedRows() > 0;
  }
}
