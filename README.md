# Employee REST API (Dart / Shelf)

Production-ready REST API backend built with **pure Dart** using the Shelf framework and SQLite. This project follows **strict TDD** (Test-Driven Development).

## Tech Stack

- **Dart** (SDK ^3.10.7)
- **Shelf** – HTTP server and routing
- **shelf_router** – RESTful routing
- **sqlite3** – SQLite database
- **test** – Unit and integration tests

## Project Structure

```
lib/
  models/          – Employee model
  repositories/    – Database layer (SQLite)
  services/        – Business logic
  controllers/     – Request handlers
  routes/          – API routes
  utils/           – Validators, helpers
test/
  unit/            – Unit tests
  integration/      – API integration tests
db/                – SQLite database file (gitignored; created at runtime)
```

## Setup

1. **Prerequisites:** Dart SDK 3.10.7 or later.

2. **Install dependencies:**
   ```bash
   dart pub get
   ```

3. **Run the server:**
   ```bash
   dart run test_app
   ```
   (Uses `bin/test_app.dart`. You can also run `dart run bin/server.dart`.)
   Custom port:
   ```bash
   PORT=3000 dart run test_app
   ```
   Default port: **8080**.

4. **Database:** The SQLite database is created automatically at `db/employees.db` on first run. For tests, an in-memory database is used.

## Running Tests

- **All tests:**
  ```bash
  dart test
  ```

- **Integration tests only:**
  ```bash
  dart test test/integration/
  ```

- **Unit tests only:**
  ```bash
  dart test test/unit/
  ```

Tests use an in-memory SQLite database; no file I/O is required.

## API Documentation

Base URL: `http://localhost:8080` (or your configured port).

### Employee CRUD

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST   | `/employees` | Create employee |
| GET    | `/employees` | List all employees |
| GET    | `/employees/:id` | Get single employee |
| PUT    | `/employees/:id` | Update employee |
| DELETE | `/employees/:id` | Delete employee |

**Employee model:**

- `id` (int, auto-generated)
- `full_name` (string, required)
- `job_title` (string, required)
- `country` (string, required; allowed: `India`, `United States`, `other`)
- `salary` (number, required; must be positive)

**Example – Create employee:**

```bash
curl -X POST http://localhost:8080/employees \
  -H "Content-Type: application/json" \
  -d '{"full_name":"Jane Doe","job_title":"Engineer","country":"India","salary":50000}'
```

**Example – List employees:**

```bash
curl http://localhost:8080/employees
```

**Example – Get by ID:**

```bash
curl http://localhost:8080/employees/1
```

**Example – Update:**

```bash
curl -X PUT http://localhost:8080/employees/1 \
  -H "Content-Type: application/json" \
  -d '{"full_name":"Jane Smith","salary":55000}'
```

**Example – Delete:**

```bash
curl -X DELETE http://localhost:8080/employees/1
```

### Salary & Metrics (planned)

- `GET /employees/:id/salary-breakdown` – Gross, deductions, net by country (India 10%, US 12%, other 0%).
- `GET /metrics/salary/by-country?country=<name>` – Min, max, average salary for country.
- `GET /metrics/salary/by-job-title?job_title=<title>` – Average salary for job title.

(Implementation and tests to be added in follow-up TDD cycles.)

## TDD Approach

Development follows **Red–Green–Refactor**:

1. **Red:** Write a failing test (e.g. POST `/employees` returns 201 and JSON with `id`, `full_name`, etc.).
2. **Green:** Implement the minimal code (repository, service, controller, route) so the test passes.
3. **Refactor:** Improve structure/readability without changing behaviour; keep tests green.

The first cycle covered **employee creation**: integration test in `test/integration/employee_api_test.dart`, then implementation in repositories, services, controllers, and routes. Further features (validation, GET/PUT/DELETE, salary breakdown, metrics) will be added in the same way with small, incremental commits.

## Environment

- **PORT** – HTTP server port (default: `8080`).
- Database path is fixed as `db/employees.db` for the server; tests use in-memory DB.

## AI Usage Transparency

- **Setup and structure:** Cursor was used to convert the initial Flutter app into a Dart-only backend, set up `pubspec.yaml` (Shelf, sqlite3, test), create the folder structure (models, repositories, services, controllers, routes, utils), and add `.gitignore` entries for `db/` and build artifacts.
- **First TDD cycle:** The failing test for `POST /employees` (201 + JSON body) was written first in `test/integration/employee_api_test.dart`. Then the minimal implementation was added: `Employee` model, `EmployeeRepository` interface, `SqliteEmployeeRepository`, `EmployeeService`, `EmployeeController`, and routes in `lib/routes/routes.dart`. In-memory DB support was added in `main_configure.dart` for tests.
- **Validation:** All steps were validated by running `dart test test/integration/employee_api_test.dart`; the test passes. No manual changes were required to the test or the employee creation flow after implementation.
- **Refinements:** SQLite usage was checked against the `sqlite3` package (e.g. `execute` with parameters, `lastInsertRowId`, `ResultSet` as `Iterable`). `analysis_options.yaml` was switched from `flutter_lints` to `package:lints/recommended.yaml` for a Dart-only project. The old Flutter `widget_test.dart` was removed.

To reproduce the TDD flow locally: revert the implementation (routes, controller, service, repository, model), run the integration test (it should fail), then re-apply the implementation and run the test again (it should pass).
