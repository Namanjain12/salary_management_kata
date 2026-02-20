import '../models/employee_model.dart';

abstract class EmployeeRepository {
  Future<void> addEmployee(EmployeeModel employee);
  Future<List<EmployeeModel>> getEmployees();
  Future<void> updateEmployee(EmployeeModel employee);
  Future<void> deleteEmployee(int id);
}
