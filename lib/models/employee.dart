/// Employee model for the REST API.
class Employee {
  final int id;
  final String fullName;
  final String jobTitle;
  final String country;
  final double salary;

  const Employee({
    required this.id,
    required this.fullName,
    required this.jobTitle,
    required this.country,
    required this.salary,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'full_name': fullName,
        'job_title': jobTitle,
        'country': country,
        'salary': salary,
      };
}
