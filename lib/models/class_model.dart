class UniversityClass {
  final String id;
  final String name;
  final String? defaultCode;
  final String description;
  final String lecturerId;        // ← optional, matches Odoo
  final String schedule;       // ← optional, matches Odoo

  UniversityClass({
    required this.id,
    required this.name,
    required this.defaultCode,
    required this.description,
    required this.lecturerId,
    required this.schedule,
  });

  factory UniversityClass.fromJson(Map<String, dynamic> json) =>
      UniversityClass(
        id: json['id'],
        name: json['name'] ?? '',
        defaultCode: json['default_code'],
        description: json['description'],
        lecturerId: json['lecturer_id']?[0], // many2one returns [id, name]
        schedule: json['schedule'],
      );
}