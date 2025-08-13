import 'package:flutter/material.dart';
import '../models/tuition_model.dart';
import '../services/api_service.dart';

class TuitionScreen extends StatefulWidget {
  const TuitionScreen({super.key});

  @override
  State<TuitionScreen> createState() => _TuitionScreenState();
}

class _TuitionScreenState extends State<TuitionScreen> {
  List<TuitionRecord> paidTuitions = [];
  List<TuitionRecord> unpaidTuitions = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTuitionRecords();
  }

  Future<void> _loadTuitionRecords() async {
    try {
      final tuitionData = await ApiService.getTuitionRecords();
      setState(() {
        paidTuitions = tuitionData['paid'] ?? [];
        unpaidTuitions = tuitionData['unpaid'] ?? [];
      });
    } catch (e) {
      debugPrint('Error loading tuition records: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Widget _buildTuitionSection(String title, List<TuitionRecord> records) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        if (records.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text('No records found'),
          ),
        ...records.map((record) => _buildTuitionCard(record)),
      ],
    );
  }

  Widget _buildTuitionCard(TuitionRecord record) {
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  record.description,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '\$${record.amount.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Due: ${_formatDate(record.dueDate)}'),
            if (record.isPaid && record.paymentDate != null)
              Text('Paid: ${_formatDate(DateTime.parse(record.paymentDate!))}'),
            if (record.academicYear.isNotEmpty)
              Text('Academic Year: ${record.academicYear}'),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tuition')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  _buildTuitionSection('Not Paid', unpaidTuitions),
                  _buildTuitionSection('Paid', paidTuitions),
                ],
              ),
            ),
    );
  }
}