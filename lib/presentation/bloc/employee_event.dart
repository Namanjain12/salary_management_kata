import 'package:equatable/equatable.dart';
import '../../data/models/employee_model.dart';

abstract class EmployeeEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadEmployees extends EmployeeEvent {}

class AddEmployee extends EmployeeEvent {
  final EmployeeModel employee;
  AddEmployee(this.employee);
}

class UpdateEmployee extends EmployeeEvent {
  final EmployeeModel employee;
  UpdateEmployee(this.employee);
}

class DeleteEmployee extends EmployeeEvent {
  final int id;
  DeleteEmployee(this.id);
}
