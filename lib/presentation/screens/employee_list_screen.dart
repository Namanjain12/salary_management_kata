import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/employee_bloc.dart';
import '../bloc/employee_event.dart';
import '../bloc/employee_state.dart';
import '../widgets/employee_form_dialog.dart';

class EmployeeListScreen extends StatelessWidget {
  const EmployeeListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Employees")),
      body: BlocBuilder<EmployeeBloc, EmployeeState>(
        builder: (context, state) {
          if (state is EmployeeLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is EmployeeLoaded) {
            if (state.employees.isEmpty) {
              return const Center(child: Text("No Employees Found"));
            }

            return ListView.builder(
              itemCount: state.employees.length,
              itemBuilder: (context, index) {
                final emp = state.employees[index];

                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(emp.fullName),
                    subtitle:
                        Text("${emp.jobTitle} • ${emp.country}\n₹${emp.salary}"),
                    isThreeLine: true,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () async {
                              final result = await showDialog(
                                context: context,
                                builder: (_) =>
                                    EmployeeFormDialog(employee: emp),
                              );

                              if (result != null) {
                                context
                                    .read<EmployeeBloc>()
                                    .add(UpdateEmployee(result));
                              }
                            }),
                        IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () {
                              context
                                  .read<EmployeeBloc>()
                                  .add(DeleteEmployee(emp.id!));
                            }),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await showDialog(
            context: context,
            builder: (_) => const EmployeeFormDialog(),
          );

          if (result != null) {
            context.read<EmployeeBloc>().add(AddEmployee(result));
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
