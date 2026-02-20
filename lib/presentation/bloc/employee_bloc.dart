import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/employee_repository.dart';
import 'employee_event.dart';
import 'employee_state.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  final EmployeeRepository repository;

  EmployeeBloc(this.repository) : super(EmployeeInitial()) {
    on<LoadEmployees>((event, emit) async {
      emit(EmployeeLoading());
      final employees = await repository.getEmployees();
      emit(EmployeeLoaded(employees));
    });

    on<AddEmployee>((event, emit) async {
      await repository.addEmployee(event.employee);
      add(LoadEmployees());
    });

    on<UpdateEmployee>((event, emit) async {
      await repository.updateEmployee(event.employee);
      add(LoadEmployees());
    });

    on<DeleteEmployee>((event, emit) async {
      await repository.deleteEmployee(event.id);
      add(LoadEmployees());
    });
  }
}
