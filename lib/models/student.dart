class Student {
  final int id;
  final String name;
  final String? studentId;            // Odoo field: student_id
  final String? email;
  final String? phone;
  final String? mobile;
  final DateTime? birthdate;          // Odoo field: birthdate
  final String? enrollmentYear;       // Odoo field: enrollment_year
  final String? major;                // Odoo selection: d3, s1, s2, s3
  final Address address;
  final String? emergencyContactName; // Odoo field: emergency_contact_name
  final String? emergencyContactPhone; // Odoo field: emergency_contact_phone
  final String? note;                 // Odoo field: note

  Student({
    required this.id,
    required this.name,
    this.studentId,
    this.email,
    this.phone,
    this.mobile,
    this.birthdate,
    this.enrollmentYear,
    this.major,
    required this.address,
    this.emergencyContactName,
    this.emergencyContactPhone,
    this.note,
  });

  factory Student.fromJson(Map<String, dynamic> json) => Student(
        id: json['id'] as int,
        name: json['name'] ?? '',
        studentId: json['student_id'],
        email: json['email'],
        phone: json['phone'],
        mobile: json['mobile'],
        birthdate:
            json['birthdate'] != null ? DateTime.parse(json['birthdate']) : null,
        enrollmentYear: json['enrollment_year'],
        major: json['major'],
        address: Address.fromJson(json),
        emergencyContactName: json['emergency_contact_name'],
        emergencyContactPhone: json['emergency_contact_phone'],
        note: json['note'],
      );
}

class Address {
  final String? street;
  final String? city;
  final String? zip;
  final String? country;

  Address({this.street, this.city, this.zip, this.country});

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        street: json['street'],
        city: json['city'],
        zip: json['zip'],
        country: json['country_id']?[1], // [id, name]
      );
}