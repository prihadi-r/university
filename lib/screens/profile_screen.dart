import 'package:flutter/material.dart';
import '../models/student.dart';
import '../services/api_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Student? student;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final profile = await ApiService.getStudentProfile();
      setState(() => student = profile);
    } catch (e) {
      debugPrint('Error loading profile: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).primaryColor,
                ),
          ),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }

  Widget _buildRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value ?? '-')),
        ],
      ),
    );
  }

  String _formatDate(DateTime? date) {
    return date == null ? '-' : '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : student == null
              ? const Center(child: Text('No profile data'))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Theme.of(context).primaryColor,
                        child: const Icon(Icons.person,
                            size: 50, color: Colors.white),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        student!.name,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 24),
                      _buildSection('Personal Information', [
                        _buildRow('Student ID', student!.studentId),
                        _buildRow('Email', student!.email),
                        _buildRow('Phone', student!.phone),
                        _buildRow('Mobile', student!.mobile),
                        _buildRow('Birth Date', _formatDate(student!.birthdate)),
                        _buildRow('Enrollment Year', student!.enrollmentYear),
                        _buildRow('Major', student!.major?.toUpperCase()),
                      ]),
                      _buildSection('Address', [
                        _buildRow('Street', student!.address.street),
                        _buildRow('City', student!.address.city),
                        _buildRow('ZIP', student!.address.zip),
                        _buildRow('Country', student!.address.country),
                      ]),
                      _buildSection('Emergency Contact', [
                        _buildRow('Name', student!.emergencyContactName),
                        _buildRow('Phone', student!.emergencyContactPhone),
                      ]),
                      if (student!.note?.isNotEmpty ?? false)
                        _buildSection('Note', [
                          Text(student!.note!),
                        ]),
                    ],
                  ),
                ),
    );
  }
}