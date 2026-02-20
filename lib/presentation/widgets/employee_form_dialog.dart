import 'package:flutter/material.dart';
import '../../data/models/employee_model.dart';

class EmployeeFormDialog extends StatefulWidget {
  final EmployeeModel? employee;

  const EmployeeFormDialog({super.key, this.employee});

  @override
  State<EmployeeFormDialog> createState() => _EmployeeFormDialogState();
}

class _EmployeeFormDialogState extends State<EmployeeFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController jobController;
  late TextEditingController countryController;
  late TextEditingController salaryController;

  @override
  void initState() {
    super.initState();
    nameController =
        TextEditingController(text: widget.employee?.fullName ?? "");
    jobController =
        TextEditingController(text: widget.employee?.jobTitle ?? "");
    countryController =
        TextEditingController(text: widget.employee?.country ?? "");
    salaryController =
        TextEditingController(text: widget.employee?.salary.toString() ?? "");
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.employee == null ? "Add Employee" : "Edit Employee"),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildField(nameController, "Full Name"),
              _buildField(jobController, "Job Title"),
              _buildField(countryController, "Country"),
              _buildField(salaryController, "Salary",
                  isNumber: true),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel")),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.pop(
                  context,
                  EmployeeModel(
                    id: widget.employee?.id,
                    fullName: nameController.text,
                    jobTitle: jobController.text,
                    country: countryController.text,
                    salary: double.parse(salaryController.text),
                  ));
            }
          },
          child: const Text("Save"),
        ),
      ],
    );
  }

  Widget _buildField(TextEditingController controller, String label,
      {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType:
            isNumber ? TextInputType.number : TextInputType.text,
        validator: (value) =>
            value == null || value.isEmpty ? "Required" : null,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
