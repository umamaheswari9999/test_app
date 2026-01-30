import 'package:sqlite3/sqlite3.dart';

import 'repositories/employee_repository.dart';
import 'repositories/sqlite_employee_repository.dart';

/// Creates the employee repository (SQLite).
/// [inMemory] true = use in-memory DB (for tests). Otherwise uses [databasePath] or default file.
Future<EmployeeRepository> createEmployeeRepository({
  String? databasePath,
  bool inMemory = false,
}) async {
  final db = inMemory ? sqlite3.openInMemory() : sqlite3.open(databasePath ?? 'db/employees.db');
  return SqliteEmployeeRepository(db);
}
