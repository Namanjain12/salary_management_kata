import '../models/employee_model.dart';
import '../services/database_service.dart';
import 'employee_repository.dart';

class EmployeeRepositoryImpl implements EmployeeRepository {
  final DatabaseService databaseService;

  EmployeeRepositoryImpl(this.databaseService);

  @override
  Future<void> addEmployee(EmployeeModel employee) async {
    final db = await databaseService.database;
    await db.insert('employees', employee.toMap());
  }

  @override
  Future<List<EmployeeModel>> getEmployees() async {
    final db = await databaseService.database;
    final maps = await db.query('employees');
    return maps.map((e) => EmployeeModel.fromMap(e)).toList();
  }

  @override
  Future<void> updateEmployee(EmployeeModel employee) async {
    final db = await databaseService.database;
    await db.update(
      'employees',
      employee.toMap(),
      where: 'id = ?',
      whereArgs: [employee.id],
    );
  }

  @override
  Future<void> deleteEmployee(int id) async {
    final db = await databaseService.database;
    await db.delete(
      'employees',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
