class Task {
  final int id;
  final String title;
  final int classId;
  final String className;
  final String lecturerId;
  final String description;
  final DateTime dueDate;
  final String status;

  Task({
    required this.id,
    required this.title,
    required this.classId,
    required this.className,
    required this.lecturerId,
    required this.description,
    required this.dueDate,
    required this.status,
  });

  factory Task.fromJson(Map<String, dynamic> json) => Task(
        id: json['id'],
        title: json['name'],
        classId: json['class_id'][0],
        className: json['class_id'][1],
        lecturerId: json['lecturer_id']?[0],
        description: json['description'] ?? '',
        dueDate: DateTime.parse(json['due_date']),
        status: json['status'],
      );
}