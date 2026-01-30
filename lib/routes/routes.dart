import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../controllers/employee_controller.dart';
import '../services/employee_service.dart';
import '../repositories/employee_repository.dart';

/// Builds the API router. Caller must provide a concrete [EmployeeRepository].
Router createRouter(EmployeeRepository repository) {
  final service = EmployeeService(repository);
  final controller = EmployeeController(service);
  final router = Router();

  router.post('/employees', controller.create);
  router.get('/employees', controller.list);
  router.get('/employees/<id>', (Request request, String id) async {
    final idInt = int.tryParse(id);
    if (idInt == null) return Response(400, body: 'Invalid id');
    return controller.getById(request, idInt);
  });

  return router;
}

/// Creates the Shelf handler (router + middleware).
Handler createHandler(EmployeeRepository repository) {
  final router = createRouter(repository);
  return const Pipeline()
      .addMiddleware(logRequests())
      .addHandler(router.call);
}
