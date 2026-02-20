import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:incubyte_salary_management/presentation/bloc/employee_event.dart';
import 'data/services/database_service.dart';
import 'data/repositories/employee_repository_impl.dart';
import 'presentation/bloc/employee_bloc.dart';
import 'presentation/screens/employee_list_screen.dart';

void main() {
  final databaseService = DatabaseService();
  final repository = EmployeeRepositoryImpl(databaseService);

  runApp(MyApp(repository));
}

class MyApp extends StatelessWidget {
  final EmployeeRepositoryImpl repository;
  const MyApp(this.repository, {super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => EmployeeBloc(repository)..add(LoadEmployees()),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: EmployeeListScreen(),
      ),
    );
  }
}
