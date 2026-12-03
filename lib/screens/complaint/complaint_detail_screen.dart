import 'package:flutter/material.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';

class ComplaintDetailScreen extends StatelessWidget {
  const ComplaintDetailScreen({
    super.key,
    required this.record,
    required this.isEditing,
  });
  final Map<String, String> record;
  final bool isEditing;
  @override
  Widget build(BuildContext context) => RecordForm(
    module: 'Complaint',
    record: record,
    isEditing: isEditing,
    fields: const [
      FieldDefinition('Student ID'),
      FieldDefinition('Title'),
      FieldDefinition('Description', lines: 4),
      FieldDefinition('Status', options: ['Open', 'In Progress', 'Resolved']),
      FieldDefinition('Date', isDate: true),
    ],
  );
}
