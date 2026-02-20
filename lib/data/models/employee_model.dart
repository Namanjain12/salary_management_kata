class EmployeeModel {
  final int? id;
  final String fullName;
  final String jobTitle;
  final String country;
  final double salary;

  EmployeeModel({
    this.id,
    required this.fullName,
    required this.jobTitle,
    required this.country,
    required this.salary,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'fullName': fullName,
        'jobTitle': jobTitle,
        'country': country,
        'salary': salary,
      };

  factory EmployeeModel.fromMap(Map<String, dynamic> map) {
    return EmployeeModel(
      id: map['id'],
      fullName: map['fullName'],
      jobTitle: map['jobTitle'],
      country: map['country'],
      salary: map['salary'] is int
          ? (map['salary'] as int).toDouble()
          : map['salary'],
    );
  }
}
