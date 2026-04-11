class Subject {
  final int? id;
  final String name;
  final DateTime startDate;
  final DateTime deadline;
  final double requiredHours;
  final double completedHours;

  Subject({
    this.id,
    required this.name,
    required this.startDate,
    required this.deadline,
    required this.requiredHours,
    required this.completedHours,
  });

  factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject(
      id: json['id'],
      name: json['name'] ?? '',
      // Parsăm string-ul de tip "2023-10-25" din Java în DateTime
      startDate: DateTime.parse(json['startDate']),
      deadline: DateTime.parse(json['deadline']),
      // Java BigDecimal vine ca număr în JSON, îl convertim în double
      requiredHours: (json['requiredHours'] as num).toDouble(),
      completedHours: (json['completedHours'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      // Trimitem data în format ISO8601 (YYYY-MM-DD) pe care LocalDate îl înțelege
      'startDate': startDate.toIso8601String().split('T')[0],
      'deadline': deadline.toIso8601String().split('T')[0],
      'requiredHours': requiredHours,
      'completedHours': completedHours,
    };
  }
}