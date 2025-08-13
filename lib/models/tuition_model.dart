class TuitionRecord {
  final String id;
  final String description;
  final double amount;
  final DateTime dueDate;
  final String? paymentDate;
  final String academicYear;
  final String semester;
  final bool isPaid;

  TuitionRecord({
    required this.id,
    required this.description,
    required this.amount,
    required this.dueDate,
    this.paymentDate,
    required this.academicYear,
    required this.semester,
    required this.isPaid,
  });

  factory TuitionRecord.fromJson(Map<String, dynamic> json, bool isPaid) {
    return TuitionRecord(
      id: json['id'].toString(),
      description: json['description'],
      amount: json['amount'].toDouble(),
      dueDate: DateTime.parse(json['due_date']),
      paymentDate: json['payment_date'],
      academicYear: json['academic_year'] ?? '',
      semester: json['semester'] ?? '',
      isPaid: isPaid,
    );
  }
}